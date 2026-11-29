.class public Lcom/fastemulator/gba/settings/KeyMappingsActivity;
.super Li4;
.source "MyBoy"


# static fields
.field public static final synthetic d:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Li4;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 4

    invoke-super {p0, p1}, Landroidx/fragment/app/t;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c0037

    invoke-virtual {p0, v0}, Li4;->setContentView(I)V

    const v0, 0x7f090118

    invoke-virtual {p0, v0}, Li4;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lq;

    const/16 v3, 0x1d

    invoke-direct {v2, v3}, Lq;-><init>(I)V

    sget-object v3, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1, v2}, Lgm0;->c(Landroid/view/View;Ln20;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "profile-name"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    if-nez p1, :cond_2

    new-instance p1, Landroid/os/Bundle;

    const/4 v3, 0x1

    invoke-direct {p1, v3}, Landroid/os/Bundle;-><init>(I)V

    invoke-virtual {p1, v2, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroidx/fragment/app/a;

    invoke-direct {v1, p0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/y;)V

    iput-boolean v3, v1, Leq;->r:Z

    iget-object p0, v1, Leq;->a:Lsp;

    if-eqz p0, :cond_1

    iget-object v2, v1, Leq;->b:Ljava/lang/ClassLoader;

    if-eqz v2, :cond_0

    const-class v2, Lcom/fastemulator/gba/settings/KeyMappingsFragment;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lsp;->a(Ljava/lang/String;)Landroidx/fragment/app/o;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroidx/fragment/app/o;->setArguments(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    invoke-virtual {v1, v0, p0, p1, v3}, Landroidx/fragment/app/a;->c(ILandroidx/fragment/app/o;Ljava/lang/String;I)V

    invoke-virtual {v1}, Landroidx/fragment/app/a;->g()I

    return-void

    :cond_0
    const-string p0, "The FragmentManager must be attached to itshost to create a Fragment"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p0, "Creating a Fragment requires that this FragmentTransaction was built with FragmentManager.beginTransaction()"

    invoke-static {p0}, Lbv;->s(Ljava/lang/String;)V

    :cond_2
    return-void
.end method
