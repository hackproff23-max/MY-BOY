.class public final synthetic Lwl;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:I

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    iput p2, p0, Lwl;->c:I

    iput-object p3, p0, Lwl;->f:Ljava/lang/Object;

    iput p1, p0, Lwl;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lwl;->c:I

    iget v1, p0, Lwl;->d:I

    iget-object p0, p0, Lwl;->f:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lcom/google/android/material/sidesheet/SideSheetBehavior;

    invoke-static {p0, v1}, Lcom/google/android/material/sidesheet/SideSheetBehavior;->b(Lcom/google/android/material/sidesheet/SideSheetBehavior;I)V

    return-void

    :pswitch_0
    check-cast p0, Lu80;

    invoke-virtual {p0, v1}, Lu80;->onFontRetrievalFailed(I)V

    return-void

    :pswitch_1
    check-cast p0, Lcom/google/android/material/button/MaterialButton;

    invoke-static {p0, v1}, Lcom/google/android/material/button/MaterialButton;->d(Lcom/google/android/material/button/MaterialButton;I)V

    return-void

    :pswitch_2
    check-cast p0, Lcom/fastemulator/gba/EmulatorActivity;

    sget v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    const/4 v0, 0x1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
