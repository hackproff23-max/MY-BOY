.class public final Ltw;
.super Landroid/database/DataSetObserver;
.source "MyBoy"


# instance fields
.field public final synthetic a:Lww;


# direct methods
.method public constructor <init>(Lww;)V
    .locals 0

    iput-object p1, p0, Ltw;->a:Lww;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChanged()V
    .locals 1

    iget-object p0, p0, Ltw;->a:Lww;

    iget-object v0, p0, Lww;->Y:Lz5;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lww;->show()V

    :cond_0
    return-void
.end method

.method public final onInvalidated()V
    .locals 0

    iget-object p0, p0, Ltw;->a:Lww;

    invoke-virtual {p0}, Lww;->dismiss()V

    return-void
.end method
