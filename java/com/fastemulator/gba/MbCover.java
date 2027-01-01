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
import android.widget.AbsListView;
import android.widget.Toast;
import java.io.File;
import android.widget.TextView;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.ConcurrentHashMap;
import java.util.Arrays;
import java.util.ArrayList;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Capas da biblioteca: mostrar, arredondar e menu ao segurar. */
public final class MbCover {
    private static final ExecutorService NET = Executors.newFixedThreadPool(6);
    private static final ExecutorService DISK = Executors.newFixedThreadPool(2);
    private static final ConcurrentHashMap<String, Bitmap> MEM = new ConcurrentHashMap<String, Bitmap>();
    private static final AtomicInteger pending = new AtomicInteger();
    private static boolean onlyMissing;
    private static AbsListView current;
    private static final Runnable REDRAW = new Runnable() {
        public void run() {
            refresh(current);
        }
    };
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

    private static void show(Context c, ImageView img, String name, Object rom) {
        img.setTag(name);
        Bitmap b = MEM.get(name);
        if (b != null) img.setImageBitmap(b);
        Activity act = activity(c);
        if (act == null) return;
        AbsListView list = (AbsListView) act.findViewById(
                c.getResources().getIdentifier("rom_list", "id", c.getPackageName()));
        if (list == null) return;
        current = list;
        if (!(list.getAdapter() instanceof ArrayAdapter)) return;
        try {
            Method all = list.getAdapter().getClass().getMethod("all");
            for (Object o : (ArrayList<?>) all.invoke(list.getAdapter())) {
                if (TRIED.add(o.toString())) queue(c, o.toString(), o);
            }
        } catch (Exception e) {
            android.util.Log.w("MbCover", e);
        }
    }

    /** Carrega do aparelho ou baixa, fora da tela principal. */
    private static void queue(Context c, final String name, final Object rom) {
        final Context app = c.getApplicationContext();
        pending.incrementAndGet();
        DISK.execute(new Runnable() {
            public void run() {
                try {
                    if (custom(app, name, ".none").exists()) {
                        done();
                        return;
                    }
                    File mine = custom(app, name, ".png");
                    if (!mine.exists()) {
                        ready(app);
                        String f = (String) cover("res", new Class<?>[] {Context.class, String.class}, app, name);
                        mine = new File(new File(app.getFilesDir(), "capas"), f);
                        if (f.length() == 0 || !mine.isFile()) {
                            download(app, name, rom, false);
                            return;
                        }
                    }
                    keep(name, mine);
                } catch (Exception e) {
                    android.util.Log.w("MbCover", e);
                }
                done();
            }
        });
    }

    private static synchronized void ready(Context c) throws Exception {
        cover("load", new Class<?>[] {Context.class}, c);
    }

    private static void keep(String name, File f) {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(f.getPath(), o);
        o.inSampleSize = 1;
        while (Math.min(o.outWidth, o.outHeight) / (o.inSampleSize * 2) >= 128) o.inSampleSize *= 2;
        o.inJustDecodeBounds = false;
        Bitmap b = BitmapFactory.decodeFile(f.getPath(), o);
        if (b != null) MEM.put(name, b);
    }

    private static void done() {
        pending.decrementAndGet();
        UI.removeCallbacks(REDRAW);
        UI.postDelayed(REDRAW, 120);
    }

    private static void download(final Context app, final String name, final Object rom, final boolean warn) {
        NET.execute(new Runnable() {
            public void run() {
                boolean ok = false;
                try {
                    ready(app);
                    int i = (Integer) cover("idx", new Class<?>[] {Context.class, String.class, Uri.class},
                            app, name, uri(rom));
                    if (i >= 0) {
                        Field h = Class.forName("com.fastemulator.gba.Cover").getDeclaredField("hrefs");
                        h.setAccessible(true);
                        String href = ((String[]) h.get(null))[i];
                        String file = (String) cover("file", new Class<?>[] {String.class}, href);
                        File out = new File(new File(app.getFilesDir(), "capas"), file);
                        ok = out.isFile()
                                || (Boolean) cover("fetch", new Class<?>[] {String.class, String.class}, href, file)
                                || out.isFile();
                        if (ok) {
                            String key = (String) cover("norm", new Class<?>[] {String.class}, name);
                            synchronized (MbCover.class) {
                                cover("remember", new Class<?>[] {String.class, String.class}, key, file);
                            }
                            keep(name, out);
                        }
                    }
                } catch (Exception e) {
                    android.util.Log.w("MbCover", e);
                }
                if (!ok && warn) UI.post(new Runnable() {
                    public void run() {
                        toast(app, "Capa não encontrada. Use Importar capa.");
                    }
                });
                done();
            }
        });
    }

