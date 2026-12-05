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
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
precision highp int;
#else
precision mediump float;
precision mediump int;
#endif
#endif

uniform sampler2D rubyTexture;
uniform vec2 rubyTextureSize;
varying vec2 vTexCoord;

// ==========================================
// PARÂMETROS AJUSTÁVEIS (Ajuste aqui)
// ==========================================
// ==== MYBOY PARAMS (o emulador pode injetar #defines ANTES deste bloco) ====
#ifndef BRIGHTNESS
#define BRIGHTNESS  0.00   // brilho  -0.5..0.5 (0 = neutro)
#endif
#ifndef CONTRAST
#define CONTRAST    1.00   // contraste 0.5..1.5 (1 = neutro)
#endif
#ifndef SATURATION
#define SATURATION  1.00   // saturacao 0..2 (1 = neutro)
#endif
#ifndef GAMMA
#define GAMMA       1.00   // gamma 0.5..2.0 (1 = neutro)
#endif
#ifndef SHARPNESS
#define SHARPNESS   0.00   // nitidez 0..1
#endif
#ifndef LCD_OPACITY
#define LCD_OPACITY 0.00   // grade LCD 0..1
#endif
#ifndef SCANLINES
#define SCANLINES   0.00   // scanlines 0..1
#endif
// gamma + scanlines (comum a todos os filtros)
vec3 mbGammaScan(vec3 c, vec2 uv, vec2 texSize) {
    c = pow(clamp(c, 0.0, 1.0), vec3(1.0 / max(GAMMA, 0.01)));
    if (SCANLINES > 0.0) {
        float s = 0.5 + 0.5 * cos(uv.y * texSize.y * 6.2831853);
        c *= mix(1.0, 0.55 + 0.45 * s, SCANLINES);
    }
    return clamp(c, 0.0, 1.0);
}

#define BLEND_NONE 0
#define BLEND_NORMAL 1
#define BLEND_DOMINANT 2
#define LUMINANCE_WEIGHT 1.0
#define EQUAL_COLOR_TOLERANCE (30.0 / 255.0)
#define STEEP_DIRECTION_THRESHOLD 2.2
#define DOMINANT_DIRECTION_THRESHOLD 3.6

float DistYCbCr(vec3 pixA, vec3 pixB) {
    const vec3 w = vec3(0.2627, 0.6780, 0.0593);
    const float scaleB = 0.5 / (1.0 - 0.0593);
    const float scaleR = 0.5 / (1.0 - 0.2627);
    vec3 diff = pixA - pixB;
    float Y = dot(diff.rgb, w);
    float Cb = scaleB * (diff.b - Y);
    float Cr = scaleR * (diff.r - Y);

    return sqrt(((LUMINANCE_WEIGHT * Y) * (LUMINANCE_WEIGHT * Y)) + (Cb * Cb) + (Cr * Cr));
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

    return smoothstep(-sqrt(2.0) / 2.0, sqrt(2.0) / 2.0, v);
}

vec3 P(float x, float y, vec2 coord, vec2 texel) {
    return texture2D(rubyTexture, coord + texel * vec2(x, y)).rgb;
}

// Aplicação dos ajustes de Imagem (Cor, Brilho, Contraste)
vec3 applyColorAdjustments(vec3 color) {
    // Brilho
    color += BRIGHTNESS;
    
    // Contraste
    color = (color - 0.5) * CONTRAST + 0.5;
    
    // Cor / Saturação
    float gray = dot(color, vec3(0.2126, 0.7152, 0.0722));
    color = mix(vec3(gray), color, SATURATION);
    
    return clamp(color, 0.0, 1.0);
}

// Aplicação de Nitidez (Unsharp Masking no Pixel Central)
vec3 applySharpness(vec3 center, vec3 B, vec3 D, vec3 F, vec3 H) {
    vec3 neighbors = (B + D + F + H) * 0.25;
    vec3 sharp = center + (center - neighbors) * SHARPNESS;
    return clamp(sharp, 0.0, 1.0);
}

