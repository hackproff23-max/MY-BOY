.class public abstract Lxa0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:Lvg0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lvg0;

    sget-object v1, Lwa0;->d:Lwa0;

    invoke-direct {v0, v1}, Lvg0;-><init>(Lgr;)V

    sput-object v0, Lxa0;->a:Lvg0;

    return-void
.end method

.method public static a()Landroidx/window/extensions/layout/WindowLayoutComponent;
    .locals 1

    sget-object v0, Lxa0;->a:Lvg0;

    invoke-virtual {v0}, Lvg0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/window/extensions/layout/WindowLayoutComponent;

    return-object v0
.end method
