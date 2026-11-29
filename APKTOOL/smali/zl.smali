.class public final Lzl;
.super Landroid/os/AsyncTask;
.source "MyBoy"


# instance fields
.field public a:Lcom/fastemulator/gba/Console;

.field public final synthetic b:Lcom/fastemulator/gba/EmulatorActivity;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 0

    iput-object p1, p0, Lzl;->b:Lcom/fastemulator/gba/EmulatorActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, [Landroid/net/Uri;

    iget-object p0, p0, Lzl;->b:Lcom/fastemulator/gba/EmulatorActivity;

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    const/4 v2, 0x0

    aget-object p1, p1, v2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-static {v0, p1}, Lv90;->r(Landroid/content/ContentResolver;Landroid/net/Uri;)Lrn;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->p(Lrn;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, -0x1

    invoke-virtual {v1, v3, v0}, Lcom/fastemulator/gba/Link;->c(ILjava/lang/String;)Lcom/fastemulator/gba/Console;

    move-result-object v0

    iget-object p1, p1, Lrn;->c:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/fastemulator/gba/Console;->c(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/EmulatorActivity;->o(Lcom/fastemulator/gba/Console;)V

    iget-object p1, v1, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v1, "autoSave"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xa

    invoke-virtual {p0, v0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->q(Lcom/fastemulator/gba/Console;I)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_1

    :cond_0
    return-object v0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .locals 4

    check-cast p1, Lcom/fastemulator/gba/Console;

    iget-object v0, p0, Lzl;->b:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v1, v0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iget-object v2, v0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object v3, v2, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    if-nez v1, :cond_1

    iget-object p0, p0, Lzl;->a:Lcom/fastemulator/gba/Console;

    iput-object p0, v2, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    :cond_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-nez p1, :cond_2

    const p1, 0x7f1000ee

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    if-nez p0, :cond_4

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_2
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->A(Lcom/fastemulator/gba/Console;)V

    invoke-virtual {v0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->C(Lcom/fastemulator/gba/Console;)V

    iget-boolean p0, v0, Lcom/fastemulator/gba/EmulatorActivity;->j:Z

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    new-instance p0, Ltl;

    const/4 p1, 0x1

    invoke-direct {p0, v0, p1}, Ltl;-><init>(Lcom/fastemulator/gba/EmulatorActivity;I)V

    invoke-static {p0}, Lcom/fastemulator/gba/Console;->setGameSaveListener(Lcom/fastemulator/gba/Console$GameSaveListener;)V

    invoke-virtual {v0}, Lcom/fastemulator/gba/EmulatorActivity;->r()V

    iput-boolean p1, v0, Lcom/fastemulator/gba/EmulatorActivity;->j:Z

    :cond_4
    :goto_0
    iget-object p0, v0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {p0}, Lhm;->c()V

    return-void
.end method

.method public final onPreExecute()V
    .locals 2

    iget-object v0, p0, Lzl;->b:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v1, v0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v1}, Lhm;->b()V

    iget-object v0, v0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v1, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iput-object v1, p0, Lzl;->a:Lcom/fastemulator/gba/Console;

    const/4 p0, 0x0

    iput-object p0, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    return-void
.end method
