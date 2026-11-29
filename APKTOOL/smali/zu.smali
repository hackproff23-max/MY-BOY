.class public final Lzu;
.super Lcu;
.source "MyBoy"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final f:Landroid/view/View;

.field public final g:Landroid/util/SparseIntArray;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseIntArray;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v0, p0, Lzu;->g:Landroid/util/SparseIntArray;

    iput-object p1, p0, Lzu;->f:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->L:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcu;->d:Lxl;

    iget-object p0, p0, Lzu;->f:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public final b(Landroid/content/SharedPreferences;)V
    .locals 6

    sget-boolean v0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->L:Z

    if-eqz v0, :cond_2

    sget v0, Lcom/fastemulator/gba/settings/KeyProfilesActivity;->i:I

    const-string v0, "keyProfile"

    const-string v1, "Default"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->m(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->n(Ljava/io/File;)[I

    move-result-object p1

    sget-object v0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->M:[I

    iget-object p0, p0, Lzu;->g:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x1e

    if-ge v2, v3, :cond_1

    aget v3, p1, v2

    if-eqz v3, :cond_0

    aget v4, v0, v2

    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->get(I)I

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {p0, v3, v4}, Landroid/util/SparseIntArray;->put(II)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sput-boolean v1, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->L:Z

    :cond_2
    return-void
.end method

.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    iget-object p1, p0, Lzu;->g:Landroid/util/SparseIntArray;

    invoke-virtual {p1, p2}, Landroid/util/SparseIntArray;->get(I)I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_1

    const/16 p0, 0x52

    if-ne p2, p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-nez p2, :cond_4

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-eqz p2, :cond_3

    if-eq p2, v0, :cond_2

    goto :goto_0

    :cond_2
    iget p2, p0, Lcu;->c:I

    not-int p1, p1

    and-int/2addr p1, p2

    iput p1, p0, Lcu;->c:I

    iget-object p0, p0, Lcu;->d:Lxl;

    invoke-virtual {p0}, Lxl;->b()V

    goto :goto_0

    :cond_3
    iget p2, p0, Lcu;->c:I

    or-int/2addr p1, p2

    iput p1, p0, Lcu;->c:I

    iget-object p0, p0, Lcu;->d:Lxl;

    invoke-virtual {p0}, Lxl;->b()V

    :cond_4
    :goto_0
    return v0
.end method
