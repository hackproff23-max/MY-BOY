.class public final Ld10;
.super Lsg;
.source "MyBoy"


# direct methods
.method public constructor <init>()V
    .locals 1

    sget-object v0, Lrg;->b:Lrg;

    invoke-direct {p0, v0}, Ld10;-><init>(Lsg;)V

    return-void
.end method

.method public constructor <init>(Lsg;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lsg;->a:Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Lsg;-><init>()V

    iget-object p0, p0, Lsg;->a:Ljava/util/LinkedHashMap;

    invoke-interface {p0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method
