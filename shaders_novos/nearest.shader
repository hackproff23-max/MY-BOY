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
<fragment filter="nearest"><![CDATA[
#ifdef GL_ES
precision mediump float;
#endif
uniform sampler2D rubyTexture;
uniform vec2 rubyTextureSize;
varying vec2 vTexCoord;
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
void main() {
    vec3 res = texture2D(rubyTexture, vTexCoord).rgb;
    res += BRIGHTNESS;
    res = (res - 0.5) * CONTRAST + 0.5;
    float g = dot(res, vec3(0.2126, 0.7152, 0.0722));
    res = mix(vec3(g), res, SATURATION);
    if (LCD_OPACITY > 0.0) {
        vec2 sc = vTexCoord * rubyTextureSize * 3.14159265;
        res *= mix(1.0, clamp(abs(sin(sc.x)) * abs(sin(sc.y)) + 0.03, 0.0, 1.0), LCD_OPACITY);
    }
    gl_FragColor = vec4(mbGammaScan(res, vTexCoord, rubyTextureSize), 1.0);
}
]]></fragment>
</shader>