// Aplicação de Grade de Pixel LCD (Grid Subpixel GBA)
vec3 applyLCDGrid(vec3 color, vec2 uv, vec2 textureSize) {
    if (LCD_OPACITY <= 0.0) return color;

    vec2 subcoord = uv * textureSize * 3.0; // Simulando R, G, B
    vec2 grid = step(0.66, fract(subcoord / 3.0));
    float mask = 1.0 - 0.6 * max(grid.x, grid.y);
    
    // Eleva a iluminação base da grade LCD em +3%
    mask = clamp(mask + 0.03, 0.0, 1.0);
    
    // Interpola entre a cor normal e a cor com sombra de subpixel/linhas LCD
    float factor = mix(1.0, mask, LCD_OPACITY);
    return color * factor;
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

    ivec4 blendResult = ivec4(BLEND_NONE, BLEND_NONE, BLEND_NONE, BLEND_NONE);

    // Preprocess corners
    if (!(((E == F) && (H == I)) || ((E == H) && (F == I)))) {
        float dist_H_F = DistYCbCr(G, E) + DistYCbCr(E, C) + DistYCbCr(P(0.0, 2.0, coord, texel), I) + DistYCbCr(I, P(2.0, 0.0, coord, texel)) + (4.0 * DistYCbCr(H, F));
        float dist_E_I = DistYCbCr(D, H) + DistYCbCr(H, P(1.0, 2.0, coord, texel)) + DistYCbCr(B, F) + DistYCbCr(F, P(2.0, 1.0, coord, texel)) + (4.0 * DistYCbCr(E, I));
        bool dominantGradient = (DOMINANT_DIRECTION_THRESHOLD * dist_H_F) < dist_E_I;
        blendResult.z = ((dist_H_F < dist_E_I) && (E != F) && (E != H)) ? ((dominantGradient) ? BLEND_DOMINANT : BLEND_NORMAL) : BLEND_NONE;
    }

    if (!(((D == E) && (G == H)) || ((D == G) && (E == H)))) {
        float dist_G_E = DistYCbCr(P(-2.0, 1.0, coord, texel), D) + DistYCbCr(D, B) + DistYCbCr(P(-1.0, 2.0, coord, texel), H) + DistYCbCr(H, F) + (4.0 * DistYCbCr(G, E));
        float dist_D_H = DistYCbCr(P(-2.0, 0.0, coord, texel), G) + DistYCbCr(G, P(0.0, 2.0, coord, texel)) + DistYCbCr(A, E) + DistYCbCr(E, I) + (4.0 * DistYCbCr(D, H));
        bool dominantGradient = (DOMINANT_DIRECTION_THRESHOLD * dist_D_H) < dist_G_E;
        blendResult.w = ((dist_G_E > dist_D_H) && (E != D) && (E != H)) ? ((dominantGradient) ? BLEND_DOMINANT : BLEND_NORMAL) : BLEND_NONE;
    }

    if (!(((B == C) && (E == F)) || ((B == E) && (C == F)))) {
        float dist_E_C = DistYCbCr(D, B) + DistYCbCr(B, P(1.0, -2.0, coord, texel)) + DistYCbCr(H, F) + DistYCbCr(F, P(2.0, -1.0, coord, texel)) + (4.0 * DistYCbCr(E, C));
        float dist_B_F = DistYCbCr(A, E) + DistYCbCr(E, I) + DistYCbCr(P(0.0, -2.0, coord, texel), C) + DistYCbCr(C, P(2.0, 0.0, coord, texel)) + (4.0 * DistYCbCr(B, F));
        bool dominantGradient = (DOMINANT_DIRECTION_THRESHOLD * dist_B_F) < dist_E_C;
        blendResult.y = ((dist_E_C > dist_B_F) && (E != B) && (E != F)) ? ((dominantGradient) ? BLEND_DOMINANT : BLEND_NORMAL) : BLEND_NONE;
    }

    if (!(((A == B) && (D == E)) || ((A == D) && (B == E)))) {
        float dist_D_B = DistYCbCr(P(-2.0, 0.0, coord, texel), A) + DistYCbCr(A, P(0.0, -2.0, coord, texel)) + DistYCbCr(G, E) + DistYCbCr(E, C) + (4.0 * DistYCbCr(D, B));
        float dist_A_E = DistYCbCr(P(-2.0, -1.0, coord, texel), D) + DistYCbCr(D, H) + DistYCbCr(P(-1.0, -2.0, coord, texel), B) + DistYCbCr(B, F) + (4.0 * DistYCbCr(A, E));
        bool dominantGradient = (DOMINANT_DIRECTION_THRESHOLD * dist_D_B) < dist_A_E;
        blendResult.x = ((dist_D_B < dist_A_E) && (E != D) && (E != B)) ? ((dominantGradient) ? BLEND_DOMINANT : BLEND_NORMAL) : BLEND_NONE;
    }

    vec3 res = E;

    // Aplicar blended xBR
    if (blendResult.z != BLEND_NONE) {
        float dist_F_G = DistYCbCr(F, G);
        float dist_H_C = DistYCbCr(H, C);
        bool doLineBlend = (blendResult.z == BLEND_DOMINANT || !((blendResult.y != BLEND_NONE && !IsPixEqual(E, G)) || (blendResult.w != BLEND_NONE && !IsPixEqual(E, C)) || (IsPixEqual(G, H) && IsPixEqual(H, I) && IsPixEqual(I, F) && IsPixEqual(F, C) && !IsPixEqual(E, I))));

        vec2 origin = vec2(0.0, 1.0 / sqrt(2.0));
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

    if (blendResult.w != BLEND_NONE) {
        float dist_H_A = DistYCbCr(H, A);
        float dist_D_I = DistYCbCr(D, I);
        bool doLineBlend = (blendResult.w == BLEND_DOMINANT || !((blendResult.z != BLEND_NONE && !IsPixEqual(E, A)) || (blendResult.x != BLEND_NONE && !IsPixEqual(E, I)) || (IsPixEqual(A, D) && IsPixEqual(D, G) && IsPixEqual(G, H) && IsPixEqual(H, I) && !IsPixEqual(E, G))));

        vec2 origin = vec2(-1.0 / sqrt(2.0), 0.0);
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

    if (blendResult.y != BLEND_NONE) {
        float dist_B_I = DistYCbCr(B, I);
        float dist_F_A = DistYCbCr(F, A);
        bool doLineBlend = (blendResult.y == BLEND_DOMINANT || !((blendResult.x != BLEND_NONE && !IsPixEqual(E, I)) || (blendResult.z != BLEND_NONE && !IsPixEqual(E, A)) || (IsPixEqual(I, F) && IsPixEqual(F, C) && IsPixEqual(C, B) && IsPixEqual(B, A) && !IsPixEqual(E, C))));

        vec2 origin = vec2(1.0 / sqrt(2.0), 0.0);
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

    if (blendResult.x != BLEND_NONE) {
        float dist_D_C = DistYCbCr(D, C);
        float dist_B_G = DistYCbCr(B, G);
        bool doLineBlend = (blendResult.x == BLEND_DOMINANT || !((blendResult.w != BLEND_NONE && !IsPixEqual(E, C)) || (blendResult.y != BLEND_NONE && !IsPixEqual(E, G)) || (IsPixEqual(C, B) && IsPixEqual(B, A) && IsPixEqual(A, D) && IsPixEqual(D, G) && !IsPixEqual(E, A))));

        vec2 origin = vec2(0.0, -1.0 / sqrt(2.0));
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

    // --- PÓS-PROCESSAMENTO ---
    // 1. Nitidez
    if (SHARPNESS > 0.0) {
        res = applySharpness(res, B, D, F, H);
    }

    // 2. Cor / Brilho / Contraste
    res = applyColorAdjustments(res);

    // 3. Efeito LCD Grid
    res = applyLCDGrid(res, vTexCoord, rubyTextureSize);
    res = mbGammaScan(res, vTexCoord, rubyTextureSize);

    gl_FragColor = vec4(res, 1.0);
}
]]></fragment>
</shader>
