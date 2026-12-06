.class public final Lbm;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field public a:Lm90;

.field public b:Z

.field public c:Ljava/util/Map;

.field public d:Lg80;

.field public e:Landroid/view/SurfaceHolder;

.field public f:I

.field public g:I

.field public final synthetic h:Lcom/fastemulator/gba/EmulatorActivity;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbm;->h:Lcom/fastemulator/gba/EmulatorActivity;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget v0, p0, Lbm;->f:I

    if-eqz v0, :cond_4

    iget v1, p0, Lbm;->g:I

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v2, p0, Lbm;->a:Lm90;

    iget-object v3, p0, Lbm;->h:Lcom/fastemulator/gba/EmulatorActivity;

    iget-boolean v4, v3, Lcom/fastemulator/gba/EmulatorActivity;->N:Z

    invoke-virtual {v2, v0, v1, v4}, Lm90;->z(IIZ)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lbm;->c:Ljava/util/Map;

    iget v1, p0, Lbm;->f:I

    iget v2, p0, Lbm;->g:I

    invoke-static {v0, v1, v2}, Lcom/fastemulator/gba/MbHole;->fix(Ljava/util/Map;II)V

    iget v0, p0, Lbm;->f:I

    iget v1, p0, Lbm;->g:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    iget-object v0, v3, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v1, "stretchToFit"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Lbm;->f:I

    iget v4, p0, Lbm;->g:I

    invoke-direct {v0, v2, v2, v1, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lbm;->c:Ljava/util/Map;

    const-string v1, "video"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    :goto_0
    iget v1, p0, Lbm;->f:I

    iget v4, p0, Lbm;->g:I

    invoke-static {v1, v4, v0, v3}, Lcom/fastemulator/gba/MbHole;->rect(IILandroid/graphics/Rect;Lcom/fastemulator/gba/EmulatorActivity;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v4, p0, Lbm;->f:I

    if-lt v1, v4, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v4, p0, Lbm;->g:I

    if-ge v1, v4, :cond_3

    :cond_2
    const/4 v2, 0x1

    :cond_3
    iput-boolean v2, p0, Lbm;->b:Z

    iget-object v1, v3, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    new-instance v2, Lu4;

    const/4 v3, 0x5

    invoke-direct {v2, v3, p0, v0}, Lu4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Lhm;->d(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lbm;->c:Ljava/util/Map;

    :cond_4
    :goto_1
    return-void
.end method

.method public final surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    iget-object p1, p0, Lbm;->d:Lg80;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iput p3, p0, Lbm;->f:I

    iput p4, p0, Lbm;->g:I

    invoke-virtual {p0}, Lbm;->a()V

    return-void
.end method

.method public final surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 6

    new-instance v0, Lx1;

    const/16 v1, 0x8

    iget-object v2, p0, Lbm;->h:Lcom/fastemulator/gba/EmulatorActivity;

    invoke-direct {v0, v2, v1}, Lx1;-><init>(Landroid/content/Context;I)V

    iget-object v1, v2, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    sget v3, Lcom/fastemulator/gba/settings/LayoutsActivity;->i:I

    const-string v3, "layoutProfile"

    const-string v4, "Default"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lm90;

    const/16 v4, 0x9

    const/4 v5, 0x0

    invoke-direct {v3, v1, v4, v0, v5}, Lm90;-><init>(Ljava/lang/Object;ILjava/lang/Object;Z)V

    iput-object v3, p0, Lbm;->a:Lm90;

    iput-object p1, p0, Lbm;->e:Landroid/view/SurfaceHolder;

    iget-object p1, v2, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    new-instance v0, Lam;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lam;-><init>(Lbm;I)V

    invoke-virtual {p1, v0}, Lhm;->d(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lbm;->e:Landroid/view/SurfaceHolder;

    sget-boolean p1, Lcom/fastemulator/gba/EmulatorActivity;->Y:Z

    if-nez p1, :cond_0

    iget-object p0, p0, Lbm;->d:Lg80;

    instance-of p1, p0, Lls;

    if-eqz p1, :cond_0

    sput-boolean v1, Lcom/fastemulator/gba/EmulatorActivity;->Y:Z

    check-cast p0, Lls;

    iget-boolean p0, p0, Lls;->i:Z

    if-eqz p0, :cond_0

    const p0, 0x7f10017e

    invoke-virtual {v2, p0}, Lcom/fastemulator/gba/EmulatorActivity;->E(I)V

    :cond_0
    return-void
.end method

.method public final surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 2

    iget-object p1, p0, Lbm;->d:Lg80;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lbm;->h:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object p1, p1, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    new-instance v0, Lam;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lam;-><init>(Lbm;I)V

    invoke-virtual {p1, v0}, Lhm;->d(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lbm;->d:Lg80;

    iput-object p1, p0, Lbm;->a:Lm90;

    iput v1, p0, Lbm;->f:I

    iput v1, p0, Lbm;->g:I

    return-void
.end method
