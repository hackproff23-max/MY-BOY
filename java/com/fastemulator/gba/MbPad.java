package com.fastemulator.gba;

import android.app.Activity;
import android.content.SharedPreferences;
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
    private static final int RECT = 0, ROUND = 1, TURBO = 2, ACTION = 3;
    private static final int ACT_FF = -1;

    private static final class Btn {
        final String label; final int bits, kind, top, bottom;
        final RectF r = new RectF();
        float p;            // 0 = solto, 1 = afundado
        long flash;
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
    private final Btn[] all = {la, lb, l, lr, r, ra, rb, up, left, right, down, select, start, a, b, tb, ta, save, ff, shot, load};

    private final Activity act;
    private Object input;
    private Method setMask;

    private final Btn[] held = new Btn[32];   // por id do dedo
    private boolean turboA, turboB;
    private int stickId = -1, stickBits;
    private float sx, sy, sr, kx, ky, fromX, fromY;
    private long springStart;
    private float u = 1;                       // unidade do desenho em pixels
    private boolean portrait = true;
    private String toast = "";
    private long toastUntil, lastFrame;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF tmp = new RectF();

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
        if (focus) takeOver();
    }

    // ---------------------------------------------------------------- posicoes

    private void at(Btn btn, float x, float y, float w, float h) {
        btn.r.set(x * u, y * u, (x + w) * u, (y + h) * u);
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        releaseAll();
        portrait = h >= w;
        if (portrait) {
            u = Math.min(w / 380f, h / 620f);
            float ox = (w / u - 380) / 2, y = h / u - 412;
            at(la, ox + 6, y + 6, 40, 40); at(lb, ox + 51, y + 6, 40, 40); at(l, ox + 96, y + 6, 62, 40);
            at(lr, ox + 163, y + 6, 54, 40); at(r, ox + 222, y + 6, 62, 40);
            at(ra, ox + 289, y + 6, 40, 40); at(rb, ox + 334, y + 6, 40, 40);
            dpad(ox + 16, y + 58, 52);
            stick(ox + 284, y + 130, 68);
            at(select, ox + 14, y + 240, 84, 30); at(start, ox + 108, y + 240, 84, 30);
            at(b, ox + 212, y + 222, 64, 64); at(a, ox + 294, y + 248, 64, 64);
            at(tb, ox + 218, y + 314, 58, 34); at(ta, ox + 296, y + 314, 58, 34);
            at(save, ox + 6, y + 356, 88, 50); at(ff, ox + 99, y + 356, 88, 50);
            at(shot, ox + 193, y + 356, 88, 50); at(load, ox + 286, y + 356, 88, 50);
        } else {
            u = Math.min(h / 360f, w / 720f);
            float W = w / u, H = h / u;
            at(la, 8, 8, 44, 40); at(lb, 58, 8, 44, 40); at(l, 108, 8, 90, 40);
            at(r, W - 198, 8, 90, 40); at(ra, W - 102, 8, 44, 40); at(rb, W - 52, 8, 44, 40);
            float ax = W / 2 - 144;
            at(save, ax, 8, 66, 44); at(ff, ax + 72, 8, 78, 44); at(shot, ax + 156, 8, 66, 44); at(load, ax + 228, 8, 78, 44);
            dpad(14, H - 170, 52);
            stick(236, H - 90, 62);
            at(select, W / 2 - 92, H - 40, 84, 30); at(start, W / 2 + 8, H - 40, 84, 30);
            at(lr, W / 2 - 28, H - 86, 56, 36);
            at(b, W - 172, H - 140, 68, 68); at(a, W - 88, H - 114, 68, 68);
            at(tb, W - 168, H - 46, 60, 34); at(ta, W - 84, H - 40, 60, 34);
        }
        post(new Runnable() { public void run() {
            try { fitScreen(); } catch (Throwable t) { android.util.Log.e("MbPad", "fitScreen", t); }
        }});
    }

    private void dpad(float x, float y, float s) {
        at(up, x + s, y, s, s); at(left, x, y + s, s, s);
        at(right, x + 2 * s, y + s, s, s); at(down, x + s, y + 2 * s, s, s);
    }

    private void stick(float cx, float cy, float radius) {
        sx = cx * u; sy = cy * u; sr = radius * u;
    }

    // ---------------------------------------------------------------- toque

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        int action = e.getActionMasked(), i = e.getActionIndex(), id = e.getPointerId(i);
        if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
            float x = e.getX(i), y = e.getY(i);
            if (stickId < 0 && Math.hypot(x - sx, y - sy) <= sr) {
                stickId = id;
                springStart = 0;
                moveStick(x, y);
                return true;
            }
            for (Btn btn : all) {
                if (id < held.length && btn.r.contains(x, y)) {
                    held[id] = btn;
                    pressed(btn);
                    return true;
                }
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
        if (btn.kind == TURBO) {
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
        float max = sr * 0.6f, dx = x - sx, dy = y - sy;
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
        int alpha = portrait ? 255 : 170;
        c.saveLayerAlpha(0, 0, getWidth(), getHeight(), alpha);

        for (Btn btn : all) {
            float target = isHeld(btn) || btn.flash > now ? 1 : 0;
            if (btn.p != target) {
                btn.p = target > btn.p ? Math.min(target, btn.p + step) : Math.max(target, btn.p - step);
                again = true;
            }
            if (btn.flash > now) again = true;
            boolean lit = ((btn == l || btn == r) && isHeld(lr)) || (btn == ta && turboA)
                    || (btn == tb && turboB) || (btn == ff && fast);
            drawButton(c, btn, lit, fast);
        }
        again |= drawStick(c, now);
        drawLeds(c, fast);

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

    private void fill(int color) {
        paint.setShader(null);
        paint.setPathEffect(null);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(color);
    }

    private void drawButton(Canvas c, Btn btn, boolean lit, boolean fast) {
        RectF q = btn.r;
        float radius = btn.kind == ROUND ? q.width() / 2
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
            int dark = btn == a ? 0xff9c3222 : 0xff226641;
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
            text.setTextSize(18 * u);
            c.drawText(icon, cx, cy + u, text);
            text.setColor(btn == ff && fast ? 0xffffd36e : 0xff9aa4b4);
            text.setTextSize(9 * u);
            c.drawText(btn.label, cx, q.bottom - 7 * u, text);
        } else {
            float size = btn.kind == ROUND ? 20 : btn.kind == TURBO ? 10 : btn == up || btn == down || btn == left || btn == right ? 17 : 12;
            text.setTextSize(size * u);
            text.setColor(btn.kind == TURBO ? 0xffffd98a : 0xffffffff);
            c.drawText(btn.label, cx, cy + size * u * .36f, text);
        }
        if (btn.kind == TURBO) {
            fill(lit ? 0xffffc24d : 0xff4a4128);
            c.drawCircle(q.right - 7 * u, q.top + 7 * u, 3.5f * u, paint);
        }
        c.restore();
    }

    private boolean drawStick(Canvas c, long now) {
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
        if (!portrait) return;
        float ox = select.r.left, y = select.r.bottom + 34 * u;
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
