package com.fastemulator.gba;

import android.app.Activity;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.SystemClock;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.SurfaceView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/** Controle touch com animacao (desenho do prototipo HTML). */
public final class MbPad extends View {
    // bits que o emulador entende (KeyMappingsFragment.M)
    private static final int A = 0x1, B = 0x2, SELECT = 0x4, START = 0x8, RIGHT = 0x10, LEFT = 0x20,
            UP = 0x40, DOWN = 0x80, R = 0x100, L = 0x200, TURBO_A = 0x1000, TURBO_B = 0x2000,
            LOAD = 0x10000, SAVE = 0x20000, SHOT = 0x80000;
    private static final int RECT = 0, ROUND = 1, TURBO = 2, ACTION = 3, STICK = 4, MENU = 5;
    private static final int ACT_FF = -1;

    private static final class Btn {
        final String label; final int bits, kind, top, bottom;
        final RectF r = new RectF();
        float p;            // 0 = solto, 1 = afundado
        long flash;
        boolean visible = true;
        Btn(String label, int bits, int kind, int top, int bottom) {
            this.label = label; this.bits = bits; this.kind = kind; this.top = top; this.bottom = bottom;
        }
    }

    private static Btn rect(String s, int bits) { return new Btn(s, bits, RECT, 0xff5d6a86, 0xff3d4658); }
    private static Btn pad(String s, int bits) { return new Btn(s, bits, RECT, 0xff3a404c, 0xff262b34); }
    private static Btn oval(String s, int bits) { return new Btn(s, bits, RECT, 0xff4a5160, 0xff303641); }
    private static Btn action(String s, int bits) { return new Btn(s, bits, ACTION, 0xff343a46, 0xff2c313b); }

    private final Btn la = rect("LA", L | A), lb = rect("LB", L | B), l = rect("L", L),
            lr = new Btn("LR", L | R, RECT, 0xff6b5a8c, 0xff453a5e),
            r = rect("R", R), ra = rect("RA", R | A), rb = rect("RB", R | B),
            up = pad("\u25B2", UP), left = pad("\u25C0", LEFT), right = pad("\u25B6", RIGHT), down = pad("\u25BC", DOWN),
            select = oval("SELECT", SELECT), start = oval("START", START),
            a = new Btn("A", A, ROUND, 0xffff8a70, 0xffe2563f), b = new Btn("B", B, ROUND, 0xff7ee6a8, 0xff3fa96b),
            tb = new Btn("B TURBO", TURBO_B, TURBO, 0xff4a4430, 0xff332e20),
            ta = new Btn("A TURBO", TURBO_A, TURBO, 0xff4a4430, 0xff332e20),
            save = action("SAVE", SAVE), ff = action("FAST FORWARD", ACT_FF),
            shot = action("SCREENSHOT", SHOT), load = action("AUTO CARREGAR", LOAD);
    // botoes do print: X = turbo A, Y = turbo B (segurar), AB e menu
    private final Btn x = new Btn("X", TURBO_A, ROUND, 0xff8ab8f5, 0xff3a7bd0),
            y = new Btn("Y", TURBO_B, ROUND, 0xffffe08a, 0xffe0a818),
            ab = new Btn("AB", A | B, ROUND, 0xff8f7dff, 0xff5a62d8),
            menu = new Btn("\u2630", 0, MENU, 0xff3a404c, 0xff262b34),
            stick = new Btn("STICK", 0, STICK, 0, 0);
    private final Btn[] all = {la, lb, l, lr, r, ra, rb, up, left, right, down, select, start, a, b, x, y, ab,
            menu, stick, tb, ta, save, ff, shot, load};

    // editor
    private boolean editing, resizing;
    private Btn selected;
    private float dragX, dragY;
    private final RectF done = new RectF(), hide = new RectF(), reset = new RectF(), handle = new RectF();

    private final Activity act;
    private Object input;
    private Method setMask;

    private final Btn[] held = new Btn[32];   // por id do dedo
    private boolean turboA, turboB;
    private int stickId = -1, stickBits;
    private float kx, ky, fromX, fromY;
    private long springStart;
    private float u = 1;                       // unidade do desenho em pixels
    private boolean portrait = true;
    private String toast = "";
    private long toastUntil, lastFrame;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF tmp = new RectF();

