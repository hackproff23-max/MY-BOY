.class public final synthetic Lcom/google/android/material/search/c;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/google/android/material/search/SearchBarAnimationHelper;

.field public final synthetic d:Lcom/google/android/material/search/SearchBar;

.field public final synthetic f:Landroid/view/View;

.field public final synthetic g:Lcom/google/android/material/appbar/AppBarLayout;

.field public final synthetic i:Z


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/material/search/SearchBarAnimationHelper;Lcom/google/android/material/search/SearchBar;Landroid/view/View;Lcom/google/android/material/appbar/AppBarLayout;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/material/search/c;->c:Lcom/google/android/material/search/SearchBarAnimationHelper;

    iput-object p2, p0, Lcom/google/android/material/search/c;->d:Lcom/google/android/material/search/SearchBar;

    iput-object p3, p0, Lcom/google/android/material/search/c;->f:Landroid/view/View;

    iput-object p4, p0, Lcom/google/android/material/search/c;->g:Lcom/google/android/material/appbar/AppBarLayout;

    iput-boolean p5, p0, Lcom/google/android/material/search/c;->i:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/google/android/material/search/c;->g:Lcom/google/android/material/appbar/AppBarLayout;

    iget-boolean v1, p0, Lcom/google/android/material/search/c;->i:Z

    iget-object v2, p0, Lcom/google/android/material/search/c;->c:Lcom/google/android/material/search/SearchBarAnimationHelper;

    iget-object v3, p0, Lcom/google/android/material/search/c;->d:Lcom/google/android/material/search/SearchBar;

    iget-object p0, p0, Lcom/google/android/material/search/c;->f:Landroid/view/View;

    invoke-static {v2, v3, p0, v0, v1}, Lcom/google/android/material/search/SearchBarAnimationHelper;->b(Lcom/google/android/material/search/SearchBarAnimationHelper;Lcom/google/android/material/search/SearchBar;Landroid/view/View;Lcom/google/android/material/appbar/AppBarLayout;Z)V

    return-void
.end method
