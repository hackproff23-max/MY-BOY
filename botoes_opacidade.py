#!/usr/bin/env python3
"""Opacidade dos botoes + importar/exportar imagem (no editor de layout). Rode na raiz do MY-BOY."""
import sys
from pathlib import Path

J = Path("java/com/fastemulator/gba/MbPad.java")
if not J.exists():
    sys.exit("ERRO: rode dentro da pasta MY-BOY")
j = J.read_text(encoding="utf-8").replace("\r\n", "\n")
if "importImage" in j:
    sys.exit("Ja aplicado.")

def troca(velho, novo):
    global j
    if j.count(velho) != 1:
        sys.exit(f"ERRO: MbPad.java diferente do esperado ({velho.strip()[:60]}); nada foi alterado")
    j = j.replace(velho, novo)

troca("import android.graphics.Canvas;\n", """import android.graphics.Canvas;
import android.app.Fragment;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Bundle;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.HashMap;
""")

# campos
troca("    // editor\n", """    // opacidade e imagens
    private final RectF less = new RectF(), more = new RectF(), imp = new RectF(), exp = new RectF(), noimg = new RectF();
    private final HashMap<String, Bitmap> images = new HashMap<String, Bitmap>();

    // editor
""")

troca("""        releaseAll();
        if (focus && !editing) takeOver();
""", """        releaseAll();
        if (focus) images.clear();   // relê imagens trocadas no editor
        if (focus && !editing) takeOver();
""")

# toques no editor
troca("""            } else if (reset.contains(px, py)) {""", """            } else if (less.contains(px, py) || more.contains(px, py)) {
                int value = opacity() + (more.contains(px, py) ? 10 : -10);
                saved().edit().putInt("alpha", Math.max(10, Math.min(100, value))).apply();
            } else if (selected != null && imp.contains(px, py)) {
                pick(selected, false);
            } else if (selected != null && exp.contains(px, py)) {
                pick(selected, true);
            } else if (selected != null && noimg.contains(px, py)) {
                imageFile(act, imgName(selected)).delete();
                images.clear();
            } else if (reset.contains(px, py)) {""")

troca("""        text.setColor(0xff9aa4b4);
        text.setTextSize(11 * u);
        c.drawText("Arraste""", """        less.set(cx - 150 * u, cy + 24 * u, cx - 52 * u, cy + 60 * u);
        more.set(cx + 52 * u, cy + 24 * u, cx + 150 * u, cy + 60 * u);
        tool(c, less, "OPACIDADE -", true);
        tool(c, more, "OPACIDADE +", true);
        text.setColor(0xffffffff);
        c.drawText(opacity() + "%", cx, cy + 46 * u, text);
        imp.set(cx - 150 * u, cy + 66 * u, cx - 52 * u, cy + 102 * u);
        exp.set(cx - 48 * u, cy + 66 * u, cx + 48 * u, cy + 102 * u);
        noimg.set(cx + 52 * u, cy + 66 * u, cx + 150 * u, cy + 102 * u);
        tool(c, imp, "IMPORTAR IMG", selected != null);
        tool(c, exp, "EXPORTAR IMG", selected != null);
        tool(c, noimg, "TIRAR IMG", selected != null);
        text.setColor(0xff9aa4b4);
        text.setTextSize(11 * u);
        c.drawText("Arraste""")
troca("cx, cy + 36 * u, text);", "cx, cy + 118 * u, text);")

# opacidade: vale para os botoes, nao para a barra do editor
troca("int alpha = portrait || editing ? 255 : 190;", "int alpha = opacity() * 255 / 100;")
troca("        if (editing) drawEditor(c); else drawLeds(c, fast);\n", """        c.restore();
        if (editing) drawEditor(c); else drawLeds(c, fast);
""")
troca("""            again = true;
        }
        c.restore();
        if (again)""", """            again = true;
        }
        if (again)""")

# desenho com imagem
troca("""        RectF q = btn.r;
        float radius = btn.kind == ROUND""", """        RectF q = btn.r;
        Bitmap custom = image(btn);
        if (custom != null) {
            float s = (1 - 0.1f * btn.p) * Math.min(q.width() / custom.getWidth(), q.height() / custom.getHeight());
            float w = custom.getWidth() * s / 2, h = custom.getHeight() * s / 2;
            tmp.set(q.centerX() - w, q.centerY() - h, q.centerX() + w, q.centerY() + h);
            fill(0xff000000);
            paint.setFilterBitmap(true);
            paint.setAlpha(lit || btn.p > 0 ? 190 : 255);
            c.drawBitmap(custom, null, tmp, paint);
            return;
        }
        float radius = btn.kind == ROUND""")

# alavanca: imagem troca a bolinha
troca("""        float x = sx + kx, y = sy + ky, k = sr * .41f;
        fill(0x8c000000);""", """        float x = sx + kx, y = sy + ky, k = sr * .41f;
        Bitmap knob = image(stick);
        if (knob != null) {
            tmp.set(x - k, y - k, x + k, y + k);
            fill(0xff000000);
            paint.setFilterBitmap(true);
            c.drawBitmap(knob, null, tmp, paint);
            return moving;
        }
        fill(0x8c000000);""")

