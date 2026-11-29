.class public final Lfy;
.super Lhy;
.source "MyBoy"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public final synthetic i:I


# direct methods
.method public constructor <init>(Liy;I)V
    .locals 0

    iput p2, p0, Lfy;->i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhy;->g:Ljava/lang/Object;

    const/4 p2, -0x1

    iput p2, p0, Lhy;->d:I

    iget p1, p1, Liy;->p:I

    iput p1, p0, Lhy;->f:I

    invoke-virtual {p0}, Lhy;->e()V

    return-void
.end method


# virtual methods
.method public final next()Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lfy;->i:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lhy;->b()V

    iget v0, p0, Lhy;->c:I

    iget-object v2, p0, Lhy;->g:Ljava/lang/Object;

    check-cast v2, Liy;

    iget v3, v2, Liy;->j:I

    if-ge v0, v3, :cond_0

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lhy;->c:I

    iput v0, p0, Lhy;->d:I

    iget-object v0, v2, Liy;->d:[Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, p0, Lhy;->d:I

    aget-object v1, v0, v1

    invoke-virtual {p0}, Lhy;->e()V

    goto :goto_0

    :cond_0
    invoke-static {}, Lbv;->b()V

    :goto_0
    return-object v1

    :pswitch_0
    invoke-virtual {p0}, Lhy;->b()V

    iget v0, p0, Lhy;->c:I

    iget-object v2, p0, Lhy;->g:Ljava/lang/Object;

    check-cast v2, Liy;

    iget v3, v2, Liy;->j:I

    if-ge v0, v3, :cond_1

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lhy;->c:I

    iput v0, p0, Lhy;->d:I

    iget-object v1, v2, Liy;->c:[Ljava/lang/Object;

    aget-object v1, v1, v0

    invoke-virtual {p0}, Lhy;->e()V

    goto :goto_1

    :cond_1
    invoke-static {}, Lbv;->b()V

    :goto_1
    return-object v1

    :pswitch_1
    invoke-virtual {p0}, Lhy;->b()V

    iget v0, p0, Lhy;->c:I

    iget-object v2, p0, Lhy;->g:Ljava/lang/Object;

    check-cast v2, Liy;

    iget v3, v2, Liy;->j:I

    if-ge v0, v3, :cond_2

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lhy;->c:I

    iput v0, p0, Lhy;->d:I

    new-instance v1, Lgy;

    invoke-direct {v1, v2, v0}, Lgy;-><init>(Liy;I)V

    invoke-virtual {p0}, Lhy;->e()V

    goto :goto_2

    :cond_2
    invoke-static {}, Lbv;->b()V

    :goto_2
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
