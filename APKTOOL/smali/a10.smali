.class public final La10;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# instance fields
.field public final synthetic a:Lb10;


# direct methods
.method public constructor <init>(Lb10;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La10;->a:Lb10;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;IZ)V
    .locals 1

    iget-object p0, p0, La10;->a:Lb10;

    iget-object p1, p0, Lb10;->q:Ljava/util/HashSet;

    iget-boolean v0, p0, Lb10;->I:Z

    if-eqz p3, :cond_0

    iget-object p3, p0, Lb10;->K:[Ljava/lang/CharSequence;

    aget-object p2, p3, p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    or-int/2addr p1, v0

    iput-boolean p1, p0, Lb10;->I:Z

    return-void

    :cond_0
    iget-object p3, p0, Lb10;->K:[Ljava/lang/CharSequence;

    aget-object p2, p3, p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result p1

    or-int/2addr p1, v0

    iput-boolean p1, p0, Lb10;->I:Z

    return-void
.end method
