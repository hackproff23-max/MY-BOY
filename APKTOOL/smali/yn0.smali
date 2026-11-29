.class public final Lyn0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lw2;
.implements Lfm;


# instance fields
.field public final a:Lhm;

.field public final b:Lcom/fastemulator/gba/Console;


# direct methods
.method public constructor <init>(Lhm;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lyn0;->a:Lhm;

    iput-object p0, p1, Lhm;->c:Lfm;

    iget-object p1, p1, Lhm;->n:Lcom/fastemulator/gba/Link;

    iget-object p1, p1, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iput-object p1, p0, Lyn0;->b:Lcom/fastemulator/gba/Console;

    return-void
.end method


# virtual methods
.method public final a(II)V
    .locals 3

    xor-int/2addr p2, p1

    const/16 v0, 0x32

    and-int/2addr p2, v0

    if-eqz p2, :cond_5

    and-int/lit8 p2, p1, 0x2

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    move p2, v1

    :goto_0
    and-int/lit8 v2, p1, 0x10

    if-eqz v2, :cond_2

    if-eqz p2, :cond_1

    const/16 v0, 0xc8

    :cond_1
    move v1, v0

    :cond_2
    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_4

    if-eqz p2, :cond_3

    const/16 p1, -0xc8

    :goto_1
    move v1, p1

    goto :goto_2

    :cond_3
    const/16 p1, -0x32

    goto :goto_1

    :cond_4
    :goto_2
    iget-object p0, p0, Lyn0;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/Console;->setGyroValue(I)V

    :cond_5
    return-void
.end method

.method public final destroy()V
    .locals 1

    iget-object p0, p0, Lyn0;->a:Lhm;

    const/4 v0, 0x0

    iput-object v0, p0, Lhm;->c:Lfm;

    return-void
.end method
