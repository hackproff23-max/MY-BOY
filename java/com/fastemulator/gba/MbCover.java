package com.fastemulator.gba;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Fragment;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.DocumentsContract;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.ImageView;
import android.widget.ListView;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Capas da biblioteca: mostrar, arredondar e menu ao segurar. */
public final class MbCover {
    private static final ExecutorService NET = Executors.newSingleThreadExecutor();
    private static final Handler UI = new Handler(Looper.getMainLooper());
    private static final HashSet<String> TRIED = new HashSet<String>();

    public static void attach(final View row, final Object rom) {
        try {
            final Context c = row.getContext();
            final ImageView img = (ImageView) row.findViewById(id(c, "mb_thumb"));
            View shot = row.findViewById(id(c, "mb_shot"));
            if (shot != null) shot.setVisibility(View.GONE);
            if (img == null) return;
            img.setClipToOutline(true);
            img.setPadding(0, 0, 0, 0);
            final String name = rom.toString();
            show(c, img, name, rom);
            img.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    play(row, rom);
                }
            });
            img.setOnLongClickListener(new View.OnLongClickListener() {
                public boolean onLongClick(View v) {
                    menu(row, name, rom);
                    return true;
                }
            });
        } catch (Exception e) {
            android.util.Log.w("MbCover", e);
        }
    }

    private static int id(Context c, String n) {
        return c.getResources().getIdentifier(n, "id", c.getPackageName());
    }

    private static Object cover(String method, Class<?>[] types, Object... args) throws Exception {
        Method m = Class.forName("com.fastemulator.gba.Cover").getDeclaredMethod(method, types);
        m.setAccessible(true);
        return m.invoke(null, args);
    }

    private static Uri uri(Object rom) throws Exception {
        Field f = rom.getClass().getField("b");
        return (Uri) f.get(rom);
    }

    private static File custom(Context c, String name, String ext) {
        File d = new File(c.getFilesDir(), "capas");
        d.mkdirs();
        return new File(d, "user_" + Integer.toHexString(name.hashCode()) + ext);
    }

    private static void show(final Context c, ImageView img, final String name, final Object rom) throws Exception {
        if (custom(c, name, ".none").exists()) return;
        File mine = custom(c, name, ".png");
        if (mine.exists()) {
            img.setImageBitmap(BitmapFactory.decodeFile(mine.getPath()));
            return;
        }
        cover("bind", new Class<?>[] {Context.class, ImageView.class, String.class}, c, img, name);
        String file = (String) cover("res", new Class<?>[] {Context.class, String.class}, c, name);
        boolean have = file.length() > 0 && new File(new File(c.getFilesDir(), "capas"), file).exists();
        if (!have && TRIED.add(name)) {
            final ListView list = (ListView) img.getRootView().findViewById(
                    c.getResources().getIdentifier("rom_list", "id", c.getPackageName()));
            download(c, name, rom, list, false);
        }
    }

    private static void download(final Context c, final String name, final Object rom,
            final ListView list, final boolean warn) {
        final Context app = c.getApplicationContext();
        NET.execute(new Runnable() {
            public void run() {
                boolean ok = false;
                try {
                    cover("load", new Class<?>[] {Context.class}, app);
                    int i = (Integer) cover("idx", new Class<?>[] {Context.class, String.class, Uri.class},
                            app, name, uri(rom));
                    if (i >= 0) {
                        Field h = Class.forName("com.fastemulator.gba.Cover").getDeclaredField("hrefs");
                        h.setAccessible(true);
                        String href = ((String[]) h.get(null))[i];
                        String file = (String) cover("file", new Class<?>[] {String.class}, href);
                        ok = (Boolean) cover("fetch", new Class<?>[] {String.class, String.class}, href, file);
                        if (ok) {
                            String key = (String) cover("norm", new Class<?>[] {String.class}, name);
                            cover("remember", new Class<?>[] {String.class, String.class}, key, file);
                        }
                    }
                } catch (Exception e) {
                    android.util.Log.w("MbCover", e);
                }
                final boolean done = ok;
                UI.post(new Runnable() {
                    public void run() {
                        if (done) refresh(list);
                        else if (warn) toast(app, "Capa não encontrada. Use Importar capa.");
                    }
                });
            }
        });
    }

    private static void refresh(ListView list) {
        if (list != null && list.getAdapter() instanceof ArrayAdapter) {
            ((ArrayAdapter<?>) list.getAdapter()).notifyDataSetChanged();
        }
    }

    private static void toast(Context c, String s) {
        Toast.makeText(c, s, Toast.LENGTH_SHORT).show();
    }

    private static void play(View row, Object rom) {
        if (row.getParent() instanceof ListView) {
            ListView l = (ListView) row.getParent();
            int pos = l.getPositionForView(row);
            l.performItemClick(row, pos, l.getItemIdAtPosition(pos));
        }
    }

    private static Activity activity(Context c) {
        while (c instanceof ContextWrapper) {
            if (c instanceof Activity) return (Activity) c;
            c = ((ContextWrapper) c).getBaseContext();
        }
        return null;
    }

    private static void menu(final View row, final String name, final Object rom) {
        final Activity a = activity(row.getContext());
        if (a == null || !(row.getParent() instanceof ListView)) return;
        final ListView list = (ListView) row.getParent();
        String[] items = {"Jogar", "Importar capa", "Baixar capa da internet", "Apagar capa",
                "Apagar saves", "Apagar jogo"};
        new AlertDialog.Builder(a, AlertDialog.THEME_DEVICE_DEFAULT_DARK)
                .setTitle(name)
                .setItems(items, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        if (which == 0) {
                            play(row, rom);
                        } else if (which == 1) {
                            Picker p = new Picker();
                            Picker.target = custom(a, name, ".png");
                            Picker.none = custom(a, name, ".none");
                            Picker.list = list;
                            a.getFragmentManager().beginTransaction().add(p, "mbpick").commit();
                        } else if (which == 2) {
                            custom(a, name, ".none").delete();
                            custom(a, name, ".png").delete();
                            toast(a, "Baixando capa...");
                            download(a, name, rom, list, true);
                        } else if (which == 3) {
                            custom(a, name, ".png").delete();
                            try {
                                custom(a, name, ".none").createNewFile();
                            } catch (Exception e) {
                                toast(a, "Não foi possível apagar a capa");
                            }
                            refresh(list);
                        } else {
                            confirm(a, list, name, rom, which == 5);
                        }
                    }
                }).show();
    }

    private static void confirm(final Activity a, final ListView list, final String name,
            final Object rom, final boolean game) {
        String msg = game ? "Apagar o arquivo do jogo do aparelho? Os saves são mantidos."
                : "Apagar todos os saves e save states deste jogo?";
        new AlertDialog.Builder(a, AlertDialog.THEME_DEVICE_DEFAULT_DARK)
                .setTitle(name)
                .setMessage(msg + " Não dá para desfazer.")
                .setNegativeButton("Cancelar", null)
                .setPositiveButton("Apagar", new DialogInterface.OnClickListener() {
                    @SuppressWarnings("unchecked")
                    public void onClick(DialogInterface d, int w) {
                        try {
                            if (game) {
                                Uri u = uri(rom);
                                boolean ok = "file".equals(u.getScheme()) ? new File(u.getPath()).delete()
                                        : DocumentsContract.deleteDocument(a.getContentResolver(), u);
                                if (!ok) throw new Exception("delete");
                                ((ArrayAdapter<Object>) list.getAdapter()).remove(rom);
                                toast(a, "Jogo apagado");
                            } else {
                                toast(a, deleteSaves(name) + " arquivo(s) de save apagado(s)");
                                refresh(list);
                            }
                        } catch (Exception e) {
                            toast(a, "Não foi possível apagar");
                        }
                    }
                }).show();
    }

    private static int deleteSaves(String name) throws Exception {
        int dot = name.lastIndexOf('.');
        String base = dot < 0 ? name : name.substring(0, dot);
        Method u = Class.forName("ch").getDeclaredMethod("u", String.class);
        u.setAccessible(true);
        File[] files = ((File) u.invoke(null, "save")).listFiles();
        int n = 0;
        if (files != null) {
            for (File f : files) {
                String s = f.getName();
                if (s.startsWith(base + ".")
                        && s.substring(base.length() + 1).matches("sav\\d*|st\\d+(\\.png)?")
                        && f.delete()) n++;
            }
        }
        return n;
    }

    /** Fragmento sem tela que recebe a imagem escolhida na galeria. */
    public static class Picker extends Fragment {
        static File target, none;
        static ListView list;

        @Override
        public void onCreate(Bundle b) {
            super.onCreate(b);
            if (b == null) {
                Intent i = new Intent(Intent.ACTION_GET_CONTENT).setType("image/*");
                i.addCategory(Intent.CATEGORY_OPENABLE);
                startActivityForResult(i, 71);
            }
        }

        @Override
        public void onActivityResult(int req, int res, Intent data) {
            Activity a = getActivity();
            if (res == Activity.RESULT_OK && data != null && data.getData() != null && target != null) {
                try {
                    BitmapFactory.Options o = new BitmapFactory.Options();
                    o.inJustDecodeBounds = true;
                    InputStream in = a.getContentResolver().openInputStream(data.getData());
                    BitmapFactory.decodeStream(in, null, o);
                    in.close();
                    o.inSampleSize = 1;
                    while (Math.max(o.outWidth, o.outHeight) / o.inSampleSize > 512) o.inSampleSize *= 2;
                    o.inJustDecodeBounds = false;
                    in = a.getContentResolver().openInputStream(data.getData());
                    Bitmap bm = BitmapFactory.decodeStream(in, null, o);
                    in.close();
                    FileOutputStream out = new FileOutputStream(target);
                    bm.compress(Bitmap.CompressFormat.PNG, 100, out);
                    out.close();
                    none.delete();
                    refresh(list);
                } catch (Exception e) {
                    toast(a, "Não foi possível abrir essa imagem");
                }
            }
            getFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss();
        }
    }
}
