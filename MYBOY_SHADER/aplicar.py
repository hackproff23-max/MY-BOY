#!/usr/bin/env python3
# Aplica o patch do shader em tempo real no hs.smali e confere os .shader
import re, glob, sys

HS = "APKTOOL/smali/hs.smali"
s = open(HS, encoding="utf-8", newline="").read()
nl = "\r\n" if "\r\n" in s else "\n"
s = s.replace("\r\n", "\n")

if "ShaderParams;->apply" in s:
    print("hs.smali: ja patchado")
else:
    old = "    :cond_0\n    iget v1, v0, Lgs;->c:I\n"
    if s.count(old) != 1:
        print("ERRO: ancora do hs.smali c() nao achada (%d)" % s.count(old))
        sys.exit(1)
    new = ("    :cond_0\n"
           "    iget v1, v0, Lgs;->a:I\n\n"
           "    invoke-static {v1}, Lcom/fastemulator/gba/ShaderParams;->apply(I)V\n\n"
           "    iget v1, v0, Lgs;->c:I\n")
    open("MYBOY_SHADER/hs.smali.bak", "w", encoding="utf-8", newline="").write(s.replace("\n", nl))
    s = s.replace(old, new)
    open(HS, "w", encoding="utf-8", newline="").write(s.replace("\n", nl))
    print("hs.smali: patch aplicado (backup em MYBOY_SHADER/hs.smali.bak)")

# --- confere os shaders: macros viram uniforms, entao 'const' / '#if' com elas nao compilam
names = r"\b(BRIGHTNESS|CONTRAST|SATURATION|GAMMA|SHARPNESS|LCD_OPACITY|SCANLINES)\b"
for f in sorted(glob.glob("APKTOOL/assets/*.shader")):
    raw = open(f, encoding="utf-8", newline="").read()
    lines = raw.split("\n")
    changed = False
    for i, l in enumerate(lines):
        t = l.strip()
        if not re.search(names, l):
            continue
        if t.startswith(("#define", "#ifndef", "//", "#endif")):
            continue
        if t.startswith("const "):
            lines[i] = l.replace("const ", "", 1)
            changed = True
            print("%s:%d  removi 'const' (usa parametro)" % (f, i + 1))
        elif t.startswith("#if") and not t.startswith(("#ifdef", "#ifndef")):
            print("ATENCAO %s:%d  #if usando parametro: %s" % (f, i + 1, t))
        elif l[:1] not in (" ", "\t", "") and "=" in l:
            print("ATENCAO %s:%d  global usando parametro: %s" % (f, i + 1, t))
    if changed:
        open(f, "w", encoding="utf-8", newline="").write("\n".join(lines))
print("ok")