troca("    private void fit(String label, float size, float width) {", """    private int opacity() {
        return saved().getInt("alpha", portrait ? 100 : 75);
    }

    private String imgName(Btn btn) {
        if (btn == menu) return "menu";
        if (btn == up) return "cima";
        if (btn == down) return "baixo";
        if (btn == left) return "esquerda";
        if (btn == right) return "direita";
        if (btn == stick) return "alavanca";
        return btn.label.toLowerCase(java.util.Locale.ROOT).replace(' ', '_');
    }

    private static File imageFile(Activity act, String name) {
        File dir = new File(act.getFilesDir(), "mbpad");
        dir.mkdirs();
        return new File(dir, name + ".png");
    }

    private Bitmap image(Btn btn) {
        String name = imgName(btn);
        if (!images.containsKey(name)) {
            images.put(name, BitmapFactory.decodeFile(imageFile(act, name).getPath()));
        }
        return images.get(name);
    }

    /** Desenha o botao atual em um PNG grande, para editar fora e importar de volta. */
    private Bitmap render(Btn btn) {
        RectF q = btn.r;
        boolean knob = btn == stick;
        float k = Math.min(q.width(), q.height()) * .205f;
        float w = knob ? k * 2 : q.width(), h = knob ? k * 2 : q.height();
        float scale = 512f / Math.max(w, h);
        Bitmap out = Bitmap.createBitmap(Math.max(1, (int) (w * scale)), Math.max(1, (int) (h * scale)),
                Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);
        c.scale(scale, scale);
        if (knob) {
            fill(0xff000000);
            paint.setShader(new RadialGradient(k * .68f, k * .56f, k * 1.6f, 0xff69748a, 0xff2b303b, Shader.TileMode.CLAMP));
            c.drawCircle(k, k, k, paint);
            fill(0xff20242c);
            c.drawCircle(k, k, k * .5f, paint);
        } else {
            c.translate(-q.left, -q.top);
            float press = btn.p;
            btn.p = 0;
            drawButton(c, btn, false, false);
            btn.p = press;
        }
        return out;
    }

    private void pick(Btn btn, boolean export) {
        try {
            String name = imgName(btn);
            Bundle args = new Bundle();
            args.putString("name", name);
            args.putBoolean("export", export);
            if (export) {
                File temp = new File(act.getCacheDir(), "mbpad_export.png");
                OutputStream out = new FileOutputStream(temp);
                try { render(btn).compress(Bitmap.CompressFormat.PNG, 100, out); } finally { out.close(); }
            }
            ImagePicker picker = new ImagePicker();
            picker.setArguments(args);
            act.getFragmentManager().beginTransaction().add(picker, "mbimage").commitAllowingStateLoss();
        } catch (Throwable t) {
            android.util.Log.e("MbPad", "pick", t);
        }
    }

    private static void copy(InputStream in, OutputStream out) throws java.io.IOException {
        try {
            byte[] buf = new byte[8192];
            long total = 0;
            for (int n; (n = in.read(buf)) > 0; ) {
                total += n;
                if (total > 8 << 20) throw new java.io.IOException("arquivo grande demais");
                out.write(buf, 0, n);
            }
        } finally {
            in.close();
            out.close();
        }
    }

    private static String importImage(Activity act, Uri uri, String name) throws Exception {
        File temp = new File(act.getCacheDir(), "mbpad_import");
        copy(act.getContentResolver().openInputStream(uri), new FileOutputStream(temp));
        BitmapFactory.Options size = new BitmapFactory.Options();
        size.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(temp.getPath(), size);
        if (size.outWidth <= 0 || size.outWidth > 2048 || size.outHeight > 2048) {
            return "Use uma imagem de até 2048x2048";
        }
        copy(new java.io.FileInputStream(temp), new FileOutputStream(imageFile(act, name)));
        return "Imagem aplicada";
    }

    /** Fragmento sem tela para escolher ou salvar o PNG. */
    public static final class ImagePicker extends Fragment {
        @Override
        public void onCreate(Bundle state) {
            super.onCreate(state);
            if (state != null) return;
            boolean export = getArguments().getBoolean("export");
            Intent i = new Intent(export ? Intent.ACTION_CREATE_DOCUMENT : Intent.ACTION_OPEN_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType(export ? "image/png" : "image/*");
            if (export) i.putExtra(Intent.EXTRA_TITLE, "botao_" + getArguments().getString("name") + ".png");
            startActivityForResult(i, 2);
        }

        @Override
        public void onActivityResult(int request, int result, Intent data) {
            Activity act = getActivity();
            if (result == Activity.RESULT_OK && data != null && data.getData() != null) {
                String message;
                try {
                    if (getArguments().getBoolean("export")) {
                        copy(new java.io.FileInputStream(new File(act.getCacheDir(), "mbpad_export.png")),
                                act.getContentResolver().openOutputStream(data.getData()));
                        message = "Imagem exportada";
                    } else {
                        message = importImage(act, data.getData(), getArguments().getString("name"));
                    }
                } catch (Throwable t) {
                    android.util.Log.e("MbPad", "image", t);
                    message = "Não deu certo com este arquivo";
                }
                Toast.makeText(act, message, Toast.LENGTH_LONG).show();
            }
            act.getFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss();
        }
    }

    private void fit(String label, float size, float width) {""")

J.write_text(j, encoding="utf-8")
print("OK: opacidade e imagens adicionadas")
