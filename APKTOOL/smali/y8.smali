.class public final Ly8;
.super Lpm;
.source "MyBoy"


# instance fields
.field public final J:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Ljava/lang/Thread;)V
    .locals 0

    invoke-direct {p0}, Lpm;-><init>()V

    iput-object p1, p0, Ly8;->J:Ljava/lang/Thread;

    return-void
.end method


# virtual methods
.method public final D()Ljava/lang/Thread;
    .locals 0

    iget-object p0, p0, Ly8;->J:Ljava/lang/Thread;

    return-object p0
.end method
