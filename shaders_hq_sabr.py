#!/usr/bin/env python3
"""Adiciona HQ e SABR (1x a 5x) ao lado do xBR. Rode na raiz do MY-BOY."""
import sys, re
from pathlib import Path

X = Path("APKTOOL/assets/xbr-unico.shader")
J = Path("java/com/fastemulator/gba/MbShader.java")
if not X.exists() or not J.exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")
x = X.read_text(encoding="utf-8").replace("\r\n", "\n")
j = J.read_text(encoding="utf-8").replace("\r\n", "\n")

a = x.find("// ==== MYBOY PARAMS")
b = x.find("void mbMain()")
c = x.rfind("void main() {")
v = x.find("<vertex>")
f = x.find("<fragment ")
if min(a, b, c, v, f) < 0 or '"500%"' not in x:
    sys.exit("ERRO: xbr-unico.shader diferente do esperado; nada foi alterado")
vertex = x[v:f]
params, main = x[a:b], x[c:]
HEAD = '''<fragment filter="nearest" output_width="500%" output_height="500%"><![CDATA[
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

'''

HQ = '''void mbMain() {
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

'''

SABR = '''const vec3 Y = vec3(0.2126, 0.7152, 0.0722);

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

'''

def monta(nota, corpo):
    return ('<?xml version="1.0" encoding="UTF-8"?>\n<!-- ' + nota + ' -->\n<shader language="GLSL">\n'
            + vertex + HEAD + params + corpo + main)

def troca(s, velho, novo, n=1):
    if s.count(velho) != n:
        sys.exit(f"ERRO: MbShader.java diferente do esperado ({velho}); nada foi alterado")
    return s.replace(velho, novo)

if "hq-unico" not in j:
    j = troca(j, 'XBR = "xbr-unico.shader", ', 'XBR = "xbr-unico.shader", HQ = "hq-unico.shader", SABR = "sabr-unico.shader", ')
    j = troca(j, 'if (!XBR.equals(name)) return assets.open(name);', 'if (!escala(name)) return assets.open(name);')
    j = troca(j, 'private static String current() {',
              'private static boolean escala(String name) {\n        return XBR.equals(name) || HQ.equals(name) || SABR.equals(name);\n    }\n\n    private static String current() {')
    j = troca(j, 'list.add(XBR);', 'list.add(XBR);\n        list.add(HQ);\n        list.add(SABR);')
    j = troca(j, 'if (XBR.equals(name)) return "xBR";', 'if (XBR.equals(name)) return "xBR";\n        if (HQ.equals(name)) return "HQ";\n        if (SABR.equals(name)) return "SABR";')
    j = troca(j, 'levelText.setText("Nível do xBR: "', 'levelText.setText("Nível do " + title(now) + ": "')
    j = troca(j, 'int xbr = XBR.equals(now)', 'int xbr = escala(now)')
    j = troca(j, 'apply(act, XBR);', 'apply(act, current());')

A = X.parent
(A / "hq-unico.shader").write_text(monta("HQ no estilo hq2x, sem tabela (nao e o hqx original)", HQ), encoding="utf-8")
(A / "sabr-unico.shader").write_text(monta("Baseado no SABR de Joshua Street (GPL-2.0 ou posterior)", SABR), encoding="utf-8")
J.write_text(j, encoding="utf-8")
print("OK: HQ e SABR adicionados")
