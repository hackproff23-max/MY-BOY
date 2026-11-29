.class public final Ln90;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln90;->a:Ljava/lang/String;

    iput-object p2, p0, Ln90;->b:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ln90;->a:Ljava/lang/String;

    return-object p0
.end method
