.class public final Lf0;
.super Landroid/text/style/ClickableSpan;
.source "MyBoy"


# instance fields
.field public final c:I

.field public final d:Lv0;

.field public final f:I


# direct methods
.method public constructor <init>(ILv0;I)V
    .locals 0

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    iput p1, p0, Lf0;->c:I

    iput-object p2, p0, Lf0;->d:Lv0;

    iput p3, p0, Lf0;->f:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "ACCESSIBILITY_CLICKABLE_SPAN_ID"

    iget v1, p0, Lf0;->c:I

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v0, p0, Lf0;->f:I

    iget-object p0, p0, Lf0;->d:Lv0;

    iget-object p0, p0, Lv0;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0, v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    return-void
.end method
