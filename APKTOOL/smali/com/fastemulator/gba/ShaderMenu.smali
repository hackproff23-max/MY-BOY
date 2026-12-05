.class public Lcom/fastemulator/gba/ShaderMenu;
.super Landroid/app/Dialog;
.source "ShaderMenu"

.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Landroid/view/View$OnClickListener;

.field public static KEYS:[Ljava/lang/String;
.field public static LABELS:[Ljava/lang/String;
.field public static DEF:[I
.field public static MAX:[I

.field public a:Lcom/fastemulator/gba/EmulatorActivity;
.field public b:Landroid/os/Handler;
.field public c:Landroid/view/View;
.field public d:Ljava/lang/Runnable;
.field public e:[Landroid/widget/SeekBar;
.field public f:Landroid/widget/TextView;
.field public g:[Ljava/lang/String;
.field public h:[Ljava/lang/String;
.field public j:I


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

    invoke-direct {p0}, Lcom/fastemulator/gba/ShaderMenu;->load()V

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

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v2, "<"

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v2, 0x38

    invoke-direct {p0, v2}, Lcom/fastemulator/gba/ShaderMenu;->dp(I)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setMinimumWidth(I)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setWidth(I)V

    const-string v2, "prev"

    invoke-virtual {v4, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v4, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/fastemulator/gba/ShaderMenu;->f:Landroid/widget/TextView;

    const v2, 0xFF1E1B4B

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v2, 0x11

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v2, 0xb4

    invoke-direct {p0, v2}, Lcom/fastemulator/gba/ShaderMenu;->dp(I)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setWidth(I)V

    const v2, 0xFFFFFFFF

    invoke-virtual {v4, v2}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v2, ">"

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v2, 0x38

    invoke-direct {p0, v2}, Lcom/fastemulator/gba/ShaderMenu;->dp(I)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setMinimumWidth(I)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setWidth(I)V

    const-string v2, "next"

    invoke-virtual {v4, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v4, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/fastemulator/gba/ShaderMenu;->refresh()V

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

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object v10, v1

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

# Le as listas de shaders (valores = arquivos em assets, nomes = rotulos)
.method private load()V
    .locals 12

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->a:Lcom/fastemulator/gba/EmulatorActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "shaders"

    const-string v4, "array"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :nov

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object v5

    :nov
    const-string v3, "shader_names"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    const/4 v6, 0x0

    if-eqz v3, :non

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object v6

    :non
    const/4 v3, 0x0

    if-eqz v5, :cnt

    array-length v3, v5

    :cnt
    add-int/lit8 v7, v3, 0x1

    new-array v8, v7, [Ljava/lang/String;

    new-array v7, v7, [Ljava/lang/String;

    const-string v4, "none"

    const/4 v9, 0x0

    aput-object v4, v8, v9

    const-string v4, "Nenhum"

    aput-object v4, v7, v9

    :loop
    if-ge v9, v3, :end

    aget-object v4, v5, v9

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v10, v9, 0x1

    aput-object v4, v8, v10

    if-eqz v6, :usev

    array-length v11, v6

    if-ne v11, v3, :usev

    aget-object v11, v6, v9

    invoke-interface {v11}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    :usev
    aput-object v4, v7, v10

    add-int/lit8 v9, v9, 0x1

    goto :loop

    :end
    iput-object v8, p0, Lcom/fastemulator/gba/ShaderMenu;->g:[Ljava/lang/String;

    iput-object v7, p0, Lcom/fastemulator/gba/ShaderMenu;->h:[Ljava/lang/String;

    iget-object v0, v0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v1, "shader"

    const-string v2, "none"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    array-length v3, v8

    :l2
    if-ge v2, v3, :e2

    aget-object v4, v8, v2

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :n2

    move v1, v2

    :n2
    add-int/lit8 v2, v2, 0x1

    goto :l2

    :e2
    iput v1, p0, Lcom/fastemulator/gba/ShaderMenu;->j:I

    return-void
.end method

.method private refresh()V
    .locals 3

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->f:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/fastemulator/gba/ShaderMenu;->h:[Ljava/lang/String;

    iget v2, p0, Lcom/fastemulator/gba/ShaderMenu;->j:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

# Troca de shader em tempo real: grava a pref e manda a thread GL recarregar so o shader
.method private step(I)V
    .locals 6

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->g:[Ljava/lang/String;

    array-length v1, v0

    iget v2, p0, Lcom/fastemulator/gba/ShaderMenu;->j:I

    add-int/2addr v2, p1

    if-gez v2, :a1

    add-int/lit8 v2, v1, -0x1

    :a1
    if-lt v2, v1, :a2

    const/4 v2, 0x0

    :a2
    iput v2, p0, Lcom/fastemulator/gba/ShaderMenu;->j:I

    aget-object v3, v0, v2

    iget-object v4, p0, Lcom/fastemulator/gba/ShaderMenu;->a:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v5, v4, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v0, "shader"

    invoke-interface {v5, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-direct {p0}, Lcom/fastemulator/gba/ShaderMenu;->refresh()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/fastemulator/gba/ShaderMenu;->hide(Landroid/view/View;)V

    iget-object v0, v4, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    new-instance v5, Lcom/fastemulator/gba/ShaderSwitch;

    invoke-direct {v5, v4, v3}, Lcom/fastemulator/gba/ShaderSwitch;-><init>(Lcom/fastemulator/gba/EmulatorActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Lhm;->d(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->b:Landroid/os/Handler;

    iget-object v1, p0, Lcom/fastemulator/gba/ShaderMenu;->d:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private hide(Landroid/view/View;)V
    .locals 7

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->b:Landroid/os/Handler;

    iget-object v1, p0, Lcom/fastemulator/gba/ShaderMenu;->d:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->c:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    # titulo some; a linha das setas e do nome fica
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    # v4 = indice do slider em uso (-2 = nenhum); o rotulo fica em v4-1
    const/4 v4, -0x2

    if-eqz p1, :start

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    :start
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    :loop
    if-ge v2, v5, :end

    const/4 v3, 0x0

    if-eq v2, v4, :show

    add-int/lit8 v6, v4, -0x1

    if-ne v2, v6, :set

    :show
    const/high16 v3, 0x3f800000    # 1.0f

    :set
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 v2, v2, 0x1

    goto :loop

    :end
    return-void
.end method

# Slider mexeu: atualiza os valores e a GPU pega no proximo frame (sem recompilar)
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/fastemulator/gba/ShaderMenu;->a:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v1, v1, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v1}, Lcom/fastemulator/gba/ShaderParams;->update(Landroid/content/SharedPreferences;)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/fastemulator/gba/ShaderMenu;->hide(Landroid/view/View;)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 4

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenu;->b:Landroid/os/Handler;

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

    if-eqz v1, :c1

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void

    :c1
    const-string v1, "prev"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :c2

    const/4 v1, -0x1

    invoke-direct {p0, v1}, Lcom/fastemulator/gba/ShaderMenu;->step(I)V

    return-void

    :c2
    const-string v1, "next"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :reset

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/fastemulator/gba/ShaderMenu;->step(I)V

    return-void

    :reset
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/fastemulator/gba/ShaderMenu;->hide(Landroid/view/View;)V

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
