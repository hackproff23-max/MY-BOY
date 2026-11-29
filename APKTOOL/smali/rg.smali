.class public final Lrg;
.super Lsg;
.source "MyBoy"


# static fields
.field public static final b:Lrg;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lrg;

    invoke-direct {v0}, Lsg;-><init>()V

    sput-object v0, Lrg;->b:Lrg;

    return-void
.end method