    /** Chamado no onCreate do editor de layout: edita os botoes novos. */
    public static void editor(Activity act) {
        act.setRequestedOrientation(ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE);
        MbPad view = new MbPad(act);
        view.editing = true;
        act.addContentView(view, new FrameLayout.LayoutParams(-1, -1));
    }

    private MbPad(Activity act) {
        super(act);
        this.act = act;
        text.setTextAlign(Paint.Align.CENTER);
        text.setTypeface(Typeface.DEFAULT_BOLD);
    }

    /** Chamado no fim do EmulatorActivity.onCreate. */
    public static void attach(final Activity act) {
        MbShader.attach(act);
        try {
            final MbPad view = new MbPad(act);
            Class<?> cu = Class.forName("cu");
            view.input = Class.forName("zu").getConstructor(View.class).newInstance(new View(act));
            view.setMask = cu.getMethod("c", int.class);
            act.getClass().getMethod("g", cu).invoke(act, view.input);
            act.addContentView(view, new FrameLayout.LayoutParams(-1, -1));
            view.takeOver();
        } catch (Throwable t) {
            android.util.Log.e("MbPad", "controle novo nao carregou", t);
        }
    }

    private Object get(String name) throws Exception {
        Field f = act.getClass().getField(name);
        return f.get(act);
    }

    /** Desliga o teclado virtual antigo; respeita a opcao "teclado virtual". */
    private void takeOver() {
        act.setRequestedOrientation(ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE);
        try {
            SharedPreferences prefs = (SharedPreferences) get("i");
            boolean on = prefs.getBoolean("enableVKeypad", true);
            setVisibility(on ? VISIBLE : GONE);
            Object old = get("L");
            if (old != null) {
                old.getClass().getMethod("a").invoke(old);
                ((ArrayList<?>) get("J")).remove(old);
                act.getClass().getField("L").set(act, null);
            }
            if (getWidth() > 0) place(getWidth(), getHeight());   // layout editado
            fitScreen();
        } catch (Throwable t) {
            android.util.Log.e("MbPad", "takeOver", t);
        }
    }

    /** Em pe, o jogo fica acima do controle. */
    private void fitScreen() throws Exception {
        SurfaceView screen = (SurfaceView) get("g");
        ViewGroup.LayoutParams lp = screen.getLayoutParams();
        int h = -1;
        if (getVisibility() == VISIBLE && portrait && getHeight() > 0) {
            h = Math.max(getHeight() / 3, (int) (getHeight() - 412 * u));
        }
        if (lp.height != h) {
            lp.height = h;
            screen.setLayoutParams(lp);
        }
    }

    @Override
    public void onWindowFocusChanged(boolean focus) {
        super.onWindowFocusChanged(focus);
        releaseAll();
        if (focus && !editing) takeOver();
    }

    // ---------------------------------------------------------------- posicoes

    private void at(Btn btn, float x, float y, float w, float h) {
        btn.r.set(x * u, y * u, (x + w) * u, (y + h) * u);
        btn.visible = true;
    }

    /** Retangulo em pixels do print 1600x720. ax/ay: 0 = inicio, 1 = meio, 2 = fim. */
    private void print(Btn btn, int ax, int ay, float px, float py, float pw, float ph) {
        int w = getWidth(), h = getHeight();
        float k = Math.min(w / 1600f, h / 720f);
        float left = ax == 0 ? px * k : ax == 1 ? w / 2f + (px - 800) * k : w - (1600 - px) * k;
        float top = ay == 0 ? py * k : ay == 1 ? h / 2f + (py - 360) * k : h - (720 - py) * k;
        btn.r.set(left, top, left + pw * k, top + ph * k);
        btn.visible = true;
    }

