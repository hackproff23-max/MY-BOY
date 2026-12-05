<shader language="GLSL">
<vertex><![CDATA[
uniform vec2 rubyTextureSize;
attribute vec2 aPosition, aTexCoord;
varying vec2 vTexCoord;

void main() {
    gl_Position = vec4(aPosition, 0.0, 1.0);
    vTexCoord = aTexCoord;
}
]]></vertex>
<fragment filter="nearest" output_width="300%" output_height="300%"><![CDATA[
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
// PARÂMETROS
// ==========================================
#define EQUAL_TOLERANCE 0.117647
#define STEEP_THRESH    2.2
#define DOM_THRESH      3.6

float DistYCbCr(vec3 a, vec3 b) {
    vec3 d = a - b;
    float Y = dot(d, vec3(0.2627, 0.6780, 0.0593));
    return length(vec3(Y, 0.5319 * (d.b - Y), 0.6781 * (d.r - Y)));
}

bool IsEqual(vec3 a, vec3 b) {
    return DistYCbCr(a, b) < EQUAL_TOLERANCE;
}

float get_ratio(vec2 pos, vec2 orig, vec2 dir) {
    vec2 P0 = pos - orig;
    vec2 proj = dir * (dot(P0, dir) / dot(dir, dir));
    float side = sign(P0.x * -dir.y + P0.y * dir.x);
    return smoothstep(-0.707107, 0.707107, side * length((P0 - proj) * 5.0));
}

vec3 P(float x, float y, vec2 c, vec2 t) {
    return texture2D(rubyTexture, c + t * vec2(x, y)).rgb;
}

void main() {
    vec2 t = 1.0 / rubyTextureSize;
    vec2 pos = fract(vTexCoord * rubyTextureSize) - 0.5;
    vec2 c = vTexCoord - pos * t;

    // Matriz de Amostragem 3x3
    vec3 A = P(-1.,-1.,c,t), B = P( 0.,-1.,c,t), C = P( 1.,-1.,c,t);
    vec3 D = P(-1., 0.,c,t), E = P( 0., 0.,c,t), F = P( 1., 0.,c,t);
    vec3 G = P(-1., 1.,c,t), H = P( 0., 1.,c,t), I = P( 1., 1.,c,t);

    vec4 blend = vec4(0.0);

    // Avaliação dos 4 Cantos (z=SE, w=SW, y=NE, x=NW)
    if (!(((E==F)&&(H==I))||((E==H)&&(F==I)))) {
        float dHF = DistYCbCr(G,E)+DistYCbCr(E,C)+DistYCbCr(P(0.,2.,c,t),I)+DistYCbCr(I,P(2.,0.,c,t))+4.*DistYCbCr(H,F);
        float dEI = DistYCbCr(D,H)+DistYCbCr(H,P(1.,2.,c,t))+DistYCbCr(B,F)+DistYCbCr(F,P(2.,1.,c,t))+4.*DistYCbCr(E,I);
        blend.z = (dHF < dEI && E!=F && E!=H) ? ((DOM_THRESH*dHF < dEI) ? 2.0 : 1.0) : 0.0;
    }
    if (!(((D==E)&&(G==H))||((D==G)&&(E==H)))) {
        float dGE = DistYCbCr(P(-2.,1.,c,t),D)+DistYCbCr(D,B)+DistYCbCr(P(-1.,2.,c,t),H)+DistYCbCr(H,F)+4.*DistYCbCr(G,E);
        float dDH = DistYCbCr(P(-2.,0.,c,t),G)+DistYCbCr(G,P(0.,2.,c,t))+DistYCbCr(A,E)+DistYCbCr(E,I)+4.*DistYCbCr(D,H);
        blend.w = (dGE > dDH && E!=D && E!=H) ? ((DOM_THRESH*dDH < dGE) ? 2.0 : 1.0) : 0.0;
    }
    if (!(((B==C)&&(E==F))||((B==E)&&(C==F)))) {
        float dEC = DistYCbCr(D,B)+DistYCbCr(B,P(1.,-2.,c,t))+DistYCbCr(H,F)+DistYCbCr(F,P(2.,-1.,c,t))+4.*DistYCbCr(E,C);
        float dBF = DistYCbCr(A,E)+DistYCbCr(E,I)+DistYCbCr(P(0.,-2.,c,t),C)+DistYCbCr(C,P(2.,0.,c,t))+4.*DistYCbCr(B,F);
        blend.y = (dEC > dBF && E!=B && E!=F) ? ((DOM_THRESH*dBF < dEC) ? 2.0 : 1.0) : 0.0;
    }
    if (!(((A==B)&&(D==E))||((A==D)&&(B==E)))) {
        float dDB = DistYCbCr(P(-2.,0.,c,t),A)+DistYCbCr(A,P(0.,-2.,c,t))+DistYCbCr(G,E)+DistYCbCr(E,C)+4.*DistYCbCr(D,B);
        float dAE = DistYCbCr(P(-2.,-1.,c,t),D)+DistYCbCr(D,H)+DistYCbCr(P(-1.,-2.,c,t),B)+DistYCbCr(B,F)+4.*DistYCbCr(A,E);
        blend.x = (dDB < dAE && E!=D && E!=B) ? ((DOM_THRESH*dDB < dAE) ? 2.0 : 1.0) : 0.0;
    }

    vec3 res = E;

    // Interpolação dos Cantos
    if (blend.z > 0.0) {
        bool dL = (blend.z == 2.0 || !((blend.y > 0.0 && !IsEqual(E,G)) || (blend.w > 0.0 && !IsEqual(E,C))));
        bool st = dL && (STEEP_THRESH * DistYCbCr(F,G) <= DistYCbCr(H,C));
        vec2 orig = (st && E!=G && D!=G) ? vec2(0.0, 0.25) : vec2(0.0, 0.5);
        vec2 dir = vec2(1.0, -1.0) + vec2(st ? 1.0 : 0.0, (dL && STEEP_THRESH * DistYCbCr(H,C) <= DistYCbCr(F,G)) ? -1.0 : 0.0);
        res = mix(res, mix(H, F, step(DistYCbCr(E,F), DistYCbCr(E,H))), get_ratio(pos, orig, dir));
    }
    if (blend.w > 0.0) {
        bool dL = (blend.w == 2.0 || !((blend.z > 0.0 && !IsEqual(E,A)) || (blend.x > 0.0 && !IsEqual(E,I))));
        bool st = dL && (STEEP_THRESH * DistYCbCr(H,A) <= DistYCbCr(D,I));
        vec2 orig = (st && E!=A && B!=A) ? vec2(-0.25, 0.0) : vec2(-0.5, 0.0);
        vec2 dir = vec2(1.0, 1.0) + vec2((dL && STEEP_THRESH * DistYCbCr(D,I) <= DistYCbCr(H,A)) ? 1.0 : 0.0, st ? 1.0 : 0.0);
        res = mix(res, mix(H, D, step(DistYCbCr(E,D), DistYCbCr(E,H))), get_ratio(pos, orig, dir));
    }
    if (blend.y > 0.0) {
        bool dL = (blend.y == 2.0 || !((blend.x > 0.0 && !IsEqual(E,I)) || (blend.z > 0.0 && !IsEqual(E,A))));
        bool st = dL && (STEEP_THRESH * DistYCbCr(B,I) <= DistYCbCr(F,A));
        vec2 orig = (st && E!=I && H!=I) ? vec2(0.25, 0.0) : vec2(0.5, 0.0);
        vec2 dir = vec2(-1.0, -1.0) + vec2((dL && STEEP_THRESH * DistYCbCr(F,A) <= DistYCbCr(B,I)) ? -1.0 : 0.0, st ? -1.0 : 0.0);
        res = mix(res, mix(F, B, step(DistYCbCr(E,B), DistYCbCr(E,F))), get_ratio(pos, orig, dir));
    }
    if (blend.x > 0.0) {
        bool dL = (blend.x == 2.0 || !((blend.w > 0.0 && !IsEqual(E,C)) || (blend.y > 0.0 && !IsEqual(E,G))));
        bool st = dL && (STEEP_THRESH * DistYCbCr(D,C) <= DistYCbCr(B,G));
        vec2 orig = (st && E!=C && F!=C) ? vec2(0.0, -0.25) : vec2(0.0, -0.5);
        vec2 dir = vec2(-1.0, 1.0) + vec2(st ? -1.0 : 0.0, (dL && STEEP_THRESH * DistYCbCr(B,G) <= DistYCbCr(D,C)) ? 1.0 : 0.0);
        res = mix(res, mix(D, B, step(DistYCbCr(E,B), DistYCbCr(E,D))), get_ratio(pos, orig, dir));
    }

    // Cor / Ajustes
    res = clamp((res + BRIGHTNESS - 0.5) * CONTRAST + 0.5, 0.0, 1.0);
    res = mix(vec3(dot(res, vec3(0.2126, 0.7152, 0.0722))), res, SATURATION);
    if (LCD_OPACITY > 0.0) res *= 1.0 - 0.6 * LCD_OPACITY * max(step(0.66, fract(vTexCoord.x * rubyTextureSize.x)), step(0.66, fract(vTexCoord.y * rubyTextureSize.y)));

    res = mbGammaScan(res, vTexCoord, rubyTextureSize);
    gl_FragColor = vec4(clamp(res, 0.0, 1.0), 1.0);
}
]]></fragment>
</shader>
