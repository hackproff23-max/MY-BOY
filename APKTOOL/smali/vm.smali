.class public final Lvm;
.super Ly0;
.source "MyBoy"


# instance fields
.field public final synthetic b:Lwm;


# direct methods
.method public constructor <init>(Lwm;)V
    .locals 0

    iput-object p1, p0, Lvm;->b:Lwm;

    invoke-direct {p0}, Ly0;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)Lv0;
    .locals 0

    iget-object p0, p0, Lvm;->b:Lwm;

    invoke-virtual {p0, p1}, Lwm;->obtainAccessibilityNodeInfo(I)Lv0;

    move-result-object p0

    iget-object p0, p0, Lv0;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    new-instance p1, Lv0;

    invoke-direct {p1, p0}, Lv0;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    return-object p1
.end method

.method public final b(I)Lv0;
    .locals 2

    const/4 v0, 0x2

    iget-object v1, p0, Lvm;->b:Lwm;

    if-ne p1, v0, :cond_0

    iget p1, v1, Lwm;->mAccessibilityFocusedVirtualViewId:I

    goto :goto_0

    :cond_0
    iget p1, v1, Lwm;->mKeyboardFocusedVirtualViewId:I

    :goto_0
    const/high16 v0, -0x80000000

    if-ne p1, v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-virtual {p0, p1}, Lvm;->a(I)Lv0;

    move-result-object p0

    return-object p0
.end method

.method public final c(IILandroid/os/Bundle;)Z
    .locals 0

    iget-object p0, p0, Lvm;->b:Lwm;

    invoke-virtual {p0, p1, p2, p3}, Lwm;->performAction(IILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method
