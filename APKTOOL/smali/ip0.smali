.class public Lip0;
.super Lhp0;
.source "MyBoy"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lhp0;-><init>()V

    return-void
.end method

.method public constructor <init>(Lzp0;)V
    .locals 0

    invoke-direct {p0, p1}, Lhp0;-><init>(Lzp0;)V

    iget-object p0, p1, Lzp0;->a:Lvp0;

    invoke-virtual {p0}, Lvp0;->r()Z

    return-void
.end method


# virtual methods
.method public c(Lzp0;)V
    .locals 0

    return-void
.end method

.method public d(ILdu;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lhp0;->d(ILdu;)V

    return-void
.end method
