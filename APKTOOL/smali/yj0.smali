.class public final Lyj0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lz7;

.field public final b:Landroid/util/SparseArray;

.field public final c:Lzx;

.field public final d:Lz7;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lz7;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkd0;-><init>(I)V

    iput-object v0, p0, Lyj0;->a:Lz7;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lyj0;->b:Landroid/util/SparseArray;

    new-instance v0, Lzx;

    invoke-direct {v0}, Lzx;-><init>()V

    iput-object v0, p0, Lyj0;->c:Lzx;

    new-instance v0, Lz7;

    invoke-direct {v0, v1}, Lkd0;-><init>(I)V

    iput-object v0, p0, Lyj0;->d:Lz7;

    return-void
.end method
