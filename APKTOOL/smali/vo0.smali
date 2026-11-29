.class public abstract Lvo0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final DISPATCH_MODE_CONTINUE_ON_SUBTREE:I = 0x1

.field public static final DISPATCH_MODE_STOP:I


# instance fields
.field mDispachedInsets:Lzp0;

.field private final mDispatchMode:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lvo0;->mDispatchMode:I

    return-void
.end method


# virtual methods
.method public final getDispatchMode()I
    .locals 0

    iget p0, p0, Lvo0;->mDispatchMode:I

    return p0
.end method

.method public abstract onEnd(Lcp0;)V
.end method

.method public abstract onPrepare(Lcp0;)V
.end method

.method public abstract onProgress(Lzp0;Ljava/util/List;)Lzp0;
.end method

.method public abstract onStart(Lcp0;Luo0;)Luo0;
.end method
