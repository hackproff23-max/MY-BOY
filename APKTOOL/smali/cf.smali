.class public final Lcf;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Lbf;


# direct methods
.method public constructor <init>(Lbf;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcf;->a:Lbf;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcf;->a:Lbf;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
