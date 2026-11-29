.class public final Lae;
.super Lcy;
.source "MyBoy"


# instance fields
.field public final synthetic a:Lbe;


# direct methods
.method public constructor <init>(Lbe;)V
    .locals 0

    iput-object p1, p0, Lae;->a:Lbe;

    const/16 p1, 0x19

    invoke-direct {p0, p1}, Lcy;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lae;->a:Lbe;

    iget-object p0, p0, Lbe;->c:Lia0;

    invoke-interface {p0, p1}, Lia0;->s(Ljava/lang/String;)Lka0;

    move-result-object p0

    return-object p0
.end method

.method public final entryRemoved(ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Ljava/lang/String;

    check-cast p3, Lka0;

    check-cast p4, Lka0;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p3}, Ljava/lang/AutoCloseable;->close()V

    invoke-super {p0, p1, p2, p3, p4}, Lcy;->entryRemoved(ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
