.class public abstract Lpf;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:Lk3;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, Lff;->c:Ljava/util/logging/Logger;

    new-instance v0, Lk3;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lk3;-><init>(I)V

    sput-object v0, Lpf;->a:Lk3;

    return-void
.end method