    private void place(int w, int h) {
        portrait = h >= w;
        for (Btn btn : all) btn.visible = false;
        if (portrait) {
            // arranjo do print, em pe: jogo em cima e todos os controles embaixo
            u = Math.min(w / 380f, h / 700f);
            float ox = (w / u - 380) / 2, top = h / u - 404;
            at(l, ox + 4, top, 66, 42); at(lr, ox + 74, top, 44, 44); at(menu, ox + 168, top + 2, 44, 40);
            at(ab, ox + 262, top, 44, 44); at(r, ox + 310, top, 66, 42);
            at(la, ox + 4, top + 50, 52, 34); at(lb, ox + 60, top + 50, 52, 34);
            at(ra, ox + 268, top + 50, 52, 34); at(rb, ox + 324, top + 50, 52, 34);
            dpad(ox + 8, top + 90, 48);
            at(y, ox + 232, top + 96, 60, 60); at(x, ox + 306, top + 96, 60, 60);
            at(b, ox + 222, top + 168, 72, 72); at(a, ox + 302, top + 168, 72, 72);
            at(tb, ox + 228, top + 256, 60, 30); at(ta, ox + 308, top + 256, 60, 30);
            at(stick, ox + 24, top + 238, 104, 104);
            at(select, ox + 140, top + 300, 74, 28); at(start, ox + 222, top + 300, 74, 28);
            at(save, ox + 6, top + 352, 88, 46); at(ff, ox + 99, top + 352, 88, 46);
            at(shot, ox + 193, top + 352, 88, 46); at(load, ox + 286, top + 352, 88, 46);
        } else {
            u = Math.min(h / 360f, w / 720f);
            // posicoes do print
            print(l, 0, 0, 0, 15, 195, 96); print(lr, 0, 0, 269, 11, 94, 94); print(menu, 1, 0, 764, 4, 72, 72);
            print(ab, 2, 0, 1210, 11, 94, 94); print(r, 2, 0, 1405, 15, 195, 96);
            print(up, 0, 2, 118, 382, 105, 101); print(left, 0, 2, 0, 498, 103, 104);
            print(right, 0, 2, 233, 498, 104, 104); print(down, 0, 2, 118, 614, 105, 100);
            print(y, 2, 2, 1231, 413, 118, 118); print(x, 2, 2, 1423, 413, 118, 118);
            print(b, 2, 2, 1214, 564, 140, 140); print(a, 2, 2, 1442, 564, 140, 140);
            print(select, 1, 2, 684, 657, 95, 40); print(start, 1, 2, 819, 657, 95, 40);
            // os outros ficam escondidos ate serem mostrados no editor
            Btn[] extra = {la, lb, ra, rb, tb, ta, save, ff, shot, load};
            for (int i = 0; i < extra.length; i++) {
                float col = w / u / 2 - 180 + (i % 5) * 74;
                hidden(extra[i], col, 60 + (i / 5) * 48, 66);
                if (i < 4) extra[i].r.bottom = extra[i].r.top + extra[i].r.width() * .65f;
            }
            hidden(stick, w / u / 2 - 180, 226, 90);
        }
        load(w, h);
    }

    private void hidden(Btn btn, float x, float y, float w) {
        at(btn, x, y, w, btn.kind == ACTION || btn.kind == TURBO || btn.kind == RECT ? w * .65f : w);
        btn.visible = false;
    }

    private String key(Btn btn) {
        return (portrait ? "v2_" : "l_") + (btn == menu ? "MENU" : btn.label);
    }

    private SharedPreferences saved() {
        return act.getSharedPreferences("mbpad", 0);
    }

    /** Cada botao salvo: centro x, centro y, largura, altura (fracao da tela) e visivel. */
    private void load(int w, int h) {
        SharedPreferences prefs = saved();
        for (Btn btn : all) {
            String value = prefs.getString(key(btn), null);
            if (value == null) continue;
            try {
                String[] v = value.split(",");
                float cx = Float.parseFloat(v[0]) * w, cy = Float.parseFloat(v[1]) * h;
                float hw = Float.parseFloat(v[2]) * w / 2, hh = Float.parseFloat(v[3]) * h / 2;
                btn.r.set(cx - hw, cy - hh, cx + hw, cy + hh);
                btn.visible = "1".equals(v[4]);
            } catch (RuntimeException e) {
                android.util.Log.e("MbPad", "layout", e);
            }
        }
    }

    private void save(Btn btn) {
        float w = getWidth(), h = getHeight();
        saved().edit().putString(key(btn), btn.r.centerX() / w + "," + btn.r.centerY() / h + ","
                + btn.r.width() / w + "," + btn.r.height() / h + "," + (btn.visible ? "1" : "0")).apply();
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        releaseAll();
        place(w, h);
        if (editing) return;
        post(new Runnable() { public void run() {
            try { fitScreen(); } catch (Throwable t) { android.util.Log.e("MbPad", "fitScreen", t); }
        }});
    }

