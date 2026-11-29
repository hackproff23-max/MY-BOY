.class public Ly0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Landroid/view/accessibility/AccessibilityNodeProvider;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    new-instance v0, Lx0;

    invoke-direct {v0, p0}, Lw0;-><init>(Ly0;)V

    iput-object v0, p0, Ly0;->a:Landroid/view/accessibility/AccessibilityNodeProvider;

    return-void

    :cond_0
    new-instance v0, Lw0;

    invoke-direct {v0, p0}, Lw0;-><init>(Ly0;)V

    iput-object v0, p0, Ly0;->a:Landroid/view/accessibility/AccessibilityNodeProvider;

    return-void
.end method

.method public constructor <init>(Landroid/view/accessibility/AccessibilityNodeProvider;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly0;->a:Landroid/view/accessibility/AccessibilityNodeProvider;

    return-void
.end method


# virtual methods
.method public a(I)Lv0;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public b(I)Lv0;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public c(IILandroid/os/Bundle;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
