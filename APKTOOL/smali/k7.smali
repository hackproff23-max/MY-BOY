.class public Lk7;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "AppCompatViewInflater"

.field private static final sAccessibilityHeading:[I

.field private static final sAccessibilityPaneTitle:[I

.field private static final sClassPrefixList:[Ljava/lang/String;

.field private static final sConstructorMap:Lkd0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkd0;"
        }
    .end annotation
.end field

.field private static final sConstructorSignature:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static final sOnClickAttrs:[I

.field private static final sScreenReaderFocusable:[I


# instance fields
.field private final mConstructorArgs:[Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Landroid/content/Context;

    aput-object v2, v0, v1

    const-class v2, Landroid/util/AttributeSet;

    const/4 v3, 0x1

    aput-object v2, v0, v3

    sput-object v0, Lk7;->sConstructorSignature:[Ljava/lang/Class;

    const v0, 0x101026f

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lk7;->sOnClickAttrs:[I

    const v0, 0x1010580

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lk7;->sAccessibilityHeading:[I

    const v0, 0x101057c

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lk7;->sAccessibilityPaneTitle:[I

    const v0, 0x1010574

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lk7;->sScreenReaderFocusable:[I

    const-string v0, "android.view."

    const-string v2, "android.webkit."

    const-string v3, "android.widget."

    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lk7;->sClassPrefixList:[Ljava/lang/String;

    new-instance v0, Lkd0;

    invoke-direct {v0, v1}, Lkd0;-><init>(I)V

    sput-object v0, Lk7;->sConstructorMap:Lkd0;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lk7;->mConstructorArgs:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    sget-object v0, Lk7;->sConstructorMap:Lkd0;

    invoke-virtual {v0, p2}, Lkd0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Constructor;

    if-nez v1, :cond_1

    if-eqz p3, :cond_0

    :try_start_0
    invoke-virtual {p3, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    move-object p3, p2

    :goto_0
    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {p3, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    const-class p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p1

    sget-object p3, Lk7;->sConstructorSignature:[Ljava/lang/Class;

    invoke-virtual {p1, p3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Lkd0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    iget-object p0, p0, Lk7;->mConstructorArgs:[Ljava/lang/Object;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final b(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, " asked to inflate view for <"

    const-string v0, ">, but returned null"

    invoke-static {p1, p0, p2, v0}, Lbv;->p(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public createAutoCompleteTextView(Landroid/content/Context;Landroid/util/AttributeSet;)Lj4;
    .locals 1

    new-instance p0, Lj4;

    const v0, 0x7f040046

    invoke-direct {p0, p1, p2, v0}, Lj4;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-object p0
.end method

.method public createButton(Landroid/content/Context;Landroid/util/AttributeSet;)Ll4;
    .locals 1

    new-instance p0, Ll4;

    const v0, 0x7f0400a4

    invoke-direct {p0, p1, p2, v0}, Ll4;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-object p0
.end method

.method public createCheckBox(Landroid/content/Context;Landroid/util/AttributeSet;)Ln4;
    .locals 1

    new-instance p0, Ln4;

    const v0, 0x7f0400c2

    invoke-direct {p0, p1, p2, v0}, Ln4;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-object p0
.end method

.method public createCheckedTextView(Landroid/content/Context;Landroid/util/AttributeSet;)Lo4;
    .locals 0

    new-instance p0, Lo4;

    invoke-direct {p0, p1, p2}, Lo4;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object p0
.end method

.method public createEditText(Landroid/content/Context;Landroid/util/AttributeSet;)Ls5;
    .locals 1

    new-instance p0, Ls5;

    const v0, 0x7f0401d7

    invoke-direct {p0, p1, p2, v0}, Ls5;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-object p0
.end method

.method public createImageButton(Landroid/content/Context;Landroid/util/AttributeSet;)Lv5;
    .locals 1

    new-instance p0, Lv5;

    const v0, 0x7f0402a6

    invoke-direct {p0, p1, p2, v0}, Lv5;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-object p0
.end method

.method public createImageView(Landroid/content/Context;Landroid/util/AttributeSet;)Lx5;
    .locals 1

    new-instance p0, Lx5;

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lx5;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-object p0
.end method

.method public createMultiAutoCompleteTextView(Landroid/content/Context;Landroid/util/AttributeSet;)Ly5;
    .locals 0

    new-instance p0, Ly5;

    invoke-direct {p0, p1, p2}, Ly5;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object p0
.end method

.method public createRadioButton(Landroid/content/Context;Landroid/util/AttributeSet;)La6;
    .locals 1

    new-instance p0, La6;

    const v0, 0x7f04044f

    invoke-direct {p0, p1, p2, v0}, La6;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-object p0
.end method

.method public createRatingBar(Landroid/content/Context;Landroid/util/AttributeSet;)Lb6;
    .locals 0

    new-instance p0, Lb6;

    invoke-direct {p0, p1, p2}, Lb6;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object p0
.end method

.method public createSeekBar(Landroid/content/Context;Landroid/util/AttributeSet;)Ld6;
    .locals 0

    new-instance p0, Ld6;

    invoke-direct {p0, p1, p2}, Ld6;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object p0
.end method

.method public createSpinner(Landroid/content/Context;Landroid/util/AttributeSet;)Lp6;
    .locals 0

    new-instance p0, Lp6;

    invoke-direct {p0, p1, p2}, Lp6;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object p0
.end method

.method public createTextView(Landroid/content/Context;Landroid/util/AttributeSet;)Lc7;
    .locals 0

    new-instance p0, Lc7;

    invoke-direct {p0, p1, p2}, Lc7;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object p0
.end method

.method public createToggleButton(Landroid/content/Context;Landroid/util/AttributeSet;)Li7;
    .locals 0

    new-instance p0, Li7;

    invoke-direct {p0, p1, p2}, Li7;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object p0
.end method

.method public createView(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final createView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;ZZZZ)Landroid/view/View;
    .locals 6

    if-eqz p5, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, p3

    :goto_0
    const/4 p5, 0x4

    const/4 v3, 0x0

    if-nez p6, :cond_1

    if-eqz p7, :cond_5

    :cond_1
    sget-object v0, Lt60;->z:[I

    invoke-virtual {p1, p4, v0, v3, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    if-eqz p6, :cond_2

    invoke-virtual {v0, v3, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p6

    goto :goto_1

    :cond_2
    move p6, v3

    :goto_1
    if-eqz p7, :cond_3

    if-nez p6, :cond_3

    invoke-virtual {v0, p5, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p6

    if-eqz p6, :cond_3

    const-string p7, "AppCompatViewInflater"

    const-string v1, "app:theme is now deprecated. Please move to using android:theme instead."

    invoke-static {p7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz p6, :cond_5

    instance-of p7, p1, Lof;

    if-eqz p7, :cond_4

    move-object p7, p1

    check-cast p7, Lof;

    iget p7, p7, Lof;->a:I

    if-eq p7, p6, :cond_5

    :cond_4
    new-instance p7, Lof;

    invoke-direct {p7, p1, p6}, Lof;-><init>(Landroid/content/Context;I)V

    move-object p1, p7

    :cond_5
    if-eqz p8, :cond_6

    invoke-static {p1}, Lyh0;->a(Landroid/content/Context;)V

    :cond_6
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p6

    const/4 p7, 0x1

    const/4 p8, -0x1

    sparse-switch p6, :sswitch_data_0

    :goto_2
    move p5, p8

    goto/16 :goto_3

    :sswitch_0
    const-string p5, "Button"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_7

    goto :goto_2

    :cond_7
    const/16 p5, 0xd

    goto/16 :goto_3

    :sswitch_1
    const-string p5, "EditText"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_8

    goto :goto_2

    :cond_8
    const/16 p5, 0xc

    goto/16 :goto_3

    :sswitch_2
    const-string p5, "CheckBox"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_9

    goto :goto_2

    :cond_9
    const/16 p5, 0xb

    goto/16 :goto_3

    :sswitch_3
    const-string p5, "AutoCompleteTextView"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_a

    goto :goto_2

    :cond_a
    const/16 p5, 0xa

    goto/16 :goto_3

    :sswitch_4
    const-string p5, "ImageView"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_b

    goto :goto_2

    :cond_b
    const/16 p5, 0x9

    goto/16 :goto_3

    :sswitch_5
    const-string p5, "ToggleButton"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_c

    goto :goto_2

    :cond_c
    const/16 p5, 0x8

    goto :goto_3

    :sswitch_6
    const-string p5, "RadioButton"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_d

    goto :goto_2

    :cond_d
    const/4 p5, 0x7

    goto :goto_3

    :sswitch_7
    const-string p5, "Spinner"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_e

    goto :goto_2

    :cond_e
    const/4 p5, 0x6

    goto :goto_3

    :sswitch_8
    const-string p5, "SeekBar"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_f

    goto :goto_2

    :cond_f
    const/4 p5, 0x5

    goto :goto_3

    :sswitch_9
    const-string p6, "ImageButton"

    invoke-virtual {p2, p6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-nez p6, :cond_14

    goto :goto_2

    :sswitch_a
    const-string p5, "TextView"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_10

    goto/16 :goto_2

    :cond_10
    const/4 p5, 0x3

    goto :goto_3

    :sswitch_b
    const-string p5, "MultiAutoCompleteTextView"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_11

    goto/16 :goto_2

    :cond_11
    const/4 p5, 0x2

    goto :goto_3

    :sswitch_c
    const-string p5, "CheckedTextView"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_12

    goto/16 :goto_2

    :cond_12
    move p5, p7

    goto :goto_3

    :sswitch_d
    const-string p5, "RatingBar"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_13

    goto/16 :goto_2

    :cond_13
    const/4 p5, 0x0

    :cond_14
    :goto_3
    packed-switch p5, :pswitch_data_0

    invoke-virtual {p0, p1, p2, p4}, Lk7;->createView(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p5

    goto/16 :goto_4

    :pswitch_0
    invoke-virtual {p0, p1, p4}, Lk7;->createButton(Landroid/content/Context;Landroid/util/AttributeSet;)Ll4;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto/16 :goto_4

    :pswitch_1
    invoke-virtual {p0, p1, p4}, Lk7;->createEditText(Landroid/content/Context;Landroid/util/AttributeSet;)Ls5;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_2
    invoke-virtual {p0, p1, p4}, Lk7;->createCheckBox(Landroid/content/Context;Landroid/util/AttributeSet;)Ln4;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_3
    invoke-virtual {p0, p1, p4}, Lk7;->createAutoCompleteTextView(Landroid/content/Context;Landroid/util/AttributeSet;)Lj4;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_4
    invoke-virtual {p0, p1, p4}, Lk7;->createImageView(Landroid/content/Context;Landroid/util/AttributeSet;)Lx5;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_5
    invoke-virtual {p0, p1, p4}, Lk7;->createToggleButton(Landroid/content/Context;Landroid/util/AttributeSet;)Li7;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_6
    invoke-virtual {p0, p1, p4}, Lk7;->createRadioButton(Landroid/content/Context;Landroid/util/AttributeSet;)La6;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_7
    invoke-virtual {p0, p1, p4}, Lk7;->createSpinner(Landroid/content/Context;Landroid/util/AttributeSet;)Lp6;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_8
    invoke-virtual {p0, p1, p4}, Lk7;->createSeekBar(Landroid/content/Context;Landroid/util/AttributeSet;)Ld6;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_9
    invoke-virtual {p0, p1, p4}, Lk7;->createImageButton(Landroid/content/Context;Landroid/util/AttributeSet;)Lv5;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_a
    invoke-virtual {p0, p1, p4}, Lk7;->createTextView(Landroid/content/Context;Landroid/util/AttributeSet;)Lc7;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_b
    invoke-virtual {p0, p1, p4}, Lk7;->createMultiAutoCompleteTextView(Landroid/content/Context;Landroid/util/AttributeSet;)Ly5;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_c
    invoke-virtual {p0, p1, p4}, Lk7;->createCheckedTextView(Landroid/content/Context;Landroid/util/AttributeSet;)Lo4;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_d
    invoke-virtual {p0, p1, p4}, Lk7;->createRatingBar(Landroid/content/Context;Landroid/util/AttributeSet;)Lb6;

    move-result-object p5

    invoke-virtual {p0, p5, p2}, Lk7;->b(Landroid/view/View;Ljava/lang/String;)V

    :goto_4
    if-nez p5, :cond_19

    if-eq p3, p1, :cond_19

    const-string p3, "view"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 p5, 0x0

    if-eqz p3, :cond_15

    const-string p2, "class"

    invoke-interface {p4, p5, p2}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_15
    :try_start_0
    iget-object p3, p0, Lk7;->mConstructorArgs:[Ljava/lang/Object;

    aput-object p1, p3, v3

    aput-object p4, p3, p7

    const/16 p3, 0x2e

    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(I)I

    move-result p3

    if-ne p8, p3, :cond_18

    move p3, v3

    :goto_5
    sget-object p6, Lk7;->sClassPrefixList:[Ljava/lang/String;

    array-length p8, p6

    if-ge p3, p8, :cond_17

    aget-object p6, p6, p3

    invoke-virtual {p0, p1, p2, p6}, Lk7;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p6, :cond_16

    iget-object p0, p0, Lk7;->mConstructorArgs:[Ljava/lang/Object;

    aput-object p5, p0, v3

    aput-object p5, p0, p7

    move-object p5, p6

    goto :goto_7

    :cond_16
    add-int/lit8 p3, p3, 0x1

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_6

    :cond_17
    iget-object p0, p0, Lk7;->mConstructorArgs:[Ljava/lang/Object;

    aput-object p5, p0, v3

    aput-object p5, p0, p7

    goto :goto_7

    :cond_18
    :try_start_1
    invoke-virtual {p0, p1, p2, p5}, Lk7;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object p0, p0, Lk7;->mConstructorArgs:[Ljava/lang/Object;

    aput-object p5, p0, v3

    aput-object p5, p0, p7

    move-object p5, p2

    goto :goto_7

    :goto_6
    iget-object p0, p0, Lk7;->mConstructorArgs:[Ljava/lang/Object;

    aput-object p5, p0, v3

    aput-object p5, p0, p7

    throw p1

    :catch_0
    iget-object p0, p0, Lk7;->mConstructorArgs:[Ljava/lang/Object;

    aput-object p5, p0, v3

    aput-object p5, p0, p7

    :cond_19
    :goto_7
    if-eqz p5, :cond_21

    invoke-virtual {p5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    instance-of p2, p0, Landroid/content/ContextWrapper;

    if-eqz p2, :cond_1c

    invoke-virtual {p5}, Landroid/view/View;->hasOnClickListeners()Z

    move-result p2

    if-nez p2, :cond_1a

    goto :goto_8

    :cond_1a
    sget-object p2, Lk7;->sOnClickAttrs:[I

    invoke-virtual {p0, p4, p2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1b

    new-instance p3, Lj7;

    invoke-direct {p3, p5, p2}, Lj7;-><init>(Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {p5, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1b
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    :cond_1c
    :goto_8
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-le p0, v4, :cond_1d

    goto :goto_9

    :cond_1d
    sget-object p0, Lk7;->sAccessibilityHeading:[I

    invoke-virtual {p1, p4, p0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    const-class v2, Ljava/lang/Boolean;

    if-eqz p2, :cond_1e

    invoke-virtual {p0, v3, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    sget-object p3, Lpm0;->a:Ljava/util/WeakHashMap;

    new-instance v0, Lcm0;

    const v1, 0x7f090214

    const/4 v5, 0x3

    invoke-direct/range {v0 .. v5}, Lcm0;-><init>(ILjava/lang/Class;III)V

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p5, p2}, Lhy;->f(Landroid/view/View;Ljava/lang/Object;)V

    :cond_1e
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    sget-object p0, Lk7;->sAccessibilityPaneTitle:[I

    invoke-virtual {p1, p4, p0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_1f

    invoke-virtual {p0, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p5, p2}, Lpm0;->p(Landroid/view/View;Ljava/lang/CharSequence;)V

    :cond_1f
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    sget-object p0, Lk7;->sScreenReaderFocusable:[I

    invoke-virtual {p1, p4, p0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_20

    invoke-virtual {p0, v3, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    sget-object p2, Lpm0;->a:Ljava/util/WeakHashMap;

    new-instance v0, Lcm0;

    const v1, 0x7f09021a

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcm0;-><init>(ILjava/lang/Class;III)V

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p5, p1}, Lhy;->f(Landroid/view/View;Ljava/lang/Object;)V

    :cond_20
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    :cond_21
    :goto_9
    return-object p5

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7404ceea -> :sswitch_d
        -0x56c015e7 -> :sswitch_c
        -0x503aa7ad -> :sswitch_b
        -0x37f7066e -> :sswitch_a
        -0x37e04bb3 -> :sswitch_9
        -0x274065a5 -> :sswitch_8
        -0x1440b607 -> :sswitch_7
        0x2e46a6ed -> :sswitch_6
        0x2fa453c6 -> :sswitch_5
        0x431b5280 -> :sswitch_4
        0x5445f9ba -> :sswitch_3
        0x5f7507c3 -> :sswitch_2
        0x63577677 -> :sswitch_1
        0x77471352 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
