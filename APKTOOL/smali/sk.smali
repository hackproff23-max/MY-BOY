.class public abstract Lsk;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public a:I

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lsk;->a:I

    iput-object p2, p0, Lsk;->b:Ljava/lang/Object;

    iput-object p3, p0, Lsk;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Luk;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lsk;->a:I

    new-instance v0, Lhh;

    invoke-direct {v0}, Lhh;-><init>()V

    iput-object v0, p0, Lsk;->c:Ljava/lang/Object;

    iput-object p1, p0, Lsk;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public abstract a(Lia0;)V
.end method

.method public abstract b(Lia0;)V
.end method

.method public abstract c(Lia0;)V
.end method

.method public abstract d(Lia0;)V
.end method

.method public abstract e(Lia0;)V
.end method

.method public abstract f(Lia0;)V
.end method

.method public abstract g(Lia0;)Lx90;
.end method
