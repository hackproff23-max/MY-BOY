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

// J5 Prime: xBR simples. So calcula o canto mais proximo (8 leituras, sem sqrt).
float d(vec3 a, vec3 b) {
    vec3 v = a - b;
    return abs(dot(v, vec3(0.30, 0.59, 0.11))) + 0.25 * (abs(v.r - v.g) + abs(v.b - v.g));
}

vec3 T(vec2 uv) { return texture2D(rubyTexture, uv).rgb; }

void main() {
    vec2 texel = 1.0 / rubyTextureSize;
    vec2 pos = fract(vTexCoord * rubyTextureSize) - 0.5;
    vec2 c = vTexCoord - pos * texel;
    vec2 q = vec2(pos.x < 0.0 ? -texel.x : texel.x, pos.y < 0.0 ? -texel.y : texel.y);

    vec3 E = T(c);
    vec3 F = T(c + vec2(q.x, 0.0));
    vec3 H = T(c + vec2(0.0, q.y));
    vec3 B = T(c - vec2(0.0, q.y));
    vec3 D = T(c - vec2(q.x, 0.0));
    vec3 res = E;

    float w = smoothstep(0.30, 0.80, abs(pos.x) + abs(pos.y));
    if (w > 0.0 && d(E, F) > 0.08 && d(E, H) > 0.08) {
        vec3 I = T(c + q);
        vec3 C = T(c + vec2(q.x, -q.y));
        vec3 G = T(c + vec2(-q.x, q.y));
        float edge = d(E, C) + d(E, G) + 4.0 * d(H, F);
        float keep = d(H, D) + d(F, B) + 4.0 * d(E, I);
        if (edge < keep) res = mix(E, d(E, F) <= d(E, H) ? F : H, w);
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
