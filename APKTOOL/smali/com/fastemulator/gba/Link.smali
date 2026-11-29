.class public final Lcom/fastemulator/gba/Link;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static c:Lcom/fastemulator/gba/Link;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:Lcom/fastemulator/gba/Console;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "gba"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    return-void
.end method

.method public static native allocateBuffer(I)Ljava/nio/ByteBuffer;
.end method

.method public static native deallocateBuffer(Ljava/nio/ByteBuffer;)V
.end method

.method private native nativeCloseConsole(Lcom/fastemulator/gba/Console;)V
.end method

.method private native nativeOpenConsole(Ljava/lang/String;I)J
.end method

.method public static native patch(Ljava/nio/ByteBuffer;I[B)I
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object v0, p0, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/fastemulator/gba/Console;

    iget-object v4, v3, Lcom/fastemulator/gba/Console;->d:Ll90;

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lcom/fastemulator/gba/Console;->clearCheats()V

    iget-object v4, v4, Ll90;->a:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    invoke-direct {p0, v3}, Lcom/fastemulator/gba/Link;->nativeCloseConsole(Lcom/fastemulator/gba/Console;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final b(Lcom/fastemulator/gba/Console;)V
    .locals 1

    iget-object v0, p0, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p1, Lcom/fastemulator/gba/Console;->d:Ll90;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/fastemulator/gba/Console;->clearCheats()V

    iget-object v0, v0, Ll90;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    invoke-direct {p0, p1}, Lcom/fastemulator/gba/Link;->nativeCloseConsole(Lcom/fastemulator/gba/Console;)V

    return-void
.end method

.method public final c(ILjava/lang/String;)Lcom/fastemulator/gba/Console;
    .locals 2

    invoke-direct {p0, p2, p1}, Lcom/fastemulator/gba/Link;->nativeOpenConsole(Ljava/lang/String;I)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/fastemulator/gba/Console;

    invoke-direct {v0, p1, p2, p0}, Lcom/fastemulator/gba/Console;-><init>(JLcom/fastemulator/gba/Link;)V

    return-object v0
.end method

.method public native loadBios([B)V
.end method

.method public native loadRom(Ljava/nio/ByteBuffer;I)Ljava/lang/String;
.end method

.method public native runFrame(Z)V
.end method

.method public native unloadRom(Ljava/lang/String;)V
.end method
