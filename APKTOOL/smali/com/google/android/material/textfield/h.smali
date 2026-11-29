.class public final synthetic Lcom/google/android/material/textfield/h;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/android/material/internal/CheckableImageButton$OnFocusableChangedListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/LinearLayout;I)V
    .locals 0

    iput p2, p0, Lcom/google/android/material/textfield/h;->a:I

    iput-object p1, p0, Lcom/google/android/material/textfield/h;->b:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFocusableChanged(Landroid/view/View;Z)V
    .locals 1

    iget v0, p0, Lcom/google/android/material/textfield/h;->a:I

    iget-object p0, p0, Lcom/google/android/material/textfield/h;->b:Landroid/widget/LinearLayout;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lcom/google/android/material/textfield/StartCompoundLayout;

    invoke-static {p0, p1, p2}, Lcom/google/android/material/textfield/StartCompoundLayout;->a(Lcom/google/android/material/textfield/StartCompoundLayout;Landroid/view/View;Z)V

    return-void

    :pswitch_0
    check-cast p0, Lcom/google/android/material/textfield/EndCompoundLayout;

    invoke-static {p0, p1, p2}, Lcom/google/android/material/textfield/EndCompoundLayout;->b(Lcom/google/android/material/textfield/EndCompoundLayout;Landroid/view/View;Z)V

    return-void

    :pswitch_1
    check-cast p0, Lcom/google/android/material/textfield/EndCompoundLayout;

    invoke-static {p0, p1, p2}, Lcom/google/android/material/textfield/EndCompoundLayout;->a(Lcom/google/android/material/textfield/EndCompoundLayout;Landroid/view/View;Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
