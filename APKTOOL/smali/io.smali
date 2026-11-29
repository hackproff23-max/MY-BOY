.class public final Lio;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lfl;


# static fields
.field public static final f:Lio;

.field public static final g:Lio;

.field public static final i:Lio;

.field public static final j:Lio;

.field public static final o:Lio;

.field public static final p:Lio;


# instance fields
.field public final synthetic c:I

.field public final d:Ljava/lang/String;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, Lio;

    const-string v1, "VERTICAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio;->f:Lio;

    new-instance v0, Lio;

    const-string v1, "HORIZONTAL"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio;->g:Lio;

    new-instance v0, Lio;

    const-string v1, "FLAT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio;->i:Lio;

    new-instance v0, Lio;

    const-string v1, "HALF_OPENED"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio;->j:Lio;

    new-instance v0, Lio;

    const-string v1, "FOLD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio;->o:Lio;

    new-instance v0, Lio;

    const-string v1, "HINGE"

    invoke-direct {v0, v1, v2}, Lio;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio;->p:Lio;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;I)V
    .locals 0

    iput p2, p0, Lio;->c:I

    iput-object p1, p0, Lio;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Ljava/lang/CharSequence;IILvk0;)Z
    .locals 0

    invoke-interface {p1, p2, p3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    iget-object p0, p0, Lio;->d:Ljava/lang/String;

    invoke-static {p1, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    iget p0, p4, Lvk0;->c:I

    and-int/lit8 p0, p0, 0x3

    or-int/lit8 p0, p0, 0x4

    iput p0, p4, Lvk0;->c:I

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public getResult()Ljava/lang/Object;
    .locals 0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lio;->c:I

    iget-object v1, p0, Lio;->d:Ljava/lang/String;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "<"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x3e

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
