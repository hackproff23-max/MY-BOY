.class public final Lz40;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lfz;

.field public final b:Lwz;

.field public c:Lf90;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;III)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v3, Lfz;

    invoke-direct {v3, p1}, Lfz;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lz40;->a:Lfz;

    new-instance v0, Lx1;

    const/16 v1, 0x16

    invoke-direct {v0, p0, v1}, Lx1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v0}, Lfz;->setCallback(Ldz;)V

    new-instance v0, Lwz;

    const/4 v6, 0x0

    move-object v4, p1

    move-object v5, p2

    move v1, p4

    move v2, p5

    invoke-direct/range {v0 .. v6}, Lwz;-><init>(IILfz;Landroid/content/Context;Landroid/view/View;Z)V

    iput-object v0, p0, Lz40;->b:Lwz;

    iput p3, v0, Lwz;->g:I

    new-instance p0, Ly40;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p0, v0, Lwz;->k:Landroid/widget/PopupWindow$OnDismissListener;

    return-void
.end method