    private static void refresh(AbsListView list) {
        if (list != null && list.getAdapter() instanceof ArrayAdapter) {
            ((ArrayAdapter<?>) list.getAdapter()).notifyDataSetChanged();
        }
    }

    /** Item "Jogos sem capa" dos 3 pontos. */
    public static void toggleMissing(Activity a) {
        onlyMissing = !onlyMissing;
        if (onlyMissing && pending.get() > 0) toast(a, "Ainda carregando capas, a lista se ajusta sozinha");
        title(a, onlyMissing ? "Jogos sem capa (segure para adicionar)" : "Meus Jogos");
        refresh(current);
    }

    public static void showAll(Activity a) {
        if (onlyMissing) title(a, "Meus Jogos");
        onlyMissing = false;
    }

    private static void title(Activity a, String s) {
        TextView t = (TextView) a.findViewById(id(a, "mb_title"));
        if (t != null) t.setText(s);
    }

    /** Chamado por CatAdapter.rebuild(); true quando o filtro foi aplicado. */
    public static boolean filter(Object adapter) {
        if (!onlyMissing) return false;
        try {
            ArrayList<?> all = (ArrayList<?>) adapter.getClass().getMethod("all").invoke(adapter);
            int[] map = new int[all.size()];
            int n = 0;
            for (int i = 0; i < all.size(); i++) {
                if (!MEM.containsKey(all.get(i).toString())) map[n++] = i;
            }
            adapter.getClass().getField("map").set(adapter, Arrays.copyOf(map, n));
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    /** Botão +: mostra as opções no centro da tela. */
    public static void addMenu(final Activity a, final View anchor) {
        android.widget.PopupMenu source = new android.widget.PopupMenu(a, anchor);
        final android.view.Menu menu = source.getMenu();
        source.getMenuInflater().inflate(
                a.getResources().getIdentifier("romlist_import", "menu", a.getPackageName()), menu);
        String[] titles = new String[menu.size()];
        for (int i = 0; i < titles.length; i++) titles[i] = String.valueOf(menu.getItem(i).getTitle());
        new AlertDialog.Builder(a, AlertDialog.THEME_DEVICE_DEFAULT_DARK)
                .setItems(titles, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        choose(a, anchor, menu.getItem(w));
                    }
                }).show();
    }

    /** Entrega a opção ao mesmo código que o menu antigo usava. */
    private static void choose(Activity a, View anchor, android.view.MenuItem item) {
        try {
            Class<?> popupClass = Class.forName("z40");
            Object popup = popupClass.getConstructor(Context.class, View.class, int.class, int.class, int.class)
                    .newInstance(a, anchor, 0, 0x7f040432, 0);
            Class<?> actionClass = Class.forName("f90");
            Object action = actionClass.getConstructor(a.getClass(), int.class).newInstance(a, 3);
            popupClass.getField("c").set(popup, action);
            Object handler = Class.forName("x1").getConstructor(Object.class, int.class).newInstance(popup, 22);
            for (Method m : handler.getClass().getDeclaredMethods()) {
                Class<?>[] p = m.getParameterTypes();
                if (m.getName().equals("onMenuItemSelected")) {
                    Object[] args = new Object[p.length];
                    args[p.length - 1] = item;
                    m.setAccessible(true);
                    m.invoke(handler, args);
                    return;
                }
            }
        } catch (Exception e) {
            android.util.Log.w("MbCover", e);
            toast(a, "Não foi possível abrir essa opção");
        }
    }

    private static void toast(Context c, String s) {
        Toast.makeText(c, s, Toast.LENGTH_SHORT).show();
    }

    private static void play(View row, Object rom) {
        if (row.getParent() instanceof AbsListView) {
            AbsListView l = (AbsListView) row.getParent();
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
        if (a == null || !(row.getParent() instanceof AbsListView)) return;
        final AbsListView list = (AbsListView) row.getParent();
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
                            Picker.name = name;
                            a.getFragmentManager().beginTransaction().add(p, "mbpick").commit();
                        } else if (which == 2) {
                            custom(a, name, ".none").delete();
                            custom(a, name, ".png").delete();
                            MEM.remove(name);
                            toast(a, "Baixando capa...");
                            pending.incrementAndGet();
                            download(a.getApplicationContext(), name, rom, true);
                        } else if (which == 3) {
                            custom(a, name, ".png").delete();
                            MEM.remove(name);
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

    private static void confirm(final Activity a, final AbsListView list, final String name,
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
        static AbsListView list;
        static String name;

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
                    keep(name, target);
                    refresh(list);
                } catch (Exception e) {
                    toast(a, "Não foi possível abrir essa imagem");
                }
            }
            getFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss();
        }
    }
}
