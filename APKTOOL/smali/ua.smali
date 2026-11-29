.class public final Lua;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lue;

.field public b:Lue;

.field public c:Lue;

.field public d:Lue;

.field public e:Lue;

.field public f:Lue;

.field public g:Lue;

.field public h:Ljava/util/ArrayList;

.field public i:I

.field public j:I

.field public k:F

.field public final l:I

.field public final m:Z

.field public n:Z

.field public o:Z

.field public p:Z

.field public q:Z


# direct methods
.method public constructor <init>(Lue;IZ)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lua;->k:F

    iput-object p1, p0, Lua;->a:Lue;

    iput p2, p0, Lua;->l:I

    iput-boolean p3, p0, Lua;->m:Z

    return-void
.end method
