package com.fastemulator.gba;

import android.app.Activity;
import android.app.Dialog;
import android.app.Fragment;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.AssetManager;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.provider.OpenableColumns;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import javax.xml.parsers.DocumentBuilderFactory;
import org.w3c.dom.Element;

/** Shaders: um xBR com nivel de 1x a 5x e shaders importados pelo usuario. */
public final class MbShader {
    private static final String NONE = "none", XBR = "xbr-unico.shader", EXT = "ext:", LEVEL = "sh_xbr_level";
    private static final String[] KEYS = {"sh_brightness", "sh_contrast", "sh_saturation", "sh_gamma", "sh_sharpness", "sh_lcd", "sh_scanlines"};
    private static final String[] LABELS = {"Brilho", "Contraste", "Saturação", "Gamma", "Nitidez", "Grade LCD", "Scanlines"};
    private static final int[] DEF = {50, 50, 100, 50, 0, 0, 0};
    private static final int[] MAX = {100, 100, 200, 150, 100, 100, 100};

    private static SharedPreferences prefs;
    private static File dir;

    public static void attach(Activity act) {
        try {
            prefs = (SharedPreferences) act.getClass().getField("i").get(act);
            dir = new File(act.getFilesDir(), "shaders");
            dir.mkdirs();
            // shader que saiu do app (ou foi apagado) volta para "nenhum"
            if (!names().contains(current())) prefs.edit().putString("shader", NONE).apply();
        } catch (Throwable t) {
            android.util.Log.e("MbShader", "attach", t);
        }
    }

    /** Substitui o AssetManager.open no carregamento do shader. */
    public static InputStream open(AssetManager assets, String name) throws IOException {
        if (name.startsWith(EXT)) return new FileInputStream(new File(dir, name.substring(EXT.length())));
        if (!XBR.equals(name)) return assets.open(name);
        int level = prefs == null ? 3 : prefs.getInt(LEVEL, 3);
        String xml = new String(read(assets.open(name)), "UTF-8");
        xml = xml.replace("\"500%\"", "\"" + level * 100 + "%\"");
        xml = xml.replace("XBR_SCALE = 3.0;", "XBR_SCALE = " + level + ".0;");
        return new ByteArrayInputStream(xml.getBytes("UTF-8"));
    }

