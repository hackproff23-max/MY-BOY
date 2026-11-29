.class public final La3;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic c:Landroidx/appcompat/app/AlertController$RecycleListView;

.field public final synthetic d:Le3;

.field public final synthetic f:Lb3;


# direct methods
.method public constructor <init>(Lb3;Landroidx/appcompat/app/AlertController$RecycleListView;Le3;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La3;->f:Lb3;

    iput-object p2, p0, La3;->c:Landroidx/appcompat/app/AlertController$RecycleListView;

    iput-object p3, p0, La3;->d:Le3;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    iget-object p1, p0, La3;->f:Lb3;

    iget-object p2, p1, Lb3;->E:[Z

    iget-object p4, p0, La3;->c:Landroidx/appcompat/app/AlertController$RecycleListView;

    if-eqz p2, :cond_0

    invoke-virtual {p4, p3}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    move-result p5

    aput-boolean p5, p2, p3

    :cond_0
    iget-object p1, p1, Lb3;->I:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    iget-object p0, p0, La3;->d:Le3;

    iget-object p0, p0, Le3;->b:Lg3;

    invoke-virtual {p4, p3}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    move-result p2

    invoke-interface {p1, p0, p3, p2}, Landroid/content/DialogInterface$OnMultiChoiceClickListener;->onClick(Landroid/content/DialogInterface;IZ)V

    return-void
.end method
