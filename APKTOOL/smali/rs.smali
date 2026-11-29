.class public final Lrs;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lmg;


# static fields
.field public static final c:Lrs;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lrs;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lrs;->c:Lrs;

    return-void
.end method


# virtual methods
.method public final a()Ldg;
    .locals 0

    sget-object p0, Lol;->c:Lol;

    return-object p0
.end method
