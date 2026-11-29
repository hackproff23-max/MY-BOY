.class public final synthetic Lcom/google/android/material/search/f;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lik;


# instance fields
.field public final synthetic a:Lcom/google/android/material/search/SearchViewAnimationHelper$ContainedAnimationDelegate;

.field public final synthetic b:Z

.field public final synthetic c:Landroidx/appcompat/widget/Toolbar;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/material/search/SearchViewAnimationHelper$ContainedAnimationDelegate;ZLandroidx/appcompat/widget/Toolbar;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/material/search/f;->a:Lcom/google/android/material/search/SearchViewAnimationHelper$ContainedAnimationDelegate;

    iput-boolean p2, p0, Lcom/google/android/material/search/f;->b:Z

    iput-object p3, p0, Lcom/google/android/material/search/f;->c:Landroidx/appcompat/widget/Toolbar;

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Ljk;ZFF)V
    .locals 7

    iget-boolean v1, p0, Lcom/google/android/material/search/f;->b:Z

    iget-object v2, p0, Lcom/google/android/material/search/f;->c:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, p0, Lcom/google/android/material/search/f;->a:Lcom/google/android/material/search/SearchViewAnimationHelper$ContainedAnimationDelegate;

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-static/range {v0 .. v6}, Lcom/google/android/material/search/SearchViewAnimationHelper$ContainedAnimationDelegate;->b(Lcom/google/android/material/search/SearchViewAnimationHelper$ContainedAnimationDelegate;ZLandroidx/appcompat/widget/Toolbar;Ljk;ZFF)V

    return-void
.end method
