.class public final synthetic Llz;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lsv;


# instance fields
.field public final synthetic c:Lnz;

.field public final synthetic d:Ld00;


# direct methods
.method public synthetic constructor <init>(Lnz;Ld00;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llz;->c:Lnz;

    iput-object p2, p0, Llz;->d:Ld00;

    return-void
.end method


# virtual methods
.method public final d(Luv;Lnv;)V
    .locals 1

    iget-object p1, p0, Llz;->c:Lnz;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lnv;->ON_DESTROY:Lnv;

    if-ne p2, v0, :cond_0

    iget-object p0, p0, Llz;->d:Ld00;

    invoke-virtual {p1, p0}, Lnz;->c(Ld00;)V

    :cond_0
    return-void
.end method
