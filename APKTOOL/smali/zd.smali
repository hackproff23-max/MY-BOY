.class public final Lzd;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lka0;


# instance fields
.field public final c:Lka0;


# direct methods
.method public constructor <init>(Lka0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzd;->c:Lka0;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0, p1}, Lka0;->a(I)V

    return-void
.end method

.method public final b()V
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0}, Lka0;->b()V

    return-void
.end method

.method public final c(I)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0, p1}, Lka0;->c(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final close()V
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0}, Lka0;->reset()V

    invoke-interface {p0}, Lka0;->b()V

    return-void
.end method

.method public final getColumnCount()I
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0}, Lka0;->getColumnCount()I

    move-result p0

    return p0
.end method

.method public final getColumnName(I)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0, p1}, Lka0;->getColumnName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getLong(I)J
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0, p1}, Lka0;->getLong(I)J

    move-result-wide p0

    return-wide p0
.end method

.method public final isNull(I)Z
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0, p1}, Lka0;->isNull(I)Z

    move-result p0

    return p0
.end method

.method public final l(ILjava/lang/String;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0, p1, p2}, Lka0;->l(ILjava/lang/String;)V

    return-void
.end method

.method public final n()Z
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0}, Lka0;->n()Z

    move-result p0

    return p0
.end method

.method public final q()Z
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0}, Lka0;->q()Z

    move-result p0

    return p0
.end method

.method public final reset()V
    .locals 0

    iget-object p0, p0, Lzd;->c:Lka0;

    invoke-interface {p0}, Lka0;->reset()V

    return-void
.end method
