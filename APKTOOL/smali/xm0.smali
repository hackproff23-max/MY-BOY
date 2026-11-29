.class public final Lxm0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final d:Lw40;


# instance fields
.field public a:I

.field public b:Lg70;

.field public c:Lg70;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lw40;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Lw40;-><init>(I)V

    sput-object v0, Lxm0;->d:Lw40;

    return-void
.end method

.method public static a()Lxm0;
    .locals 1

    sget-object v0, Lxm0;->d:Lw40;

    invoke-virtual {v0}, Lw40;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lxm0;

    if-nez v0, :cond_0

    new-instance v0, Lxm0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    :cond_0
    return-object v0
.end method
