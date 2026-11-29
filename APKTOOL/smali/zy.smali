.class public final synthetic Lzy;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lcom/google/android/material/timepicker/MaterialTimePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/material/timepicker/MaterialTimePicker;I)V
    .locals 0

    iput p2, p0, Lzy;->c:I

    iput-object p1, p0, Lzy;->d:Lcom/google/android/material/timepicker/MaterialTimePicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    iget v0, p0, Lzy;->c:I

    iget-object p0, p0, Lzy;->d:Lcom/google/android/material/timepicker/MaterialTimePicker;

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, p1}, Lcom/google/android/material/timepicker/MaterialTimePicker;->j(Lcom/google/android/material/timepicker/MaterialTimePicker;Landroid/view/View;)V

    return-void

    :pswitch_0
    invoke-static {p0, p1}, Lcom/google/android/material/timepicker/MaterialTimePicker;->i(Lcom/google/android/material/timepicker/MaterialTimePicker;Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
