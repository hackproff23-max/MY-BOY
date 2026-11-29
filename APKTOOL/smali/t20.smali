.class public final Lt20;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:Lt20;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lt20;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lt20;->a:Lt20;

    return-void
.end method


# virtual methods
.method public final a(Lir;Lir;Lgr;Lgr;)Landroid/window/OnBackInvokedCallback;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lir;",
            "Lir;",
            "Lgr;",
            "Lgr;",
            ")",
            "Landroid/window/OnBackInvokedCallback;"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Ls20;

    invoke-direct {p0, p1, p2, p3, p4}, Ls20;-><init>(Lir;Lir;Lgr;Lgr;)V

    return-object p0
.end method
