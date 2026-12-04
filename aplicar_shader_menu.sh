#!/data/data/com.termux/files/usr/bin/bash
# Aplica o controle de shaders no menu do MY BOY (smali).
# Uso:  cd ~/MY-BOY && bash aplicar_shader_menu.sh
set -e
cd "${MYBOY_DIR:-$HOME/MY-BOY}"
G=APKTOOL/smali/com/fastemulator/gba
EA=$G/EmulatorActivity.smali
[ -f "$EA" ] || { echo "ERRO: nao achei $EA"; exit 1; }
if grep -q "ShaderMenu" "$EA"; then echo "Ja aplicado. Nada a fazer."; exit 0; fi

SID=$(grep 'type="string" name="shader"' APKTOOL/res/values/public.xml | grep -o '0x[0-9a-fA-F]*' | head -1)
[ -n "$SID" ] || { echo "ERRO: string @string/shader nao achada em public.xml"; exit 1; }
echo "String do titulo: $SID"

T=$(mktemp -d)
cp "$EA" "$EA.bak"

# ---------- classe que mostra o menu de volta ----------
cat > $G/ShaderMenuShow.smali <<'EOF'
.class public Lcom/fastemulator/gba/ShaderMenuShow;
.super Ljava/lang/Object;
.source "ShaderMenuShow"

.implements Ljava/lang/Runnable;

.field public final a:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/ShaderMenuShow;->a:Landroid/view/View;

    return-void
.end method

.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenuShow;->a:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
EOF

# ---------- dialog com os sliders ----------
cat > $G/ShaderMenu.smali <<'EOF'
.class public Lcom/fastemulator/gba/ShaderMenu;
.super Landroid/app/Dialog;
.source "ShaderMenu"

.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;

