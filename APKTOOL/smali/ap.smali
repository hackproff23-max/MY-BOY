.class public final Lap;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lxo;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:I

.field public final c:I

.field public final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lap;->a:Ljava/util/ArrayList;

    iput p2, p0, Lap;->c:I

    iput p3, p0, Lap;->b:I

    iput-object p4, p0, Lap;->d:Ljava/lang/String;

    return-void
.end method
