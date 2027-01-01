<?xml version="1.0" encoding="UTF-8"?>
<!-- Baseado no SABR de Joshua Street (GPL-2.0 ou posterior) -->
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
precision mediump int;
#endif
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#endif

const float XBR_SCALE = 3.0;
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
vec3 mbPost(vec3 c, vec2 uv, vec2 ts) {
    c += BRIGHTNESS;
    c = (c - 0.5) * CONTRAST + 0.5;
    float g = dot(c, vec3(0.2126, 0.7152, 0.0722));
    c = clamp(mix(vec3(g), c, SATURATION), 0.0, 1.0);
    if (LCD_OPACITY > 0.0) c *= 1.0 - 0.6 * LCD_OPACITY * max(step(0.66, fract(uv.x * ts.x)), step(0.66, fract(uv.y * ts.y)));
    return mbGammaScan(c, uv, ts);
}

const vec3 Y = vec3(0.2126, 0.7152, 0.0722);

vec4 df4(vec4 p, vec4 q) { return abs(p - q); }
vec4 nq(vec4 p, vec4 q) { return step(vec4(0.32), abs(p - q)); }
vec3 px(float x, float y) {
    vec2 t = (floor(vTexCoord * rubyTextureSize) + 0.5 + vec2(x, y)) / rubyTextureSize;
    return texture2D(rubyTexture, t).rgb;
}
float l(vec3 c) { return dot(c, Y) * 3.0; }
vec4 sm(vec4 C, vec4 M, vec4 v) { return smoothstep(C - M, C + M, v); }

void mbMain() {
    vec3 E = px(0.0, 0.0);
    vec3 res = E;
    if (XBR_SCALE > 1.5) {
        vec2 fp = fract(vTexCoord * rubyTextureSize);
        vec3 B = px(0.0, -1.0), D = px(-1.0, 0.0), F = px(1.0, 0.0), H = px(0.0, 1.0);
        vec3 A = px(-1.0, -1.0), C = px(1.0, -1.0), G = px(-1.0, 1.0), I = px(1.0, 1.0);
        vec4 b = vec4(l(B), l(D), l(H), l(F));
        vec4 c = vec4(l(C), l(A), l(G), l(I));
        vec4 d = b.yzwx, e = vec4(l(E)), f = b.wxyz, g = c.zwxy, h = b.zwxy, i = c.wxyz;
        vec4 i4 = vec4(l(px(2.0, 1.0)), l(px(1.0, -2.0)), l(px(-2.0, -1.0)), l(px(-1.0, 2.0)));
        vec4 i5 = vec4(l(px(1.0, 2.0)), l(px(2.0, -1.0)), l(px(-1.0, -2.0)), l(px(-2.0, 1.0)));
        vec4 h5 = vec4(l(px(0.0, 2.0)), l(px(2.0, 0.0)), l(px(0.0, -2.0)), l(px(-2.0, 0.0)));
        vec4 f4 = h5.yzwx;

        vec4 l45 = vec4(1.0, -1.0, -1.0, 1.0) * fp.y + vec4(1.0, 1.0, -1.0, -1.0) * fp.x;
        vec4 l30 = vec4(1.0, -1.0, -1.0, 1.0) * fp.y + vec4(0.5, 2.0, -0.5, -2.0) * fp.x;
        vec4 l60 = vec4(1.0, -1.0, -1.0, 1.0) * fp.y + vec4(2.0, 0.5, -2.0, -0.5) * fp.x;
        vec4 C45 = vec4(1.5, 0.5, -0.5, 0.5);
        vec4 M30 = vec4(0.2, 0.4, 0.2, 0.4);
        vec4 ma45 = sm(C45, vec4(0.4), l45);
        vec4 marn = sm(C45 + 0.2, vec4(0.4), l45);
        vec4 ma30 = sm(vec4(1.0, 1.0, -0.5, 0.0), M30, l30);
        vec4 ma60 = sm(vec4(2.0, 0.0, -1.0, 0.5), M30.yxwz, l60);

        vec4 wd1 = df4(e, c) + df4(e, g) + df4(i, h5) + df4(i, f4) + 4.0 * df4(h, f);
        vec4 wd2 = df4(h, d) + df4(h, i5) + df4(f, i4) + df4(f, b) + 4.0 * df4(e, i);
        vec4 r = nq(e, f) * nq(e, h);
        vec4 e45 = r * (1.0 - step(wd2, wd1));
        vec4 ern = r * step(wd1, wd2);
        vec4 e30 = step(2.0 * df4(f, g), df4(h, c)) * nq(e, g) * nq(d, g) * e45;
        vec4 e60 = step(2.0 * df4(h, c), df4(f, g)) * nq(e, c) * nq(b, c) * e45;

        vec4 m = max(max(e30 * ma30, e60 * ma60), max(e45 * ma45, ern * marn));
        vec4 p = step(df4(e, f), df4(e, h));

        vec3 r1 = mix(E, mix(H, F, p.x), m.x);
        r1 = mix(r1, mix(B, D, p.z), m.z);
        vec3 r2 = mix(E, mix(F, B, p.y), m.y);
        r2 = mix(r2, mix(D, H, p.w), m.w);
        res = mix(r1, r2, step(dot(abs(E - r1), vec3(1.0)), dot(abs(E - r2), vec3(1.0))));
        res += (res - (B + D + F + H) * 0.25) * SHARPNESS;
    }
    gl_FragColor = vec4(clamp(res, 0.0, 1.0), 1.0);
}

void main() {
    mbMain();
    gl_FragColor = vec4(mbPost(gl_FragColor.rgb, vTexCoord, rubyTextureSize), 1.0);
}
]]></fragment>
</shader>
