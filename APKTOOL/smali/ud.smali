.class public final synthetic Lud;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lgr;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Lm90;

.field public final synthetic f:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lm90;Ljava/lang/String;I)V
    .locals 0

    iput p3, p0, Lud;->c:I

    iput-object p1, p0, Lud;->d:Lm90;

    iput-object p2, p0, Lud;->f:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lud;->c:I

    iget-object v1, p0, Lud;->f:Ljava/lang/String;

    iget-object p0, p0, Lud;->d:Lm90;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0, v1}, Lm90;->b(Ljava/lang/String;)Lia0;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-virtual {p0, v1}, Lm90;->b(Ljava/lang/String;)Lia0;

    move-result-object p0

    const-string v0, "PRAGMA query_only = 1"

    invoke-static {p0, v0}, Lmk0;->A(Lia0;Ljava/lang/String;)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
