.class public final Lw8;
.super Lde0;
.source "MyBoy"


# static fields
.field public static final c:Lw8;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lw8;

    sget-object v1, Lee0;->a:Lee0;

    invoke-direct {v0, v1}, Lde0;-><init>(Lee0;)V

    sput-object v0, Lw8;->c:Lw8;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "BlankSpan"

    return-object p0
.end method
