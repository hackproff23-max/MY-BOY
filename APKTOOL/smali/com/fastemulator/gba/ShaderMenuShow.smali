.class public Lcom/fastemulator/gba/ShaderMenuShow;
.super Ljava/lang/Object;
.source "ShaderMenuShow"

.implements Ljava/lang/Runnable;

.field public final a:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fastemulator/gba/ShaderMenuShow;->a:Landroid/view/View;

    return-void
.end method

.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/ShaderMenuShow;->a:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