    private void dpad(float x, float y, float s) {
        at(up, x + s, y, s, s); at(left, x, y + s, s, s);
        at(right, x + 2 * s, y + s, s, s); at(down, x + s, y + 2 * s, s, s);
    }

    // ---------------------------------------------------------------- editor

    private Btn hit(float px, float py) {
        for (int i = all.length - 1; i >= 0; i--) {
            if ((editing || all[i].visible) && all[i].r.contains(px, py)) return all[i];
        }
        return null;
    }

    private void edit(MotionEvent e) {
        float px = e.getX(0), py = e.getY(0);
        int action = e.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            resizing = false;
            if (done.contains(px, py)) {
                act.finish();
            } else if (reset.contains(px, py)) {
                for (Btn btn : all) saved().edit().remove(key(btn)).apply();
                selected = null;
                place(getWidth(), getHeight());
            } else if (selected != null && hide.contains(px, py)) {
                selected.visible = !selected.visible;
                save(selected);
            } else if (selected != null && handle.contains(px, py)) {
                resizing = true;
            } else {
                selected = hit(px, py);
                if (selected != null) {
                    dragX = px - selected.r.centerX();
                    dragY = py - selected.r.centerY();
                }
            }
        } else if (action == MotionEvent.ACTION_MOVE && selected != null) {
            RectF q = selected.r;
            float cx = q.centerX(), cy = q.centerY(), w = q.width(), h = q.height();
            if (resizing) {
                float scale = Math.max((px - cx) * 2 / w, (py - cy) * 2 / h);
                scale = Math.max(28 * u / Math.max(w, h), Math.min(scale, getHeight() * .6f / h));
                w *= scale;
                h *= scale;
            } else if (dragX != 0 || dragY != 0 || q.contains(px, py)) {
                cx = Math.max(0, Math.min(getWidth(), px - dragX));
                cy = Math.max(0, Math.min(getHeight(), py - dragY));
            }
            q.set(cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2);
        } else if (action == MotionEvent.ACTION_UP && selected != null) {
            save(selected);
        }
        invalidate();
    }

    private void drawEditor(Canvas c) {
        float cx = getWidth() / 2f, cy = getHeight() * (portrait ? .22f : .5f);
        if (selected != null) {
            fill(0xffffffff);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(2 * u);
            c.drawRect(selected.r, paint);
            handle.set(selected.r.right - 18 * u, selected.r.bottom - 18 * u,
                    selected.r.right + 18 * u, selected.r.bottom + 18 * u);
            fill(0xffffffff);
            c.drawRect(handle, paint);
            text.setColor(0xff11141a);
            text.setTextSize(22 * u);
            c.drawText("\u2921", handle.centerX(), handle.centerY() + 8 * u, text);
        }
        done.set(cx - 150 * u, cy - 18 * u, cx - 52 * u, cy + 18 * u);
        hide.set(cx - 48 * u, cy - 18 * u, cx + 48 * u, cy + 18 * u);
        reset.set(cx + 52 * u, cy - 18 * u, cx + 150 * u, cy + 18 * u);
        tool(c, done, "CONCLUIR", true);
        tool(c, hide, selected != null && !selected.visible ? "MOSTRAR" : "OCULTAR", selected != null);
        tool(c, reset, "PADR\u00c3O", true);
        text.setColor(0xff9aa4b4);
        text.setTextSize(11 * u);
        c.drawText("Arraste para mover \u00b7 puxe o canto para redimensionar", cx, cy + 36 * u, text);
    }

    private void tool(Canvas c, RectF q, String label, boolean enabled) {
        fill(enabled ? 0xff5b62d8 : 0xff343a46);
        c.drawRoundRect(q, 10 * u, 10 * u, paint);
        text.setColor(0xffffffff);
        text.setTextSize(12 * u);
        c.drawText(label, q.centerX(), q.centerY() + 4 * u, text);
    }

    // ---------------------------------------------------------------- toque

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (editing) {
            edit(e);
            return true;
        }
        int action = e.getActionMasked(), i = e.getActionIndex(), id = e.getPointerId(i);
        if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
            float x = e.getX(i), y = e.getY(i);
            Btn btn = hit(x, y);
            if (btn == stick) {
                if (stickId < 0) {
                    stickId = id;
                    springStart = 0;
                    moveStick(x, y);
                }
                return true;
            }
            if (btn != null && id < held.length) {
                held[id] = btn;
                pressed(btn);
                return true;
            }
            return action != MotionEvent.ACTION_DOWN;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            int k = e.findPointerIndex(stickId);
            if (stickId >= 0 && k >= 0) moveStick(e.getX(k), e.getY(k));
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP) {
            if (id == stickId) endStick();
            if (id < held.length) held[id] = null;
            send(0);
        } else if (action == MotionEvent.ACTION_CANCEL) {
            releaseAll();
        }
        invalidate();
        return true;
    }

    private void pressed(Btn btn) {
        performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY);
        if (btn.kind == MENU) {
            act.openOptionsMenu();
        } else if (btn.kind == TURBO) {
            boolean on;
            if (btn == ta) on = turboA = !turboA; else on = turboB = !turboB;
            toast("Turbo " + (btn == ta ? "A" : "B") + (on ? " LIGADO" : " desligado"));
            send(0);
        } else if (btn.kind == ACTION) {
            btn.flash = SystemClock.uptimeMillis() + 160;
            if (btn.bits == ACT_FF) {
                toggleFastForward();
            } else {
                send(btn.bits);   // pulso
                send(0);
                toast(btn == save ? "SAVE (estado salvo)" : btn == shot ? "SCREENSHOT" : "Carregando estado");
            }
        } else {
            send(0);
        }
        invalidate();
    }

    private boolean isHeld(Btn btn) {
        for (Btn h : held) if (h == btn) return true;
        return false;
    }

    private void send(int pulse) {
        int mask = stickBits;
        for (Btn h : held) if (h != null && (h.kind == RECT || h.kind == ROUND)) mask |= h.bits;
        if (turboA && (mask & A) != 0) mask = (mask & ~A) | TURBO_A;
        if (turboB && (mask & B) != 0) mask = (mask & ~B) | TURBO_B;
        try {
            setMask.invoke(input, mask | pulse);
        } catch (Throwable t) {
            android.util.Log.e("MbPad", "send", t);
        }
    }

    private void releaseAll() {
        for (int i = 0; i < held.length; i++) held[i] = null;
        endStick();
        if (setMask != null) send(0);
        invalidate();
    }

    private void moveStick(float x, float y) {
        float sx = stick.r.centerX(), sy = stick.r.centerY();
        float max = stick.r.width() * 0.3f, dx = x - sx, dy = y - sy;
        float dist = (float) Math.hypot(dx, dy);
        if (dist > max) { dx = dx / dist * max; dy = dy / dist * max; }
        kx = dx; ky = dy;
        float nx = dx / max, ny = dy / max;
        int bits = 0;
        if (nx < -0.25f) bits |= LEFT;
        if (nx > 0.25f) bits |= RIGHT;
        if (ny < -0.25f) bits |= UP;
        if (ny > 0.25f) bits |= DOWN;
        if (bits != stickBits) { stickBits = bits; send(0); }
        invalidate();
    }

    private void endStick() {
        if (stickId < 0) return;
        stickId = -1;
        stickBits = 0;
        fromX = kx; fromY = ky;
        springStart = SystemClock.uptimeMillis();
    }

    private boolean fastForward() {
        if (editing) return false;
        try { return (Boolean) get("p"); } catch (Throwable t) { return false; }
    }

    private void toggleFastForward() {
        try {
            if (get("O") != null) return;   // jogo em link: sem avanco rapido
            boolean on = !fastForward();
            act.getClass().getMethod("B", boolean.class).invoke(act, on);
            toast("Fast Forward " + (on ? "LIGADO" : "desligado"));
        } catch (Throwable t) {
            android.util.Log.e("MbPad", "ff", t);
        }
    }

    private void toast(String msg) {
        toast = msg;
        toastUntil = SystemClock.uptimeMillis() + 1400;
    }

    // ---------------------------------------------------------------- desenho

    @Override
    protected void onDraw(Canvas c) {
        long now = SystemClock.uptimeMillis();
        float step = lastFrame == 0 ? 1 : Math.min(1f, (now - lastFrame) / 60f);
        lastFrame = now;
        boolean again = false;
        boolean fast = fastForward();
        int alpha = editing ? 255 : transparencia(portrait || false ? 255 : 190);
        if (editing) c.drawColor(0xff0b1a30);
        c.saveLayerAlpha(0, 0, getWidth(), getHeight(), alpha);

        for (Btn btn : all) {
            if (btn == stick || (!btn.visible && !editing)) continue;
            float target = isHeld(btn) || btn.flash > now ? 1 : 0;
            if (btn.p != target) {
                btn.p = target > btn.p ? Math.min(target, btn.p + step) : Math.max(target, btn.p - step);
                again = true;
            }
            if (btn.flash > now) again = true;
            boolean lit = ((btn == l || btn == r) && isHeld(lr)) || (btn == ta && turboA)
                    || (btn == tb && turboB) || (btn == ff && fast);
            if (!btn.visible) c.saveLayerAlpha(0, 0, getWidth(), getHeight(), 70);
            drawButton(c, btn, lit, fast);
            if (!btn.visible) c.restore();
        }
        if (stick.visible || editing) {
            if (!stick.visible) c.saveLayerAlpha(0, 0, getWidth(), getHeight(), 70);
            again |= drawStick(c, now);
            if (!stick.visible) c.restore();
        }
        if (editing) drawEditor(c); else drawLeds(c, fast);

        if (toastUntil > now) {
            text.setTextSize(13 * u);
            float w = text.measureText(toast) / 2 + 18 * u, cx = getWidth() / 2f;
            float cy = portrait ? getHeight() - 434 * u : 80 * u;
            tmp.set(cx - w, cy - 17 * u, cx + w, cy + 17 * u);
            fill(0xff2f3644);
            c.drawRoundRect(tmp, 17 * u, 17 * u, paint);
            text.setColor(0xffffffff);
            c.drawText(toast, cx, cy + 5 * u, text);
            again = true;
        }
        c.restore();
        if (again) postInvalidateOnAnimation(); else lastFrame = 0;
    }

    /** controlsTransparency: 0 = normal, 10 = quase invisivel. */
    private int transparencia(int base) {
        int t = android.preference.PreferenceManager.getDefaultSharedPreferences(act)
                .getInt("controlsTransparency", 0);
        return base * (100 - 9 * Math.max(0, Math.min(10, t))) / 100;
    }

    private void fill(int color) {
        paint.setShader(null);
        paint.setPathEffect(null);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(color);
    }

    private void drawButton(Canvas c, Btn btn, boolean lit, boolean fast) {
        RectF q = btn.r;
        float radius = btn.kind == ROUND ? Math.min(q.width(), q.height()) / 2
                : (btn == select || btn == start) ? q.height() / 2 : (btn.kind == ACTION ? 14 : 11) * u;
        // sombra: encolhe quando o botao afunda
        fill(0x73000000);
        tmp.set(q);
        tmp.offset(0, (4 - 3 * btn.p) * u);
        c.drawRoundRect(tmp, radius, radius, paint);

        c.save();
        c.translate(0, 3 * u * btn.p);
        float s = 1 - 0.07f * btn.p;
        c.scale(s, s, q.centerX(), q.centerY());
        fill(0xff000000);
        if (btn.kind == ROUND) {
            int dark = 0xff000000 | ((btn.bottom & 0xfefefe) >> 1);
            paint.setShader(new RadialGradient(q.left + q.width() * .32f, q.top + q.height() * .28f, q.width() * .8f,
                    new int[]{btn.top, btn.bottom, dark}, new float[]{0, .55f, 1}, Shader.TileMode.CLAMP));
        } else {
            paint.setShader(new LinearGradient(0, q.top, 0, q.bottom, btn.top, btn.bottom, Shader.TileMode.CLAMP));
        }
        c.drawRoundRect(q, radius, radius, paint);
        float glow = Math.max(btn.p, lit ? 1 : 0);
        if (glow > 0) {
            fill(((int) (45 * glow) << 24) | 0xffffff);
            c.drawRoundRect(q, radius, radius, paint);
        }
        fill(0);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(u);
        paint.setColor(0xff11141a);
        c.drawRoundRect(q, radius, radius, paint);

        float cx = q.centerX(), cy = q.centerY();
        if (btn.kind == ACTION) {
            String icon = btn == save ? "\uD83D\uDCBE" : btn == ff ? "\u23E9" : btn == shot ? "\uD83D\uDCF7" : "\uD83D\uDCC2";
            text.setColor(0xffffffff);
            text.setTextSize(q.height() * .36f);
            c.drawText(icon, cx, cy + q.height() * .04f, text);
            text.setColor(btn == ff && fast ? 0xffffd36e : 0xff9aa4b4);
            fit(btn.label, q.height() * .18f, q.width() * .92f);
            c.drawText(btn.label, cx, q.bottom - q.height() * .14f, text);
        } else {
            boolean big = btn.kind == ROUND || btn.kind == MENU || btn == up || btn == down || btn == left || btn == right;
            text.setColor(btn.kind == TURBO ? 0xffffd98a : 0xffffffff);
            fit(btn.label, q.height() * (big ? .42f : .36f), q.width() * .82f);
            c.drawText(btn.label, cx, cy + text.getTextSize() * .36f, text);
        }
        if (btn.kind == TURBO) {
            fill(lit ? 0xffffc24d : 0xff4a4128);
            c.drawCircle(q.right - 7 * u, q.top + 7 * u, 3.5f * u, paint);
        }
        c.restore();
    }

    private void fit(String label, float size, float width) {
        text.setTextSize(size);
        float needed = text.measureText(label);
        if (needed > width) text.setTextSize(size * width / needed);
    }

    private boolean drawStick(Canvas c, long now) {
        float sx = stick.r.centerX(), sy = stick.r.centerY(), sr = Math.min(stick.r.width(), stick.r.height()) / 2;
        boolean moving = false;
        if (stickId < 0) {
            float t = springStart == 0 ? 1 : (now - springStart) / 180f;
            if (t >= 1) {
                kx = ky = 0;
                springStart = 0;
            } else {
                float v = t - 1, over = v * v * (2.6f * v + 1.6f) + 1;   // efeito mola
                kx = fromX * (1 - over);
                ky = fromY * (1 - over);
                moving = true;
            }
        }
        fill(0xff000000);
        paint.setShader(new RadialGradient(sx, sy - sr * .24f, sr * 1.2f, 0xff313845, 0xff191d25, Shader.TileMode.CLAMP));
        c.drawCircle(sx, sy, sr, paint);
        fill(0xff414856);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(2 * u);
        c.drawCircle(sx, sy, sr, paint);
        paint.setStrokeWidth(u);
        c.drawLine(sx, sy - sr * .82f, sx, sy + sr * .82f, paint);
        c.drawLine(sx - sr * .82f, sy, sx + sr * .82f, sy, paint);
        paint.setColor(0xff4a5262);
        paint.setPathEffect(new DashPathEffect(new float[]{4 * u, 4 * u}, 0));
        c.drawCircle(sx, sy, sr * .8f, paint);

        float x = sx + kx, y = sy + ky, k = sr * .41f;
        fill(0x8c000000);
        c.drawCircle(x, y + 5 * u, k, paint);
        fill(0xff000000);
        paint.setShader(new RadialGradient(x - k * .32f, y - k * .44f, k * 1.6f, 0xff69748a, 0xff2b303b, Shader.TileMode.CLAMP));
        c.drawCircle(x, y, k, paint);
        fill(0xff20242c);
        c.drawCircle(x, y, k * .5f, paint);
        return moving;
    }

    private void drawLeds(Canvas c, boolean fast) {
        if (!portrait || !select.visible) return;
        float ox = select.r.left, y = select.r.bottom + 16 * u;
        String[] names = {"TURBO A", "TURBO B", "FAST FWD"};
        boolean[] on = {turboA, turboB, fast};
        int[] color = {0xffffc24d, 0xffffc24d, 0xffff5b45};
        text.setTextSize(10 * u);
        for (int i = 0; i < 3; i++) {
            float x = ox + i * 66 * u;
            fill(on[i] ? color[i] : 0xff3a4150);
            c.drawCircle(x + 4 * u, y - 3.5f * u, 4 * u, paint);
            text.setColor(0xff9aa4b4);
            text.setTextAlign(Paint.Align.LEFT);
            c.drawText(names[i], x + 11 * u, y, text);
            text.setTextAlign(Paint.Align.CENTER);
        }
    }
}
