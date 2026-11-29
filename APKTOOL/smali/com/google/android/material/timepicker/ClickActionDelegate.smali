.class Lcom/google/android/material/timepicker/ClickActionDelegate;
.super Lh0;
.source "MyBoy"


# instance fields
.field private final clickAction:Lo0;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    invoke-direct {p0}, Lh0;-><init>()V

    new-instance v0, Lo0;

    const/16 v1, 0x10

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lo0;-><init>(ILjava/lang/CharSequence;)V

    iput-object v0, p0, Lcom/google/android/material/timepicker/ClickActionDelegate;->clickAction:Lo0;

    return-void
.end method


# virtual methods
.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Lv0;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lh0;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lv0;)V

    iget-object p0, p0, Lcom/google/android/material/timepicker/ClickActionDelegate;->clickAction:Lo0;

    invoke-virtual {p2, p0}, Lv0;->b(Lo0;)V

    return-void
.end method
