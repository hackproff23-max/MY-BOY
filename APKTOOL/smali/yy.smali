.class public final synthetic Lyy;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lyy;->c:I

    iput-object p2, p0, Lyy;->d:Ljava/lang/Object;

    iput-object p3, p0, Lyy;->f:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget v0, p0, Lyy;->c:I

    iget-object v1, p0, Lyy;->f:Ljava/lang/Object;

    iget-object p0, p0, Lyy;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lcom/google/android/material/snackbar/Snackbar;

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-static {p0, v1, p1}, Lcom/google/android/material/snackbar/Snackbar;->a(Lcom/google/android/material/snackbar/Snackbar;Landroid/view/View$OnClickListener;Landroid/view/View;)V

    return-void

    :pswitch_0
    check-cast p0, Lcom/google/android/material/timepicker/MaterialTimePicker;

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {p0, v1, p1}, Lcom/google/android/material/timepicker/MaterialTimePicker;->h(Lcom/google/android/material/timepicker/MaterialTimePicker;Landroid/view/ViewGroup;Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
