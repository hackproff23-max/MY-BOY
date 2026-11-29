.class public final Lg2;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lb20;


# static fields
.field public static final a:Lg2;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lg2;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lg2;->a:Lg2;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "Active"

    return-object p0
.end method
