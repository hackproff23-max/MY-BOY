<?xml version="1.0" encoding="UTF-8"?>
<!-- HQ no estilo hq2x, sem tabela (nao e o hqx original) -->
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

void mbMain() {
    vec3 res = texture2D(rubyTexture, vTexCoord).rgb;
    if (XBR_SCALE > 1.5) {
        vec2 h = 0.5 / rubyTextureSize;
        vec2 dx = vec2(h.x, 0.0), dy = vec2(0.0, h.y);
        vec2 g1 = vec2(h.x, h.y), g2 = vec2(-h.x, h.y);
        vec3 dt = vec3(1.0);
        vec3 c00 = texture2D(rubyTexture, vTexCoord - g1).rgb;
        vec3 c10 = texture2D(rubyTexture, vTexCoord - dy).rgb;
        vec3 c20 = texture2D(rubyTexture, vTexCoord - g2).rgb;
        vec3 c01 = texture2D(rubyTexture, vTexCoord - dx).rgb;
        vec3 c11 = res;
        vec3 c21 = texture2D(rubyTexture, vTexCoord + dx).rgb;
        vec3 c02 = texture2D(rubyTexture, vTexCoord + g2).rgb;
        vec3 c12 = texture2D(rubyTexture, vTexCoord + dy).rgb;
        vec3 c22 = texture2D(rubyTexture, vTexCoord + g1).rgb;
        float md1 = dot(abs(c00 - c22), dt);
        float md2 = dot(abs(c02 - c20), dt);
        float w1 = dot(abs(c22 - c11), dt) * md2;
        float w2 = dot(abs(c02 - c11), dt) * md1;
        float w3 = dot(abs(c00 - c11), dt) * md2;
        float w4 = dot(abs(c20 - c11), dt) * md1;
        float t1 = w1 + w3, t2 = w2 + w4;
        float ww = max(t1, t2) + 0.0001;
        c11 = (w1 * c00 + w2 * c20 + w3 * c22 + w4 * c02 + ww * c11) / (t1 + t2 + ww);
        float lc1 = -0.25 / (0.12 * dot(c10 + c12 + c11, dt) + 0.25);
        float lc2 = -0.25 / (0.12 * dot(c01 + c21 + c11, dt) + 0.25);
        w1 = clamp(lc1 * dot(abs(c11 - c10), dt) + 0.325, -0.05, 0.25);
        w2 = clamp(lc2 * dot(abs(c11 - c21), dt) + 0.325, -0.05, 0.25);
        w3 = clamp(lc1 * dot(abs(c11 - c12), dt) + 0.325, -0.05, 0.25);
        w4 = clamp(lc2 * dot(abs(c11 - c01), dt) + 0.325, -0.05, 0.25);
        res = w1 * c10 + w2 * c21 + w3 * c12 + w4 * c01 + (1.0 - w1 - w2 - w3 - w4) * c11;
        res += (res - (c10 + c01 + c21 + c12) * 0.25) * SHARPNESS;
    }
    gl_FragColor = vec4(clamp(res, 0.0, 1.0), 1.0);
}

void main() {
    mbMain();
    gl_FragColor = vec4(mbPost(gl_FragColor.rgb, vTexCoord, rubyTextureSize), 1.0);
}
]]></fragment>
</shader>
