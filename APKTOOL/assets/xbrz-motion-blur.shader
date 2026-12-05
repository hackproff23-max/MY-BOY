<shader language="GLSL">
<vertex><![CDATA[
uniform vec2 rubyTextureSize;
attribute vec2 aPosition;
attribute vec2 aTexCoord;
varying vec2 vTexCoord;

void main() {
    gl_Position = vec4(aPosition, 0.0, 1.0);
    vTexCoord = aTexCoord;
}
]]></vertex>
<fragment filter="nearest" output_width="500%" output_height="500%"><![CDATA[
#ifdef GL_ES
precision mediump float;
#endif

uniform sampler2D rubyTexture;
uniform vec2 rubyTextureSize;
varying vec2 vTexCoord;
// ==== MYBOY PARAMS (o emulador pode injetar #defines ANTES deste bloco) ====
#ifndef BRIGHTNESS
#define BRIGHTNESS  0.00
#endif
#ifndef CONTRAST
#define CONTRAST    1.00
#endif
#ifndef SATURATION
#define SATURATION  1.00
#endif
#ifndef GAMMA
#define GAMMA       1.00
#endif
#ifndef SHARPNESS
#define SHARPNESS   0.00
#endif
#ifndef LCD_OPACITY
#define LCD_OPACITY 0.00
#endif
#ifndef SCANLINES
#define SCANLINES   0.00
#endif
vec3 mbGammaScan(vec3 c, vec2 uv, vec2 texSize) {
    c = pow(clamp(c, 0.0, 1.0), vec3(1.0 / max(GAMMA, 0.01)));
    if (SCANLINES > 0.0) {
        float s = 0.5 + 0.5 * cos(uv.y * texSize.y * 6.2831853);
        c *= mix(1.0, 0.55 + 0.45 * s, SCANLINES);
    }
    return clamp(c, 0.0, 1.0);
}

// ==========================================
// PARÂMETROS AJUSTÁVEIS
// ==========================================

// MOTION BLUR (0.0 = Desligado, 0.5 = Suave, 1.5 = Forte)
#define MOTION_BLUR_STRENGTH  0.0
#define MOTION_BLUR_DIR_X     1.0
#define MOTION_BLUR_DIR_Y     0.0

#define EQUAL_COLOR_TOLERANCE 0.117647
#define STEEP_DIRECTION_THRESHOLD 2.2
#define DOMINANT_DIRECTION_THRESHOLD 3.6

float DistYCbCr(vec3 pixA, vec3 pixB) {
    const vec3 w = vec3(0.2627, 0.6780, 0.0593);
    vec3 diff = pixA - pixB;
    float Y = dot(diff, w);
    float Cb = 0.5319 * (diff.b - Y);
    float Cr = 0.6781 * (diff.r - Y);

    return sqrt((Y * Y) + (Cb * Cb) + (Cr * Cr));
}

bool IsPixEqual(vec3 pixA, vec3 pixB) {
    return (DistYCbCr(pixA, pixB) < EQUAL_COLOR_TOLERANCE);
}

float get_left_ratio(vec2 center, vec2 origin, vec2 direction, vec2 scale) {
    vec2 P0 = center - origin;
    vec2 proj = direction * (dot(P0, direction) / dot(direction, direction));
    vec2 distv = P0 - proj;
    vec2 orth = vec2(-direction.y, direction.x);
    float side = sign(dot(P0, orth));
    float v = side * length(distv * scale);

    return smoothstep(-0.707107, 0.707107, v);
}

vec3 P(float x, float y, vec2 coord, vec2 texel) {
    return texture2D(rubyTexture, coord + texel * vec2(x, y)).rgb;
}

void main() {
    vec2 texel = 1.0 / rubyTextureSize;
    vec2 scale = vec2(5.0, 5.0);
    vec2 pos = fract(vTexCoord * rubyTextureSize) - vec2(0.5, 0.5);
    vec2 coord = vTexCoord - pos * texel;

    vec3 A = P(-1.0, -1.0, coord, texel);
    vec3 B = P( 0.0, -1.0, coord, texel);
    vec3 C = P( 1.0, -1.0, coord, texel);
    vec3 D = P(-1.0,  0.0, coord, texel);
    vec3 E = P( 0.0,  0.0, coord, texel);
    vec3 F = P( 1.0,  0.0, coord, texel);
    vec3 G = P(-1.0,  1.0, coord, texel);
    vec3 H = P( 0.0,  1.0, coord, texel);
    vec3 I = P( 1.0,  1.0, coord, texel);

    // Substituído ivec4 por vec4 (0.0 = NONE, 1.0 = NORMAL, 2.0 = DOMINANT)
    vec4 blendResult = vec4(0.0, 0.0, 0.0, 0.0);

    // Preprocess corners
    if (!(((E == F) && (H == I)) || ((E == H) && (F == I)))) {
        float dist_H_F = DistYCbCr(G, E) + DistYCbCr(E, C) + DistYCbCr(P(0.0, 2.0, coord, texel), I) + DistYCbCr(I, P(2.0, 0.0, coord, texel)) + (4.0 * DistYCbCr(H, F));
        float dist_E_I = DistYCbCr(D, H) + DistYCbCr(H, P(1.0, 2.0, coord, texel)) + DistYCbCr(B, F) + DistYCbCr(F, P(2.0, 1.0, coord, texel)) + (4.0 * DistYCbCr(E, I));
        bool dominantGradient = (DOMINANT_DIRECTION_THRESHOLD * dist_H_F) < dist_E_I;
        blendResult.z = ((dist_H_F < dist_E_I) && (E != F) && (E != H)) ? ((dominantGradient) ? 2.0 : 1.0) : 0.0;
    }

    if (!(((D == E) && (G == H)) || ((D == G) && (E == H)))) {
        float dist_G_E = DistYCbCr(P(-2.0, 1.0, coord, texel), D) + DistYCbCr(D, B) + DistYCbCr(P(-1.0, 2.0, coord, texel), H) + DistYCbCr(H, F) + (4.0 * DistYCbCr(G, E));
        float dist_D_H = DistYCbCr(P(-2.0, 0.0, coord, texel), G) + DistYCbCr(G, P(0.0, 2.0, coord, texel)) + DistYCbCr(A, E) + DistYCbCr(E, I) + (4.0 * DistYCbCr(D, H));
        bool dominantGradient = (DOMINANT_DIRECTION_THRESHOLD * dist_D_H) < dist_G_E;
        blendResult.w = ((dist_G_E > dist_D_H) && (E != D) && (E != H)) ? ((dominantGradient) ? 2.0 : 1.0) : 0.0;
    }

    if (!(((B == C) && (E == F)) || ((B == E) && (C == F)))) {
        float dist_E_C = DistYCbCr(D, B) + DistYCbCr(B, P(1.0, -2.0, coord, texel)) + DistYCbCr(H, F) + DistYCbCr(F, P(2.0, -1.0, coord, texel)) + (4.0 * DistYCbCr(E, C));
        float dist_B_F = DistYCbCr(A, E) + DistYCbCr(E, I) + DistYCbCr(P(0.0, -2.0, coord, texel), C) + DistYCbCr(C, P(2.0, 0.0, coord, texel)) + (4.0 * DistYCbCr(B, F));
        bool dominantGradient = (DOMINANT_DIRECTION_THRESHOLD * dist_B_F) < dist_E_C;
        blendResult.y = ((dist_E_C > dist_B_F) && (E != B) && (E != F)) ? ((dominantGradient) ? 2.0 : 1.0) : 0.0;
    }

    if (!(((A == B) && (D == E)) || ((A == D) && (B == E)))) {
        float dist_D_B = DistYCbCr(P(-2.0, 0.0, coord, texel), A) + DistYCbCr(A, P(0.0, -2.0, coord, texel)) + DistYCbCr(G, E) + DistYCbCr(E, C) + (4.0 * DistYCbCr(D, B));
        float dist_A_E = DistYCbCr(P(-2.0, -1.0, coord, texel), D) + DistYCbCr(D, H) + DistYCbCr(P(-1.0, -2.0, coord, texel), B) + DistYCbCr(B, F) + (4.0 * DistYCbCr(A, E));
        bool dominantGradient = (DOMINANT_DIRECTION_THRESHOLD * dist_D_B) < dist_A_E;
        blendResult.x = ((dist_D_B < dist_A_E) && (E != D) && (E != B)) ? ((dominantGradient) ? 2.0 : 1.0) : 0.0;
    }

    vec3 res = E;

    if (blendResult.z > 0.0) {
        float dist_F_G = DistYCbCr(F, G);
        float dist_H_C = DistYCbCr(H, C);
        bool doLineBlend = (blendResult.z == 2.0 || !((blendResult.y > 0.0 && !IsPixEqual(E, G)) || (blendResult.w > 0.0 && !IsPixEqual(E, C)) || (IsPixEqual(G, H) && IsPixEqual(H, I) && IsPixEqual(I, F) && IsPixEqual(F, C) && !IsPixEqual(E, I))));

        vec2 origin = vec2(0.0, 0.707107);
        vec2 direction = vec2(1.0, -1.0);
        if (doLineBlend) {
            bool haveShallowLine = (STEEP_DIRECTION_THRESHOLD * dist_F_G <= dist_H_C) && (E != G) && (D != G);
            bool haveSteepLine = (STEEP_DIRECTION_THRESHOLD * dist_H_C <= dist_F_G) && (E != C) && (B != C);
            origin = haveShallowLine ? vec2(0.0, 0.25) : vec2(0.0, 0.5);
            direction.x += haveShallowLine ? 1.0 : 0.0;
            direction.y -= haveSteepLine ? 1.0 : 0.0;
        }
        vec3 blendPix = mix(H, F, step(DistYCbCr(E, F), DistYCbCr(E, H)));
        res = mix(res, blendPix, get_left_ratio(pos, origin, direction, scale));
    }

    if (blendResult.w > 0.0) {
        float dist_H_A = DistYCbCr(H, A);
        float dist_D_I = DistYCbCr(D, I);
        bool doLineBlend = (blendResult.w == 2.0 || !((blendResult.z > 0.0 && !IsPixEqual(E, A)) || (blendResult.x > 0.0 && !IsPixEqual(E, I)) || (IsPixEqual(A, D) && IsPixEqual(D, G) && IsPixEqual(G, H) && IsPixEqual(H, I) && !IsPixEqual(E, G))));

        vec2 origin = vec2(-0.707107, 0.0);
        vec2 direction = vec2(1.0, 1.0);
        if (doLineBlend) {
            bool haveShallowLine = (STEEP_DIRECTION_THRESHOLD * dist_H_A <= dist_D_I) && (E != A) && (B != A);
            bool haveSteepLine = (STEEP_DIRECTION_THRESHOLD * dist_D_I <= dist_H_A) && (E != I) && (F != I);
            origin = haveShallowLine ? vec2(-0.25, 0.0) : vec2(-0.5, 0.0);
            direction.y += haveShallowLine ? 1.0 : 0.0;
            direction.x += haveSteepLine ? 1.0 : 0.0;
        }
        vec3 blendPix = mix(H, D, step(DistYCbCr(E, D), DistYCbCr(E, H)));
        res = mix(res, blendPix, get_left_ratio(pos, origin, direction, scale));
    }

    if (blendResult.y > 0.0) {
        float dist_B_I = DistYCbCr(B, I);
        float dist_F_A = DistYCbCr(F, A);
        bool doLineBlend = (blendResult.y == 2.0 || !((blendResult.x > 0.0 && !IsPixEqual(E, I)) || (blendResult.z > 0.0 && !IsPixEqual(E, A)) || (IsPixEqual(I, F) && IsPixEqual(F, C) && IsPixEqual(C, B) && IsPixEqual(B, A) && !IsPixEqual(E, C))));

        vec2 origin = vec2(0.707107, 0.0);
        vec2 direction = vec2(-1.0, -1.0);
        if (doLineBlend) {
            bool haveShallowLine = (STEEP_DIRECTION_THRESHOLD * dist_B_I <= dist_F_A) && (E != I) && (H != I);
            bool haveSteepLine = (STEEP_DIRECTION_THRESHOLD * dist_F_A <= dist_B_I) && (E != A) && (D != A);
            origin = haveShallowLine ? vec2(0.25, 0.0) : vec2(0.5, 0.0);
            direction.y -= haveShallowLine ? 1.0 : 0.0;
            direction.x -= haveSteepLine ? 1.0 : 0.0;
        }
        vec3 blendPix = mix(F, B, step(DistYCbCr(E, B), DistYCbCr(E, F)));
        res = mix(res, blendPix, get_left_ratio(pos, origin, direction, scale));
    }

    if (blendResult.x > 0.0) {
        float dist_D_C = DistYCbCr(D, C);
        float dist_B_G = DistYCbCr(B, G);
        bool doLineBlend = (blendResult.x == 2.0 || !((blendResult.w > 0.0 && !IsPixEqual(E, C)) || (blendResult.y > 0.0 && !IsPixEqual(E, G)) || (IsPixEqual(C, B) && IsPixEqual(B, A) && IsPixEqual(A, D) && IsPixEqual(D, G) && !IsPixEqual(E, A))));

        vec2 origin = vec2(0.0, -0.707107);
        vec2 direction = vec2(-1.0, 1.0);
        if (doLineBlend) {
            bool haveShallowLine = (STEEP_DIRECTION_THRESHOLD * dist_D_C <= dist_B_G) && (E != C) && (F != C);
            bool haveSteepLine = (STEEP_DIRECTION_THRESHOLD * dist_B_G <= dist_D_C) && (E != G) && (H != G);
            origin = haveShallowLine ? vec2(0.0, -0.25) : vec2(0.0, -0.5);
            direction.x -= haveShallowLine ? 1.0 : 0.0;
            direction.y += haveSteepLine ? 1.0 : 0.0;
        }
        vec3 blendPix = mix(D, B, step(DistYCbCr(E, B), DistYCbCr(E, D)));
        res = mix(res, blendPix, get_left_ratio(pos, origin, direction, scale));
    }

    // Motion Blur Espacial Integrado
    if (MOTION_BLUR_STRENGTH > 0.0) {
        vec2 stepDir = vec2(MOTION_BLUR_DIR_X, MOTION_BLUR_DIR_Y) * texel * MOTION_BLUR_STRENGTH;
        vec3 mBlur = (P(stepDir.x, stepDir.y, vTexCoord, texel) + P(-stepDir.x, -stepDir.y, vTexCoord, texel)) * 0.5;
        res = mix(res, mBlur, clamp(MOTION_BLUR_STRENGTH * 0.4, 0.0, 0.7));
    }

    // Nitidez
    if (SHARPNESS > 0.0) {
        vec3 neighbors = (B + D + F + H) * 0.25;
        res = clamp(res + (res - neighbors) * SHARPNESS, 0.0, 1.0);
    }

    // Cor / Brilho / Contraste
    if (BRIGHTNESS != 0.0) res += BRIGHTNESS;
    if (CONTRAST != 1.0) res = (res - 0.5) * CONTRAST + 0.5;
    if (SATURATION != 1.0) {
        float gray = dot(res, vec3(0.2126, 0.7152, 0.0722));
        res = mix(vec3(gray), res, SATURATION);
    }
    res = clamp(res, 0.0, 1.0);

    // Efeito LCD Grid
    if (LCD_OPACITY > 0.0) {
        vec2 subcoord = vTexCoord * rubyTextureSize * 3.0;
        vec2 grid = step(0.66, fract(subcoord / 3.0));
        float mask = 1.0 - 0.6 * max(grid.x, grid.y);
        res *= mix(1.0, mask, LCD_OPACITY);
    }

    res = mbGammaScan(res, vTexCoord, rubyTextureSize);
    gl_FragColor = vec4(res, 1.0);
}
]]></fragment>
</shader>