    private static byte[] read(InputStream in) throws IOException {
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            for (int n; (n = in.read(buf)) > 0; ) {
                out.write(buf, 0, n);
                if (out.size() > 1 << 20) throw new IOException("arquivo grande demais");
            }
            return out.toByteArray();
        } finally {
            in.close();
        }
    }

    private static String current() {
        return prefs.getString("shader", NONE);
    }

    private static ArrayList<String> names() {
        ArrayList<String> list = new ArrayList<String>();
        list.add(NONE);
        list.add(XBR);
        String[] files = dir.list();
        if (files != null) {
            Arrays.sort(files);
            for (String f : files) list.add(EXT + f);
        }
        return list;
    }

    private static String title(String name) {
        if (NONE.equals(name)) return "Sem shader";
        if (XBR.equals(name)) return "xBR";
        return name.substring(EXT.length()).replace(".shader", "");
    }

    /** Troca o shader na thread do OpenGL, sem fechar o jogo. */
    private static void apply(Activity act, String name) {
        prefs.edit().putString("shader", name).apply();
        try {
            Object video = act.getClass().getField("d").get(act);
            Object task = Class.forName("com.fastemulator.gba.ShaderSwitch")
                    .getConstructor(act.getClass(), String.class).newInstance(act, name);
            video.getClass().getMethod("d", Runnable.class).invoke(video, task);
        } catch (Throwable t) {
            android.util.Log.e("MbShader", "apply", t);
        }
    }

    private static void updateParams() {
        try {
            Class.forName("com.fastemulator.gba.ShaderParams")
                    .getMethod("update", SharedPreferences.class).invoke(null, prefs);
        } catch (Throwable t) {
            android.util.Log.e("MbShader", "params", t);
        }
    }

    // ---------------------------------------------------------------- menu

    public static void show(final Activity act) {
        if (prefs == null) attach(act);
        final Dialog dialog = new Dialog(act);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        int pad = (int) (14 * act.getResources().getDisplayMetrics().density);

        LinearLayout box = new LinearLayout(act);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(pad, pad, pad, pad);
        box.setBackgroundColor(0xcc1d2129);

        final TextView name = label(act, "");
        name.setGravity(Gravity.CENTER);
        name.setTextSize(18);
        final TextView levelText = label(act, "");
        final SeekBar level = new SeekBar(act);
        level.setMax(4);
        level.setProgress(prefs.getInt(LEVEL, 3) - 1);
        final Button remove = new Button(act);
        remove.setText("Excluir este shader");

        final Runnable refresh = new Runnable() { public void run() {
            String now = current();
            name.setText(title(now));
            levelText.setText("Nível do xBR: " + (level.getProgress() + 1) + "x");
            int xbr = XBR.equals(now) ? View.VISIBLE : View.GONE;
            levelText.setVisibility(xbr);
            level.setVisibility(xbr);
            remove.setVisibility(now.startsWith(EXT) ? View.VISIBLE : View.GONE);
        }};

        LinearLayout row = new LinearLayout(act);
        for (final int step : new int[]{-1, 1}) {
            Button b = new Button(act);
            b.setText(step < 0 ? "<" : ">");
            b.setOnClickListener(new View.OnClickListener() { public void onClick(View v) {
                ArrayList<String> list = names();
                int i = (Math.max(0, list.indexOf(current())) + step + list.size()) % list.size();
                apply(act, list.get(i));
                refresh.run();
            }});
            row.addView(b, new LinearLayout.LayoutParams(pad * 4, -2));
            if (step < 0) row.addView(name, new LinearLayout.LayoutParams(0, -2, 1));
        }
        box.addView(row);
        box.addView(levelText);
        box.addView(level);
        level.setOnSeekBarChangeListener(new Slider() {
            @Override public void onProgressChanged(SeekBar s, int p, boolean user) { refresh.run(); }
            @Override public void onStopTrackingTouch(SeekBar s) {
                prefs.edit().putInt(LEVEL, s.getProgress() + 1).apply();
                apply(act, XBR);   // o nivel muda o tamanho de saida: recarrega
            }
        });

        final SeekBar[] bars = new SeekBar[KEYS.length];
        for (int i = 0; i < KEYS.length; i++) {
            final String key = KEYS[i];
            box.addView(label(act, LABELS[i]));
            bars[i] = new SeekBar(act);
            bars[i].setMax(MAX[i]);
            bars[i].setProgress(prefs.getInt(key, DEF[i]));
            bars[i].setOnSeekBarChangeListener(new Slider() {
                @Override public void onProgressChanged(SeekBar s, int p, boolean user) {
                    prefs.edit().putInt(key, p).apply();
                    updateParams();
                }
            });
            box.addView(bars[i]);
        }

        box.addView(button(act, "Importar shader", new View.OnClickListener() { public void onClick(View v) {
            dialog.dismiss();
            Picker picker = new Picker();
            act.getFragmentManager().beginTransaction().add(picker, "mbshader").commitAllowingStateLoss();
        }}));
        remove.setOnClickListener(new View.OnClickListener() { public void onClick(View v) {
            String now = current();
            apply(act, NONE);
            new File(dir, now.substring(EXT.length())).delete();
            refresh.run();
        }});
        box.addView(remove);
        box.addView(button(act, "Restaurar padrão", new View.OnClickListener() { public void onClick(View v) {
            for (int i = 0; i < bars.length; i++) bars[i].setProgress(DEF[i]);
        }}));
        box.addView(button(act, "Fechar", new View.OnClickListener() { public void onClick(View v) {
            dialog.dismiss();
        }}));

        refresh.run();
        ScrollView scroll = new ScrollView(act);
        scroll.addView(box);
        dialog.setContentView(scroll);
        dialog.show();
        Window window = dialog.getWindow();
        window.clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);   // ver o jogo enquanto ajusta
        window.setGravity(Gravity.BOTTOM);
        window.setLayout(-1, act.getResources().getDisplayMetrics().heightPixels / 2);
    }

    private static TextView label(Activity act, String text) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextColor(0xffe9edf4);
        return t;
    }

    private static Button button(Activity act, String text, View.OnClickListener click) {
        Button b = new Button(act);
        b.setText(text);
        b.setOnClickListener(click);
        return b;
    }

    private static class Slider implements SeekBar.OnSeekBarChangeListener {
        public void onProgressChanged(SeekBar s, int p, boolean user) {}
        public void onStartTrackingTouch(SeekBar s) {}
        public void onStopTrackingTouch(SeekBar s) {}
    }

    // ---------------------------------------------------------------- importar

    /** Fragmento sem tela so para receber o arquivo escolhido. */
    public static final class Picker extends Fragment {
        @Override
        public void onCreate(Bundle state) {
            super.onCreate(state);
            if (state != null) return;
            Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType("*/*");
            startActivityForResult(i, 1);
        }

        @Override
        public void onActivityResult(int request, int result, Intent data) {
            Activity act = getActivity();
            if (result == Activity.RESULT_OK && data != null && data.getData() != null) {
                String message = importFile(act, data.getData());
                Toast.makeText(act, message, Toast.LENGTH_LONG).show();
            }
            act.getFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss();
        }
    }

    private static String importFile(Activity act, Uri uri) {
        try {
            if (dir == null) attach(act);
            String name = null;
            Cursor c = act.getContentResolver().query(uri, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null);
            if (c != null) {
                if (c.moveToFirst()) name = c.getString(0);
                c.close();
            }
            if (name == null || !name.toLowerCase().endsWith(".shader")) return "Escolha um arquivo .shader";
            name = name.replaceAll("[/\\\\]", "_");
            byte[] bytes = read(act.getContentResolver().openInputStream(uri));
            Element root = DocumentBuilderFactory.newInstance().newDocumentBuilder()
                    .parse(new ByteArrayInputStream(bytes)).getDocumentElement();
            if (!"shader".equals(root.getTagName()) || root.getElementsByTagName("fragment").getLength() == 0) {
                return "Formato de shader não reconhecido";
            }
            FileOutputStream out = new FileOutputStream(new File(dir, name));
            try { out.write(bytes); } finally { out.close(); }
            apply(act, EXT + name);
            return "Shader importado: " + name;
        } catch (Throwable t) {
            android.util.Log.e("MbShader", "import", t);
            return "Não foi possível importar este shader";
        }
    }
}
