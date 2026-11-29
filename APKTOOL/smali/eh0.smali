.class public abstract Leh0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public c:J

.field public d:Z


# direct methods
.method public constructor <init>(JZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Leh0;->c:J

    iput-boolean p3, p0, Leh0;->d:Z

    return-void
.end method
