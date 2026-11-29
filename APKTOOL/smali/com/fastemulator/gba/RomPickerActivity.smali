.class public Lcom/fastemulator/gba/RomPickerActivity;
.super Li4;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fastemulator/gba/RomPickerActivity$a;
    }
.end annotation


# static fields
.field public static final synthetic g:I


# instance fields
.field public d:Landroid/widget/ListView;

.field public f:Landroid/widget/ArrayAdapter;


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

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "title"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    :cond_0
    new-instance p1, Landroid/widget/ListView;

    invoke-direct {p1, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/fastemulator/gba/RomPickerActivity;->d:Landroid/widget/ListView;

    new-instance v0, Lfb;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lfb;-><init>(Li4;I)V

    invoke-virtual {p1, v0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object p1, p0, Lcom/fastemulator/gba/RomPickerActivity;->d:Landroid/widget/ListView;

    invoke-virtual {p0, p1}, Li4;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/fastemulator/gba/RomPickerActivity;->d:Landroid/widget/ListView;

    new-instance v0, Lbv;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Lbv;-><init>(I)V

    sget-object v2, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1, v0}, Lgm0;->c(Landroid/view/View;Ln20;)V

    invoke-interface {p0}, Lfn0;->getViewModelStore()Len0;

    move-result-object p1

    invoke-interface {p0}, Lbt;->getDefaultViewModelProviderFactory()Ldn0;

    move-result-object v0

    invoke-static {p0}, Lwp0;->a(Lfn0;)Lsg;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ll00;

    invoke-direct {v3, p1, v0, v2}, Ll00;-><init>(Len0;Ldn0;Lsg;)V

    const-class p1, Lcom/fastemulator/gba/RomPickerActivity$a;

    invoke-static {p1}, La80;->a(Ljava/lang/Class;)Lpb;

    move-result-object p1

    invoke-virtual {p1}, Lpb;->b()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, p1, v0}, Ll00;->b(Lpb;Ljava/lang/String;)Lan0;

    move-result-object p1

    check-cast p1, Lcom/fastemulator/gba/RomPickerActivity$a;

    iget-object p1, p1, Lcom/fastemulator/gba/RomPickerActivity$a;->b:Lg10;

    new-instance v0, Le9;

    invoke-direct {v0, p0, v1}, Le9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, p0, v0}, Lex;->d(Luv;Ll20;)V

    return-void

    :cond_1
    const-string p0, "Local and anonymous classes can not be ViewModels"

    invoke-static {p0}, Lbv;->k(Ljava/lang/String;)V

    return-void
.end method
