.class public final Ll6;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public final synthetic c:Lg6;

.field public final synthetic d:Lm6;


# direct methods
.method public constructor <init>(Lm6;Lg6;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll6;->d:Lm6;

    iput-object p2, p0, Ll6;->c:Lg6;

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 1

    iget-object v0, p0, Ll6;->d:Lm6;

    iget-object v0, v0, Lm6;->g0:Lp6;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Ll6;->c:Lg6;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_0
    return-void
.end method
