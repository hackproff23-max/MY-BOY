.class public final Lz2;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic c:Le3;

.field public final synthetic d:Lb3;


# direct methods
.method public constructor <init>(Lb3;Le3;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz2;->d:Lb3;

    iput-object p2, p0, Lz2;->c:Le3;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    iget-object p1, p0, Lz2;->d:Lb3;

    iget-object p2, p1, Lb3;->w:Landroid/content/DialogInterface$OnClickListener;

    iget-object p0, p0, Lz2;->c:Le3;

    iget-object p4, p0, Le3;->b:Lg3;

    invoke-interface {p2, p4, p3}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    iget-boolean p1, p1, Lb3;->G:Z

    if-nez p1, :cond_0

    iget-object p0, p0, Le3;->b:Lg3;

    invoke-virtual {p0}, Ln5;->dismiss()V

    :cond_0
    return-void
.end method
