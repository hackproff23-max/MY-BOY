.class public final Lao0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lw2;
.implements Lfm;


# instance fields
.field public final a:Lhm;

.field public final b:Lcom/fastemulator/gba/Console;

.field public c:I


# direct methods
.method public constructor <init>(Lhm;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lao0;->a:Lhm;

    iput-object p0, p1, Lhm;->c:Lfm;

    iget-object p1, p1, Lhm;->n:Lcom/fastemulator/gba/Link;

    iget-object p1, p1, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iput-object p1, p0, Lao0;->b:Lcom/fastemulator/gba/Console;

    return-void
.end method


# virtual methods
.method public final a(II)V
    .locals 1

    xor-int/2addr p2, p1

    and-int/2addr p2, p1

    and-int/lit8 v0, p2, 0x30

    if-eqz v0, :cond_3

    and-int/lit16 p1, p1, 0x200

    if-eqz p1, :cond_3

    iget p1, p0, Lao0;->c:I

    and-int/lit8 p2, p2, 0x20

    if-eqz p2, :cond_0

    add-int/lit8 p2, p1, -0x1

    goto :goto_0

    :cond_0
    add-int/lit8 p2, p1, 0x1

    :goto_0
    if-gez p2, :cond_1

    const/4 p2, 0x0

    :cond_1
    const/16 v0, 0xa

    if-le p2, v0, :cond_2

    move p2, v0

    :cond_2
    if-eq p1, p2, :cond_3

    iput p2, p0, Lao0;->c:I

    sget-object p1, Lzd0;->e:[I

    aget p1, p1, p2

    iget-object p0, p0, Lao0;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/Console;->setSolarValue(I)V

    :cond_3
    return-void
.end method

.method public final destroy()V
    .locals 1

    iget-object p0, p0, Lao0;->a:Lhm;

    const/4 v0, 0x0

    iput-object v0, p0, Lhm;->c:Lfm;

    return-void
.end method
