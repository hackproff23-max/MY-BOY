.class public final synthetic Ljb0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lsv;


# instance fields
.field public final synthetic c:Lkb0;


# direct methods
.method public synthetic constructor <init>(Lkb0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljb0;->c:Lkb0;

    return-void
.end method


# virtual methods
.method public final d(Luv;Lnv;)V
    .locals 0

    sget-object p1, Lnv;->ON_START:Lnv;

    iget-object p0, p0, Ljb0;->c:Lkb0;

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lkb0;->h:Z

    return-void

    :cond_0
    sget-object p1, Lnv;->ON_STOP:Lnv;

    if-ne p2, p1, :cond_1

    const/4 p1, 0x0

    iput-boolean p1, p0, Lkb0;->h:Z

    :cond_1
    return-void
.end method
