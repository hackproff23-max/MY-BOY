#!/usr/bin/env python3
"""xBR(leve) embutido no app, com nivel de 1x a 5x. Rode na raiz do MY-BOY."""
import sys
from pathlib import Path

java = Path("java/com/fastemulator/gba/MbShader.java")
sh = Path("APKTOOL/assets/xbr-leve.shader")
if not java.exists() or not sh.exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")

def trocar(texto, pares, nome):
    for velho, novo in pares:
        if texto.count(velho) != 1:
            sys.exit(f"ERRO em {nome}: nao achei '{velho}', nada foi alterado")
        texto = texto.replace(velho, novo)
    return texto

j = java.read_text(encoding="utf-8")
s = sh.read_text(encoding="utf-8")
if "xbr-leve.shader" not in j:
    j = trocar(j, [
        ('XBR = "xbr-unico.shader",', 'XBR = "xbr-unico.shader", LEVE = "xbr-leve.shader",'),
        ('list.add(XBR);', 'list.add(XBR);\n        list.add(LEVE);'),
        ('return XBR.equals(name) ||', 'return XBR.equals(name) || LEVE.equals(name) ||'),
        ('if (XBR.equals(name)) return "xBR";',
         'if (XBR.equals(name)) return "xBR";\n        if (LEVE.equals(name)) return "xBR(leve)";'),
    ], "MbShader.java")
if "XBR_SCALE" not in s:
    s = trocar(s, [
        ("const float EQ = 15.0;", "const float EQ = 15.0;\nconst float XBR_SCALE = 3.0;"),
        ("if (e != f && e != h && (q.x + q.y > 1.15 || q.x + 2.0 * q.y > 1.9 || 2.0 * q.x + q.y > 1.9)) {",
         "float r = 1.0 / XBR_SCALE;\n\tif (XBR_SCALE > 1.6 && e != f && e != h && (q.x + q.y > 1.5 - r || q.x + 2.0 * q.y > 2.0 - r || 2.0 * q.x + q.y > 2.0 - r)) {"),
        ("(q.x + q.y - 1.55) * 2.5", "(q.x + q.y - 1.75 + r) * 0.5 * XBR_SCALE"),
        ("(q.x + q.y - 1.3) * 2.5", "(q.x + q.y - 1.5 + r) * 0.5 * XBR_SCALE"),
        ("(q.y + 0.5 * q.x - 0.9) * 5.0", "(q.y + 0.5 * q.x - 1.0 + 0.5 * r) * XBR_SCALE"),
        ("(q.y + 2.0 * q.x - 1.8) * 2.5", "(q.y + 2.0 * q.x - 2.0 + r) * 0.5 * XBR_SCALE"),
    ], "xbr-leve.shader")
java.write_text(j, encoding="utf-8")
sh.write_text(s, encoding="utf-8")
print("OK: xBR(leve) com nivel 1x a 5x")
