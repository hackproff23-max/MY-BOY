.class public final synthetic Ll30;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:Lcom/google/android/material/overflow/OverflowLinearLayout;

.field public final synthetic d:Lz40;

.field public final synthetic f:I


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/material/overflow/OverflowLinearLayout;Lz40;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll30;->c:Lcom/google/android/material/overflow/OverflowLinearLayout;

    iput-object p2, p0, Ll30;->d:Lz40;

    iput p3, p0, Ll30;->f:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ll30;->d:Lz40;

    iget v1, p0, Ll30;->f:I

    iget-object p0, p0, Ll30;->c:Lcom/google/android/material/overflow/OverflowLinearLayout;

    invoke-static {p0, v0, v1, p1}, Lcom/google/android/material/overflow/OverflowLinearLayout;->b(Lcom/google/android/material/overflow/OverflowLinearLayout;Lz40;ILandroid/view/View;)V

    return-void
.end method
