.class public final Lsi0;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lx1;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lx1;

    const/16 v1, 0xd

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lx1;-><init>(BI)V

    iput-object v0, p0, Lsi0;->a:Lx1;

    return-void
.end method
