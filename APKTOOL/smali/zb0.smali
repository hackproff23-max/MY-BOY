.class public final synthetic Lzb0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;
.implements Ln20;


# instance fields
.field public final synthetic c:Lcom/google/android/material/search/SearchView;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/material/search/SearchView;)V
    .locals 0

    iput-object p1, p0, Lzb0;->c:Lcom/google/android/material/search/SearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Lzp0;)Lzp0;
    .locals 0

    iget-object p0, p0, Lzb0;->c:Lcom/google/android/material/search/SearchView;

    invoke-static {p0, p1, p2}, Lcom/google/android/material/search/SearchView;->c(Lcom/google/android/material/search/SearchView;Landroid/view/View;Lzp0;)Lzp0;

    move-result-object p0

    return-object p0
.end method

.method public onApplyWindowInsets(Landroid/view/View;Lzp0;Lcom/google/android/material/internal/ViewUtils$RelativePadding;)Lzp0;
    .locals 0

    iget-object p0, p0, Lzb0;->c:Lcom/google/android/material/search/SearchView;

    invoke-static {p0, p1, p2, p3}, Lcom/google/android/material/search/SearchView;->b(Lcom/google/android/material/search/SearchView;Landroid/view/View;Lzp0;Lcom/google/android/material/internal/ViewUtils$RelativePadding;)Lzp0;

    move-result-object p0

    return-object p0
.end method
