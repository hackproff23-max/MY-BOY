.class public final Ljj;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lbo;


# instance fields
.field public final c:Lm90;


# direct methods
.method public constructor <init>(Lm90;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljj;->c:Lm90;

    return-void
.end method


# virtual methods
.method public final a(Leo;Lqf;)Ljava/lang/Object;
    .locals 2

    new-instance v0, Lz70;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Lmk0;->i:Lio;

    iput-object v1, v0, Lz70;->c:Ljava/lang/Object;

    new-instance v1, Lij;

    invoke-direct {v1, p0, v0, p1}, Lij;-><init>(Ljj;Lz70;Leo;)V

    iget-object p0, p0, Ljj;->c:Lm90;

    invoke-virtual {p0, v1, p2}, Lm90;->a(Leo;Lqf;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lng;->c:Lng;

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lzk0;->a:Lzk0;

    return-object p0
.end method