.field public static KEYS:[Ljava/lang/String;
.field public static LABELS:[Ljava/lang/String;
.field public static DEF:[I
.field public static MAX:[I

.field public a:Lcom/fastemulator/gba/EmulatorActivity;
.field public b:Landroid/os/Handler;
.field public c:Landroid/view/View;
.field public d:Ljava/lang/Runnable;
.field public e:[Landroid/widget/SeekBar;


.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x7
    new-array v1, v0, [Ljava/lang/String;
    const/4 v2, 0x0
    const-string v0, "sh_brightness"
    aput-object v0, v1, v2
    const/4 v2, 0x1
    const-string v0, "sh_contrast"
    aput-object v0, v1, v2
    const/4 v2, 0x2
    const-string v0, "sh_saturation"
    aput-object v0, v1, v2
    const/4 v2, 0x3
    const-string v0, "sh_gamma"
    aput-object v0, v1, v2
    const/4 v2, 0x4
    const-string v0, "sh_sharpness"
    aput-object v0, v1, v2
    const/4 v2, 0x5
    const-string v0, "sh_lcd"
    aput-object v0, v1, v2
    const/4 v2, 0x6
    const-string v0, "sh_scanlines"
    aput-object v0, v1, v2
    sput-object v1, Lcom/fastemulator/gba/ShaderMenu;->KEYS:[Ljava/lang/String;

    const/4 v0, 0x7
    new-array v1, v0, [Ljava/lang/String;
    const/4 v2, 0x0
    const-string v0, "Brilho"
    aput-object v0, v1, v2
    const/4 v2, 0x1
    const-string v0, "Contraste"
    aput-object v0, v1, v2
    const/4 v2, 0x2
    const-string v0, "Saturação"
    aput-object v0, v1, v2
    const/4 v2, 0x3
    const-string v0, "Gamma"
    aput-object v0, v1, v2
    const/4 v2, 0x4
    const-string v0, "Nitidez"
    aput-object v0, v1, v2
    const/4 v2, 0x5
    const-string v0, "Grade LCD"
    aput-object v0, v1, v2
    const/4 v2, 0x6
    const-string v0, "Scanlines"
    aput-object v0, v1, v2
    sput-object v1, Lcom/fastemulator/gba/ShaderMenu;->LABELS:[Ljava/lang/String;

    const/4 v0, 0x7
    new-array v0, v0, [I
    fill-array-data v0, :def
    sput-object v0, Lcom/fastemulator/gba/ShaderMenu;->DEF:[I

    const/4 v0, 0x7
    new-array v0, v0, [I
    fill-array-data v0, :max
    sput-object v0, Lcom/fastemulator/gba/ShaderMenu;->MAX:[I

    return-void

    :def
    .array-data 4
        0x32
        0x32
        0x64
        0x32
        0x0
        0x0
        0x0
    .end array-data

    :max
    .array-data 4
        0x64
        0x64
        0xc8
        0x96
        0x64
        0x64
        0x64
    .end array-data
.end method

.method public constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 12

    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/fastemulator/gba/ShaderMenu;->a:Lcom/fastemulator/gba/EmulatorActivity;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->b:Landroid/os/Handler;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const/4 v0, 0x7

    new-array v0, v0, [Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->e:[Landroid/widget/SeekBar;

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/fastemulator/gba/ShaderMenu;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "SHADERS"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, 0xFF1E1B4B

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    const/4 v4, 0x2

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v5, 0x0

    sget-object v6, Lcom/fastemulator/gba/ShaderMenu;->KEYS:[Ljava/lang/String;

    :loop
    array-length v7, v6

    if-ge v5, v7, :done

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v7, Lcom/fastemulator/gba/ShaderMenu;->LABELS:[Ljava/lang/String;

    aget-object v7, v7, v5

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v7, 0xFF1E1B4B

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/SeekBar;

    invoke-direct {v3, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    sget-object v7, Lcom/fastemulator/gba/ShaderMenu;->MAX:[I

    aget v7, v7, v5

    invoke-virtual {v3, v7}, Landroid/widget/ProgressBar;->setMax(I)V

    aget-object v7, v6, v5

    invoke-virtual {v3, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v8, p1, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    sget-object v9, Lcom/fastemulator/gba/ShaderMenu;->DEF:[I

    aget v9, v9, v5

    invoke-interface {v8, v7, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v3, v8}, Landroid/widget/ProgressBar;->setProgress(I)V

    invoke-virtual {v3, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v8, p0, Lcom/fastemulator/gba/ShaderMenu;->e:[Landroid/widget/SeekBar;

    aput-object v3, v8, v5

    add-int/lit8 v5, v5, 0x1

    goto :loop

    :done
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v3, "Restaurar padrão"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "reset"

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v3, "Fechar"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "close"

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, 0xF2FFFFFF

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lcom/fastemulator/gba/ShaderMenu;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v3, 0x2

    const v4, 0xFF7B3FF2

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v10, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iput-object v10, p0, Lcom/fastemulator/gba/ShaderMenu;->c:Landroid/view/View;

    new-instance v11, Lcom/fastemulator/gba/ShaderMenuShow;

    invoke-direct {v11, v10}, Lcom/fastemulator/gba/ShaderMenuShow;-><init>(Landroid/view/View;)V

    iput-object v11, p0, Lcom/fastemulator/gba/ShaderMenu;->d:Ljava/lang/Runnable;

    invoke-virtual {p0, v10}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x28

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v4, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int/lit8 v4, v4, 0x9

    div-int/lit8 v4, v4, 0xa

    const/16 v5, 0x154

    invoke-direct {p0, v5}, Lcom/fastemulator/gba/ShaderMenu;->dp(I)I

    move-result v5

    invoke-virtual {v1, v5, v4}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method private dp(I)I
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->a:Lcom/fastemulator/gba/EmulatorActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float v1, p1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private hide()V
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->b:Landroid/os/Handler;

    iget-object v1, p0, Lcom/fastemulator/gba/ShaderMenu;->d:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->c:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->a:Lcom/fastemulator/gba/EmulatorActivity;

    invoke-virtual {v0}, Lcom/fastemulator/gba/EmulatorActivity;->reloadShader()V

    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/fastemulator/gba/ShaderMenu;->a:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v1, v1, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v1, p0, Lcom/fastemulator/gba/ShaderMenu;->b:Landroid/os/Handler;

    invoke-virtual {v1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v2, 0x96

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    invoke-direct {p0}, Lcom/fastemulator/gba/ShaderMenu;->hide()V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 4

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->b:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v1, p0, Lcom/fastemulator/gba/ShaderMenu;->d:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "close"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :reset

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void

    :reset
    invoke-direct {p0}, Lcom/fastemulator/gba/ShaderMenu;->hide()V

    const/4 v0, 0x0

    :rl
    sget-object v1, Lcom/fastemulator/gba/ShaderMenu;->DEF:[I

    array-length v2, v1

    if-ge v0, v2, :rend

    aget v1, v1, v0

    iget-object v2, p0, Lcom/fastemulator/gba/ShaderMenu;->e:[Landroid/widget/SeekBar;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    add-int/lit8 v0, v0, 0x1

    goto :rl

    :rend
    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->b:Landroid/os/Handler;

    iget-object v1, p0, Lcom/fastemulator/gba/ShaderMenu;->d:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
EOF

# ---------- trechos a inserir no EmulatorActivity ----------
cat > $T/b_ins.txt <<'EOF'
    const v0, 0x7f0901f0

    if-ne p1, v0, :sm_not

    new-instance v1, Lcom/fastemulator/gba/ShaderMenu;

    invoke-direct {v1, p0}, Lcom/fastemulator/gba/ShaderMenu;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void

    :sm_not
EOF

cat > $T/c_ins.txt <<EOF
    const p0, 0x7f0901f0

    const v0, $SID

    invoke-virtual {p1, p0, v0}, Lhz;->h(II)V

EOF

cat > $T/reload_ins.txt <<'EOF'
.method public final reloadShader()V
    .locals 5

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->T:Lbm;

    iget v1, v0, Lbm;->f:I

    if-eqz v1, :cond_0

    iget v2, v0, Lbm;->g:I

    iget-object v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    invoke-virtual {v3}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v3

    invoke-virtual {v0, v3}, Lbm;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    invoke-virtual {v0, v3}, Lbm;->surfaceCreated(Landroid/view/SurfaceHolder;)V

    const/4 v4, 0x4

    invoke-virtual {v0, v3, v4, v1, v2}, Lbm;->surfaceChanged(Landroid/view/SurfaceHolder;III)V

    :cond_0
    return-void
.end method

EOF

# ---------- aplica no EmulatorActivity.smali ----------
# 1) b(I): intercepta o clique do item Shaders (logo depois de .locals)
awk -v ins="$T/b_ins.txt" '
  $0==".method public final b(I)V" {f=1}
  {print}
  f && $0 ~ /^    \.locals/ { while ((getline l < ins) > 0) print l; f=0; n++ }
  END { if (n!=1) exit 3 }' "$EA" > "$T/ea1" || { echo "ERRO: ancora do metodo b(I) nao achada"; exit 1; }

# 2) c(): adiciona o item no menu (antes do item de screenshot)
awk -v ins="$T/c_ins.txt" '
  $0=="    const p0, 0x7f090148" && !d { while ((getline l < ins) > 0) print l; d=1 }
  {print}
  END { if (!d) exit 3 }' "$T/ea1" > "$T/ea2" || { echo "ERRO: ancora do metodo c() nao achada"; exit 1; }

# 3) novo metodo reloadShader() antes de w()
awk -v ins="$T/reload_ins.txt" '
  $0==".method public final w()V" && !d { while ((getline l < ins) > 0) print l; d=1 }
  {print}
  END { if (!d) exit 3 }' "$T/ea2" > "$T/ea3" || { echo "ERRO: ancora do metodo w() nao achada"; exit 1; }

cp "$T/ea3" "$EA"
rm -rf "$T"
echo "OK! Backup: $EA.bak"
echo "Agora recompile:  apktool b APKTOOL -o MYBOY_mod.apk"
