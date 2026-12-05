<shader language="GLSL">
<vertex><![CDATA[
uniform mediump vec2 rubyTextureSize;
attribute vec2 aPosition;
attribute vec2 aTexCoord;
varying vec2 vTexCoord;
varying vec2 vA;
varying vec2 vB;
varying vec2 vC;
varying vec2 vD;
varying vec2 vF;
varying vec2 vG;
varying vec2 vH;
varying vec2 vI;

void main() {
    vec2 t = 1.0 / rubyTextureSize;
    vA = aTexCoord + t * vec2(-1.0, -1.0);
    vB = aTexCoord + t * vec2(0.0, -1.0);
    vC = aTexCoord + t * vec2(1.0, -1.0);
    vD = aTexCoord + t * vec2(-1.0, 0.0);
    vF = aTexCoord + t * vec2(1.0, 0.0);
    vG = aTexCoord + t * vec2(-1.0, 1.0);
    vH = aTexCoord + t * vec2(0.0, 1.0);
    vI = aTexCoord + t * vec2(1.0, 1.0);

    gl_Position = vec4(aPosition, 0.0, 1.0);
    vTexCoord = aTexCoord;
}
]]></vertex>
<fragment filter="nearest" output_width="280%" output_height="280%"><![CDATA[
#ifdef GL_ES
precision mediump float;
#endif

uniform sampler2D rubyTexture;
uniform vec2 rubyTextureSize;
varying vec2 vTexCoord;
varying vec2 vA;
varying vec2 vB;
varying vec2 vC;
varying vec2 vD;
varying vec2 vF;
varying vec2 vG;
varying vec2 vH;
varying vec2 vI;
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

#define EQUAL_COLOR_TOLERANCE 0.117647
#define STEEP_THRESHOLD 2.2
#define DOMINANT_THRESHOLD 3.6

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

    // Amostragem da matriz xBR
    vec3 B = texture2D(rubyTexture, vB).rgb;
    vec3 D = texture2D(rubyTexture, vD).rgb;
    vec3 E = texture2D(rubyTexture, vTexCoord).rgb;
    vec3 F = texture2D(rubyTexture, vF).rgb;
    vec3 H = texture2D(rubyTexture, vH).rgb;

    // J5 Prime: um canto so mistura se E difere dos dois vizinhos dele.
    bool ef = (E != F), eh = (E != H), ed = (E != D), eb = (E != B);
    bool cz = ef && eh, cw = ed && eh, cy = eb && ef, cx = ed && eb;
    vec3 A = E, C = E, G = E, I = E;
    // Area lisa ou borda reta: pula as leituras extras (saida identica)
    if (cz || cw || cy || cx) {
        A = texture2D(rubyTexture, vA).rgb;
        C = texture2D(rubyTexture, vC).rgb;
        G = texture2D(rubyTexture, vG).rgb;
        I = texture2D(rubyTexture, vI).rgb;
    }

    // Controle de Blending (0.0 = NONE, 1.0 = NORMAL, 2.0 = DOMINANT)
    vec4 blendResult = vec4(0.0);

    // Canto Inferior Direito (z)
    if (cz) {
        float dist_H_F = DistYCbCr(G, E) + DistYCbCr(E, C) + DistYCbCr(P(0.0, 2.0, coord, texel), I) + DistYCbCr(I, P(2.0, 0.0, coord, texel)) + (4.0 * DistYCbCr(H, F));
        float dist_E_I = DistYCbCr(D, H) + DistYCbCr(H, P(1.0, 2.0, coord, texel)) + DistYCbCr(B, F) + DistYCbCr(F, P(2.0, 1.0, coord, texel)) + (4.0 * DistYCbCr(E, I));
        blendResult.z = ((dist_H_F < dist_E_I) && (E != F) && (E != H)) ? (((DOMINANT_THRESHOLD * dist_H_F) < dist_E_I) ? 2.0 : 1.0) : 0.0;
    }

    // Canto Inferior Esquerdo (w)
    if (cw) {
        float dist_G_E = DistYCbCr(P(-2.0, 1.0, coord, texel), D) + DistYCbCr(D, B) + DistYCbCr(P(-1.0, 2.0, coord, texel), H) + DistYCbCr(H, F) + (4.0 * DistYCbCr(G, E));
        float dist_D_H = DistYCbCr(P(-2.0, 0.0, coord, texel), G) + DistYCbCr(G, P(0.0, 2.0, coord, texel)) + DistYCbCr(A, E) + DistYCbCr(E, I) + (4.0 * DistYCbCr(D, H));
        blendResult.w = ((dist_G_E > dist_D_H) && (E != D) && (E != H)) ? (((DOMINANT_THRESHOLD * dist_D_H) < dist_G_E) ? 2.0 : 1.0) : 0.0;
    }

    // Canto Superior Direito (y)
    if (cy) {
        float dist_E_C = DistYCbCr(D, B) + DistYCbCr(B, P(1.0, -2.0, coord, texel)) + DistYCbCr(H, F) + DistYCbCr(F, P(2.0, -1.0, coord, texel)) + (4.0 * DistYCbCr(E, C));
        float dist_B_F = DistYCbCr(A, E) + DistYCbCr(E, I) + DistYCbCr(P(0.0, -2.0, coord, texel), C) + DistYCbCr(C, P(2.0, 0.0, coord, texel)) + (4.0 * DistYCbCr(B, F));
        blendResult.y = ((dist_E_C > dist_B_F) && (E != B) && (E != F)) ? (((DOMINANT_THRESHOLD * dist_B_F) < dist_E_C) ? 2.0 : 1.0) : 0.0;
    }

    // Canto Superior Esquerdo (x)
    if (cx) {
        float dist_D_B = DistYCbCr(P(-2.0, 0.0, coord, texel), A) + DistYCbCr(A, P(0.0, -2.0, coord, texel)) + DistYCbCr(G, E) + DistYCbCr(E, C) + (4.0 * DistYCbCr(D, B));
        float dist_A_E = DistYCbCr(P(-2.0, -1.0, coord, texel), D) + DistYCbCr(D, H) + DistYCbCr(P(-1.0, -2.0, coord, texel), B) + DistYCbCr(B, F) + (4.0 * DistYCbCr(A, E));
        blendResult.x = ((dist_D_B < dist_A_E) && (E != D) && (E != B)) ? (((DOMINANT_THRESHOLD * dist_D_B) < dist_A_E) ? 2.0 : 1.0) : 0.0;
    }

    vec3 res = E;

    // Suavização dos 4 Cantos
    if (blendResult.z > 0.0) {
        float dist_F_G = DistYCbCr(F, G), dist_H_C = DistYCbCr(H, C);
        bool doLine = (blendResult.z == 2.0 || !((blendResult.y > 0.0 && !IsPixEqual(E, G)) || (blendResult.w > 0.0 && !IsPixEqual(E, C))));
        vec2 origin = (doLine && (STEEP_THRESHOLD * dist_F_G <= dist_H_C) && (E != G) && (D != G)) ? vec2(0.0, 0.25) : vec2(0.0, 0.5);
        vec2 dir = vec2(1.0, -1.0) + vec2((doLine && (STEEP_THRESHOLD * dist_F_G <= dist_H_C)) ? 1.0 : 0.0, (doLine && (STEEP_THRESHOLD * dist_H_C <= dist_F_G)) ? -1.0 : 0.0);
        res = mix(res, mix(H, F, step(DistYCbCr(E, F), DistYCbCr(E, H))), get_left_ratio(pos, origin, dir, scale));
    }

    if (blendResult.w > 0.0) {
        float dist_H_A = DistYCbCr(H, A), dist_D_I = DistYCbCr(D, I);
        bool doLine = (blendResult.w == 2.0 || !((blendResult.z > 0.0 && !IsPixEqual(E, A)) || (blendResult.x > 0.0 && !IsPixEqual(E, I))));
        vec2 origin = (doLine && (STEEP_THRESHOLD * dist_H_A <= dist_D_I) && (E != A) && (B != A)) ? vec2(-0.25, 0.0) : vec2(-0.5, 0.0);
        vec2 dir = vec2(1.0, 1.0) + vec2((doLine && (STEEP_THRESHOLD * dist_D_I <= dist_H_A)) ? 1.0 : 0.0, (doLine && (STEEP_THRESHOLD * dist_H_A <= dist_D_I)) ? 1.0 : 0.0);
        res = mix(res, mix(H, D, step(DistYCbCr(E, D), DistYCbCr(E, H))), get_left_ratio(pos, origin, dir, scale));
    }

    if (blendResult.y > 0.0) {
        float dist_B_I = DistYCbCr(B, I), dist_F_A = DistYCbCr(F, A);
        bool doLine = (blendResult.y == 2.0 || !((blendResult.x > 0.0 && !IsPixEqual(E, I)) || (blendResult.z > 0.0 && !IsPixEqual(E, A))));
        vec2 origin = (doLine && (STEEP_THRESHOLD * dist_B_I <= dist_F_A) && (E != I) && (H != I)) ? vec2(0.25, 0.0) : vec2(0.5, 0.0);
        vec2 dir = vec2(-1.0, -1.0) + vec2((doLine && (STEEP_THRESHOLD * dist_F_A <= dist_B_I)) ? -1.0 : 0.0, (doLine && (STEEP_THRESHOLD * dist_B_I <= dist_F_A)) ? -1.0 : 0.0);
        res = mix(res, mix(F, B, step(DistYCbCr(E, B), DistYCbCr(E, F))), get_left_ratio(pos, origin, dir, scale));
    }

    if (blendResult.x > 0.0) {
        float dist_D_C = DistYCbCr(D, C), dist_B_G = DistYCbCr(B, G);
        bool doLine = (blendResult.x == 2.0 || !((blendResult.w > 0.0 && !IsPixEqual(E, C)) || (blendResult.y > 0.0 && !IsPixEqual(E, G))));
        vec2 origin = (doLine && (STEEP_THRESHOLD * dist_D_C <= dist_B_G) && (E != C) && (F != C)) ? vec2(0.0, -0.25) : vec2(0.0, -0.5);
        vec2 dir = vec2(-1.0, 1.0) + vec2((doLine && (STEEP_THRESHOLD * dist_D_C <= dist_B_G)) ? -1.0 : 0.0, (doLine && (STEEP_THRESHOLD * dist_B_G <= dist_D_C)) ? 1.0 : 0.0);
        res = mix(res, mix(D, B, step(DistYCbCr(E, B), DistYCbCr(E, D))), get_left_ratio(pos, origin, dir, scale));
    }

    // Pós-Processamento (Nitidez, Cor e LCD)
    if (SHARPNESS > 0.0) res = clamp(res + (res - (B + D + F + H) * 0.25) * SHARPNESS, 0.0, 1.0);
    if (BRIGHTNESS != 0.0) res += BRIGHTNESS;
    if (CONTRAST != 1.0) res = (res - 0.5) * CONTRAST + 0.5;
    if (SATURATION != 1.0) res = mix(vec3(dot(res, vec3(0.2126, 0.7152, 0.0722))), res, SATURATION);
    if (LCD_OPACITY > 0.0) res *= 1.0 - 0.6 * LCD_OPACITY * max(step(0.66, fract(vTexCoord.x * rubyTextureSize.x)), step(0.66, fract(vTexCoord.y * rubyTextureSize.y)));

    res = mbGammaScan(res, vTexCoord, rubyTextureSize);
    gl_FragColor = vec4(clamp(res, 0.0, 1.0), 1.0);
}
]]></fragment>
</shader>
