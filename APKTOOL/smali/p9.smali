.class public abstract Lp9;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lvu;
.implements Ljava/io/Serializable;


# instance fields
.field public transient c:Lvu;

.field public final d:Ljava/lang/Object;

.field public final f:Ljava/lang/Class;

.field public final g:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp9;->d:Ljava/lang/Object;

    iput-object p2, p0, Lp9;->f:Ljava/lang/Class;

    iput-object p3, p0, Lp9;->g:Ljava/lang/String;

    iput-object p4, p0, Lp9;->i:Ljava/lang/String;

    iput-boolean p5, p0, Lp9;->j:Z

    return-void
.end method


# virtual methods
.method public abstract c()Lvu;
.end method

.method public final d()Lnb;
    .locals 1

    iget-boolean v0, p0, Lp9;->j:Z

    iget-object p0, p0, Lp9;->f:Ljava/lang/Class;

    if-eqz v0, :cond_0

    sget-object v0, La80;->a:Lb80;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lm30;

    invoke-direct {v0, p0}, Lm30;-><init>(Ljava/lang/Class;)V

    return-object v0

    :cond_0
    invoke-static {p0}, La80;->a(Ljava/lang/Class;)Lpb;

    move-result-object p0

    return-object p0
.end method
