.class public final Lh4;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements La30;


# instance fields
.field public final synthetic a:Li4;


# direct methods
.method public constructor <init>(Li4;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh4;->a:Li4;

    return-void
.end method


# virtual methods
.method public final a(Lld;)V
    .locals 1

    iget-object p0, p0, Lh4;->a:Li4;

    invoke-virtual {p0}, Li4;->g()Lx4;

    move-result-object p1

    invoke-virtual {p1}, Lx4;->a()V

    invoke-virtual {p0}, Lld;->getSavedStateRegistry()Lhb0;

    move-result-object p0

    const-string v0, "androidx:appcompat"

    invoke-virtual {p0, v0}, Lhb0;->a(Ljava/lang/String;)Landroid/os/Bundle;

    invoke-virtual {p1}, Lx4;->d()V

    return-void
.end method
