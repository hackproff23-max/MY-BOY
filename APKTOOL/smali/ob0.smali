.class public abstract Lob0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:[J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lob0;->a:[J

    new-instance v0, Lh10;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lh10;-><init>(I)V

    return-void

    nop

    :array_0
    .array-data 8
        -0x7f7f7f7f7f7f7f01L    # -2.937446524423077E-306
        -0x1
    .end array-data
.end method
