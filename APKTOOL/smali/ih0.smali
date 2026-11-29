.class public abstract Lih0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:Lx90;

.field public static final b:Lx90;

.field public static final c:Lx90;

.field public static final d:Lx90;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lx90;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lx90;-><init>(Lk3;Z)V

    sput-object v0, Lih0;->a:Lx90;

    new-instance v0, Lx90;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lx90;-><init>(Lk3;Z)V

    sput-object v0, Lih0;->b:Lx90;

    new-instance v0, Lx90;

    sget-object v1, Lk3;->q:Lk3;

    invoke-direct {v0, v1, v2}, Lx90;-><init>(Lk3;Z)V

    sput-object v0, Lih0;->c:Lx90;

    new-instance v0, Lx90;

    invoke-direct {v0, v1, v3}, Lx90;-><init>(Lk3;Z)V

    sput-object v0, Lih0;->d:Lx90;

    return-void
.end method
