#!/usr/bin/env python3
"""Cria o shader xBR(leve) sem alterar o xbr-unico. Rode na raiz do MY-BOY."""
import sys, xml.dom.minidom
from pathlib import Path

SHADER = r'''<?xml version="1.0" encoding="UTF-8"?>
<!--
   xBR(leve): baseado no xBR-lv2 de Hyllian (C) 2011-2015 - licenca MIT
   Permission is hereby granted, free of charge, to any person obtaining a copy
   of this software, to deal in the Software without restriction, subject to
   including the above copyright notice and this permission notice in all copies.
   THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.

   Otimizacao: calcula so o canto mais proximo (3 leituras em area lisa,
   12 em bordas; o xbr-unico faz 22).
-->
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
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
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

const vec3 W = vec3(14.352, 28.176, 5.472);
const float EQ = 15.0;

float luma(vec3 c) { return dot(c, W); }
float df(float a, float b) { return abs(a - b); }
bool eq(float a, float b) { return abs(a - b) <= EQ; }

vec3 mbPost(vec3 c) {
	c += BRIGHTNESS;
	c = (c - 0.5) * CONTRAST + 0.5;
	float g = dot(c, vec3(0.2126, 0.7152, 0.0722));
	c = clamp(mix(vec3(g), c, SATURATION), 0.0, 1.0);
	if (LCD_OPACITY > 0.0) c *= 1.0 - 0.6 * LCD_OPACITY * max(step(0.66, fract(vTexCoord.x * rubyTextureSize.x)), step(0.66, fract(vTexCoord.y * rubyTextureSize.y)));
	if (GAMMA != 1.00) c = pow(c, vec3(1.0 / max(GAMMA, 0.01)));
	if (SCANLINES > 0.0) {
		float s = 0.5 + 0.5 * cos(vTexCoord.y * rubyTextureSize.y * 6.2831853);
		c *= mix(1.0, 0.55 + 0.45 * s, SCANLINES);
	}
	return clamp(c, 0.0, 1.0);
}

#define T(off) texture2D(rubyTexture, tc + (off)).rgb

void main() {
	vec2 pos = vTexCoord * rubyTextureSize;
	vec2 fp = fract(pos);
	vec2 tc = (floor(pos) + 0.5) / rubyTextureSize;
	vec2 s = vec2(fp.x < 0.5 ? -1.0 : 1.0, fp.y < 0.5 ? -1.0 : 1.0);
	vec2 dx = vec2(s.x / rubyTextureSize.x, 0.0);
	vec2 dy = vec2(0.0, s.y / rubyTextureSize.y);
	vec2 q = abs(fp - 0.5) + 0.5;

	vec3 E = texture2D(rubyTexture, tc).rgb;
	vec3 F = T(dx);
	vec3 H = T(dy);
	float e = luma(E), f = luma(F), h = luma(H);
	vec3 res = E;

	// q.x + q.y < 1.15: fora do alcance de qualquer corte
	if (e != f && e != h && (q.x + q.y > 1.15 || q.x + 2.0 * q.y > 1.9 || 2.0 * q.x + q.y > 1.9)) {
		float b  = luma(T(-dy));
		float c  = luma(T(dx - dy));
		float d  = luma(T(-dx));
		float g  = luma(T(dy - dx));
		float i  = luma(T(dx + dy));
		float f4 = luma(T(2.0 * dx));
		float i4 = luma(T(2.0 * dx + dy));
		float h5 = luma(T(2.0 * dy));
		float i5 = luma(T(dx + 2.0 * dy));

		float w1 = df(e,c) + df(e,g) + df(i,h5) + df(i,f4) + 4.0 * df(h,f);
		float w2 = df(h,d) + df(h,i5) + df(f,i4) + df(f,b) + 4.0 * df(e,i);

		if (w1 <= w2) {
			float w = clamp((q.x + q.y - 1.55) * 2.5, 0.0, 1.0);
			bool rule = (!eq(f,b) && !eq(f,c)) || (!eq(h,d) && !eq(h,g))
				|| (eq(e,i) && ((!eq(f,f4) && !eq(f,i4)) || (!eq(h,h5) && !eq(h,i5))))
				|| eq(e,g) || eq(e,c);
			if (rule && w1 + 0.1 <= w2) {
				w = clamp((q.x + q.y - 1.3) * 2.5, 0.0, 1.0);
				if (2.0 * df(f,g) <= df(h,c) && e != g && d != g)
					w = max(w, clamp((q.y + 0.5 * q.x - 0.9) * 5.0, 0.0, 1.0));
				if (df(f,g) >= 2.0 * df(h,c) && e != c && b != c)
					w = max(w, clamp((q.y + 2.0 * q.x - 1.8) * 2.5, 0.0, 1.0));
			}
			res = mix(E, df(e,f) <= df(e,h) ? F : H, w);
		}
	}

	if (SHARPNESS > 0.0)
		res += (res - (F + H + T(-dx) + T(-dy)) * 0.25) * SHARPNESS;

	gl_FragColor = vec4(mbPost(clamp(res, 0.0, 1.0)), 1.0);
}
]]></fragment>
</shader>
'''

A = Path("APKTOOL")
arr = A / "res/values/arrays.xml"
if not (A / "assets/xbr-unico.shader").exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")
s = arr.read_text(encoding="utf-8")
if "xbr-leve.shader" not in s:
    for velho, novo in [("<item>xbr-unico.shader</item>", "<item>xbr-leve.shader</item>"),
                        ("<item>xBR (1x a 5x)</item>", "<item>xBR(leve) (1x a 5x)</item>")]:
        if s.count(velho) != 1:
            sys.exit("ERRO: arrays.xml diferente do esperado, nada foi alterado")
        s = s.replace(velho, velho + "\n        " + novo)
xml.dom.minidom.parseString(SHADER.encode("utf-8"))
(A / "assets/xbr-leve.shader").write_text(SHADER, encoding="utf-8")
arr.write_text(s, encoding="utf-8")
print("OK: xBR(leve) criado")
