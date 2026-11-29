.class public final synthetic Lyb0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ln20;


# instance fields
.field public final synthetic c:Landroid/view/ViewGroup$MarginLayoutParams;

.field public final synthetic d:I

.field public final synthetic f:I


# direct methods
.method public synthetic constructor <init>(Landroid/view/ViewGroup$MarginLayoutParams;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lyb0;->c:Landroid/view/ViewGroup$MarginLayoutParams;

    iput p2, p0, Lyb0;->d:I

    iput p3, p0, Lyb0;->f:I

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Lzp0;)Lzp0;
    .locals 2

    iget v0, p0, Lyb0;->d:I

    iget v1, p0, Lyb0;->f:I

    iget-object p0, p0, Lyb0;->c:Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-static {p0, v0, v1, p1, p2}, Lcom/google/android/material/search/SearchView;->l(Landroid/view/ViewGroup$MarginLayoutParams;IILandroid/view/View;Lzp0;)Lzp0;

    move-result-object p0

    return-object p0
.end method
