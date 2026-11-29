.class public final Lv7;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public c:I

.field public d:I

.field public f:Z

.field public final synthetic g:I

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lv7;->c:I

    return-void
.end method

.method public constructor <init>(Lb8;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lv7;->g:I

    iput-object p1, p0, Lv7;->i:Ljava/lang/Object;

    iget p1, p1, Lb8;->f:I

    invoke-direct {p0, p1}, Lv7;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lz7;I)V
    .locals 0

    iput p2, p0, Lv7;->g:I

    packed-switch p2, :pswitch_data_0

    iput-object p1, p0, Lv7;->i:Ljava/lang/Object;

    iget p1, p1, Lkd0;->f:I

    invoke-direct {p0, p1}, Lv7;-><init>(I)V

    return-void

    :pswitch_0
    iput-object p1, p0, Lv7;->i:Ljava/lang/Object;

    iget p1, p1, Lkd0;->f:I

    invoke-direct {p0, p1}, Lv7;-><init>(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final hasNext()Z
    .locals 1

    iget v0, p0, Lv7;->d:I

    iget p0, p0, Lv7;->c:I

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final next()Ljava/lang/Object;
    .locals 3

    invoke-virtual {p0}, Lv7;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lv7;->d:I

    iget v1, p0, Lv7;->g:I

    iget-object v2, p0, Lv7;->i:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    check-cast v2, Lb8;

    iget-object v1, v2, Lb8;->d:[Ljava/lang/Object;

    aget-object v0, v1, v0

    goto :goto_0

    :pswitch_0
    check-cast v2, Lz7;

    invoke-virtual {v2, v0}, Lkd0;->i(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :pswitch_1
    check-cast v2, Lz7;

    invoke-virtual {v2, v0}, Lkd0;->f(I)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    iget v1, p0, Lv7;->d:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lv7;->d:I

    iput-boolean v2, p0, Lv7;->f:Z

    return-object v0

    :cond_0
    invoke-static {}, Lbv;->b()V

    const/4 p0, 0x0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 3

    iget-boolean v0, p0, Lv7;->f:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lv7;->d:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lv7;->d:I

    iget v1, p0, Lv7;->g:I

    iget-object v2, p0, Lv7;->i:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    check-cast v2, Lb8;

    invoke-virtual {v2, v0}, Lb8;->a(I)V

    goto :goto_0

    :pswitch_0
    check-cast v2, Lz7;

    invoke-virtual {v2, v0}, Lkd0;->g(I)Ljava/lang/Object;

    goto :goto_0

    :pswitch_1
    check-cast v2, Lz7;

    invoke-virtual {v2, v0}, Lkd0;->g(I)Ljava/lang/Object;

    :goto_0
    iget v0, p0, Lv7;->c:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lv7;->c:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv7;->f:Z

    return-void

    :cond_0
    const-string p0, "Call next() before removing an element."

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
