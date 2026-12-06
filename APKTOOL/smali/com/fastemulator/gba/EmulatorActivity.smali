.class public Lcom/fastemulator/gba/EmulatorActivity;
.super Landroidx/fragment/app/t;
.source "MyBoy"

# interfaces
.implements Lgz;
.implements Ltg0;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fastemulator/gba/EmulatorActivity$c;,
        Lcom/fastemulator/gba/EmulatorActivity$e;,
        Lcom/fastemulator/gba/EmulatorActivity$b;,
        Lcom/fastemulator/gba/EmulatorActivity$a;,
        Lcom/fastemulator/gba/EmulatorActivity$d;
    }
.end annotation


# static fields
.field public static X:I

.field public static Y:Z

.field public static Z:Z

.field public static a0:Z


# instance fields
.field public final I:Ljava/util/HashMap;

.field public final J:Ljava/util/ArrayList;

.field public K:Lzu;

.field public L:Lel0;

.field public M:Lnc0;

.field public N:Z

.field public O:Ly10;

.field public P:Landroid/app/ProgressDialog;

.field public final Q:Lh5;

.field public final R:Lc3;

.field public final S:Lxl;

.field public final T:Lbm;

.field public final U:Lyl;

.field public final V:Lo2;

.field public final W:Lo2;

.field public final c:Lcom/fastemulator/gba/Link;

.field public d:Lhm;

.field public f:Landroid/media/AudioTrack;

.field public g:Landroid/view/SurfaceView;

.field public i:Landroid/content/SharedPreferences;

.field public j:Z

.field public o:Z

.field public p:Z

.field public q:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Landroidx/fragment/app/t;-><init>()V

    sget-object v0, Lcom/fastemulator/gba/Link;->c:Lcom/fastemulator/gba/Link;

    if-nez v0, :cond_0

    new-instance v0, Lcom/fastemulator/gba/Link;

    invoke-direct {v0}, Lcom/fastemulator/gba/Link;-><init>()V

    sput-object v0, Lcom/fastemulator/gba/Link;->c:Lcom/fastemulator/gba/Link;

    :cond_0
    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->I:Ljava/util/HashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->J:Ljava/util/ArrayList;

    new-instance v0, Lh5;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lh5;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->Q:Lh5;

    new-instance v0, Lc3;

    invoke-direct {v0, p0}, Lc3;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->R:Lc3;

    new-instance v0, Lxl;

    invoke-direct {v0, p0}, Lxl;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->S:Lxl;

    new-instance v0, Lbm;

    invoke-direct {v0, p0}, Lbm;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->T:Lbm;

    new-instance v0, Lyl;

    invoke-direct {v0, p0}, Lyl;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->U:Lyl;

    new-instance v0, Ln2;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Ln2;-><init>(I)V

    new-instance v3, Ltl;

    invoke-direct {v3, p0, v2}, Ltl;-><init>(Lcom/fastemulator/gba/EmulatorActivity;I)V

    invoke-virtual {p0, v0, v3}, Lld;->registerForActivityResult(Lm2;Ll2;)Lo2;

    move-result-object v0

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->V:Lo2;

    new-instance v0, Ln2;

    invoke-direct {v0, v2}, Ln2;-><init>(I)V

    new-instance v2, Ltl;

    invoke-direct {v2, p0, v1}, Ltl;-><init>(Lcom/fastemulator/gba/EmulatorActivity;I)V

    invoke-virtual {p0, v0, v2}, Lld;->registerForActivityResult(Lm2;Ll2;)Lo2;

    move-result-object v0

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->W:Lo2;

    return-void
.end method

.method public static l(Landroid/content/SharedPreferences;)Landroid/media/AudioTrack;
    .locals 9

    const-string v0, "soundFrequency"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move v4, v0

    goto :goto_1

    :catch_0
    :cond_0
    const v0, 0xac44

    goto :goto_0

    :goto_1
    const/4 v0, 0x3

    const/4 v2, 0x2

    invoke-static {v4, v0, v2}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v0

    const/16 v2, 0x2274

    if-ge v2, v0, :cond_1

    move v7, v0

    goto :goto_2

    :cond_1
    move v7, v2

    :goto_2
    new-instance v2, Landroid/media/AudioTrack;

    const/4 v6, 0x2

    const/4 v8, 0x1

    const/4 v3, 0x3

    const/4 v5, 0x3

    invoke-direct/range {v2 .. v8}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    invoke-virtual {v2}, Landroid/media/AudioTrack;->getState()I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_2

    return-object v1

    :cond_2
    const-string v0, "soundVolume"

    const/16 v1, 0x64

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    invoke-virtual {v2, p0}, Landroid/media/AudioTrack;->setVolume(F)I

    return-object v2
.end method


# virtual methods
.method public final A(Lcom/fastemulator/gba/Console;)V
    .locals 5

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v1, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-ne v1, p1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v1, v2}, Lcom/fastemulator/gba/Console;->setKeys(I)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/fastemulator/gba/Console;->setScreenBuffer(Ljava/nio/Buffer;)V

    invoke-virtual {v1, v2}, Lcom/fastemulator/gba/Console;->enableSound(Z)V

    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->I:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lw2;

    invoke-interface {v4}, Lw2;->destroy()V

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    :cond_2
    iput-object p1, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-eqz p1, :cond_5

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    :cond_3
    invoke-virtual {p1, v2}, Lcom/fastemulator/gba/Console;->enableSound(Z)V

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/media/AudioTrack;->flush()V

    :cond_4
    iget-object p1, p1, Lcom/fastemulator/gba/Console;->a:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    invoke-virtual {p0, v1, v0}, Lcom/fastemulator/gba/EmulatorActivity;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    :goto_2
    return-void
.end method

.method public final B(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->p:Z

    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {p1}, Lhm;->b()V

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->G()V

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {p0}, Lhm;->c()V

    return-void
.end method

.method public final C(Lcom/fastemulator/gba/Console;)V
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v0, v0, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-lez p1, :cond_0

    const/4 v0, 0x1

    add-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const p1, 0x7f100079

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method public final D(Landroidx/fragment/app/i;)V
    .locals 1

    invoke-virtual {p0}, Landroidx/fragment/app/t;->getSupportFragmentManager()Landroidx/fragment/app/y;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/i;->show(Landroidx/fragment/app/y;Ljava/lang/String;)V

    return-void
.end method

.method public final E(I)V
    .locals 1

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p0, 0x1040014

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const v0, 0x1080027

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const p1, 0x104000a

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public final F()V
    .locals 7

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v1, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object v1, v1, Lcom/fastemulator/gba/Console;->d:Ll90;

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v2, "enableCheats"

    const/4 v3, 0x1

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iget-object v2, v1, Ll90;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    iget-object v4, v1, Ll90;->a:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v5, 0x0

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    if-eq p0, v3, :cond_2

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, v5

    :goto_1
    if-ge v3, v2, :cond_1

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v3, v3, 0x1

    check-cast v6, Lcom/fastemulator/gba/Console;

    invoke-virtual {v6}, Lcom/fastemulator/gba/Console;->clearCheats()V

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    if-eqz p0, :cond_2

    iget-object p0, v0, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_2
    if-ge v5, v0, :cond_2

    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v5, v5, 0x1

    check-cast v2, Lcom/fastemulator/gba/Console;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v2}, Ll90;->B(Lcom/fastemulator/gba/Console;)V

    goto :goto_2

    :cond_2
    return-void
.end method

.method public final G()V
    .locals 3

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v1, "fastForwardSpeed"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iget-boolean p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->p:Z

    if-eqz p0, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    const/high16 p0, 0x41000000    # 8.0f

    goto :goto_0

    :cond_1
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_0
    iput p0, v1, Lhm;->i:F

    return-void
.end method

.method public final a()V
    .locals 9

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v1, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    iget-boolean v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->j:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ltl;

    invoke-direct {v0, p0, v2}, Ltl;-><init>(Lcom/fastemulator/gba/EmulatorActivity;I)V

    invoke-static {v0}, Lcom/fastemulator/gba/Console;->setGameSaveListener(Lcom/fastemulator/gba/Console$GameSaveListener;)V

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->r()V

    iput-boolean v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->j:Z

    return-void

    :cond_1
    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v3, "useBios"

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v5, "biosUri"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_8

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    :try_start_0
    invoke-static {v5, v1}, Lv90;->r(Landroid/content/ContentResolver;Landroid/net/Uri;)Lrn;

    move-result-object v1

    new-instance v6, Lq;

    const/16 v7, 0x14

    invoke-direct {v6, v7}, Lq;-><init>(I)V

    invoke-static {v5, v1, v6}, Lv90;->G(Landroid/content/ContentResolver;Lrn;Lq;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v5, 0x4000

    :try_start_1
    new-array v6, v5, [B

    move v7, v4

    :goto_1
    if-ge v7, v5, :cond_4

    rsub-int v8, v7, 0x4000

    invoke-virtual {v1, v6, v7, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-gtz v8, :cond_3

    goto :goto_2

    :cond_3
    add-int/2addr v7, v8

    goto :goto_1

    :catchall_0
    move-exception v5

    goto :goto_4

    :cond_4
    :goto_2
    if-ne v7, v5, :cond_6

    if-eqz v1, :cond_5

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catch_0
    move-exception v1

    goto :goto_6

    :cond_5
    :goto_3
    move-object v3, v6

    goto :goto_7

    :cond_6
    :try_start_3
    new-instance v5, Ljava/io/IOException;

    invoke-direct {v5}, Ljava/io/IOException;-><init>()V

    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_4
    if-eqz v1, :cond_7

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-virtual {v5, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_5
    throw v5
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :goto_6
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_7
    if-nez v3, :cond_8

    const v1, 0x7f1000ec

    invoke-static {p0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cond_8
    invoke-virtual {v0, v3}, Lcom/fastemulator/gba/Link;->loadBios([B)V

    new-instance v0, Lzl;

    invoke-direct {v0, p0}, Lzl;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    new-array v1, v2, [Landroid/net/Uri;

    aput-object p0, v1, v4

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public final b(I)V
    .locals 11
    const v0, 0x7f0901f0

    if-ne p1, v0, :sm_not

    new-instance v1, Lcom/fastemulator/gba/ShaderMenu;

    invoke-direct {v1, p0}, Lcom/fastemulator/gba/ShaderMenu;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void

    :sm_not

    const v0, 0x7f090149

    if-ne p1, v0, :cond_0

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/fastemulator/gba/settings/EmulatorSettings;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_0
    const v0, 0x7f090143

    const-string v1, "confirmOnClose"

    const/4 v2, 0x1

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/fastemulator/gba/EmulatorActivity$c;

    invoke-direct {p1}, Lcom/fastemulator/gba/EmulatorActivity$c;-><init>()V

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->D(Landroidx/fragment/app/i;)V

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->v()V

    return-void

    :cond_2
    const v0, 0x7f090140

    const-string v3, "romName"

    const-class v4, Lcom/fastemulator/gba/SaveSlotsActivity;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    if-ne p1, v0, :cond_5

    iget-object p1, v6, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object p1, p1, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    sget-object v0, Lcom/fastemulator/gba/SaveSlotsActivity;->g:[I

    const-string v0, "save"

    invoke-static {v0}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sget-object v1, Lcom/fastemulator/gba/SaveSlotsActivity;->g:[I

    move v6, v5

    :goto_0
    const/16 v7, 0x10

    if-ge v6, v7, :cond_4

    aget v7, v1, v6

    invoke-static {v0, p1, v7}, Lcom/fastemulator/gba/SaveSlotsActivity;->a(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_3

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_4
    const p1, 0x7f1001a0

    invoke-static {p0, p1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_5
    const v0, 0x7f090147

    const/4 v7, 0x2

    if-ne p1, v0, :cond_6

    iget-object p1, v6, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object p1, p1, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "saveMode"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1, v7}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_6
    const v0, 0x7f09013c

    if-ne p1, v0, :cond_7

    iget-boolean p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->p:Z

    xor-int/2addr p1, v2

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->B(Z)V

    return-void

    :cond_7
    const v0, 0x7f090136

    if-ne p1, v0, :cond_8

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/fastemulator/gba/CheatsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_8
    const v0, 0x7f090148

    if-ne p1, v0, :cond_9

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->w()V

    return-void

    :cond_9
    const v0, 0x7f09013f

    if-ne p1, v0, :cond_a

    invoke-static {v0}, Lhz;->i(I)Lhz;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->D(Landroidx/fragment/app/i;)V

    return-void

    :cond_a
    const v0, 0x7f09014d

    const/4 v3, 0x3

    const/4 v4, 0x4

    const/4 v8, 0x0

    if-ne p1, v0, :cond_f

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->h()Z

    move-result p1

    if-nez p1, :cond_b

    goto/16 :goto_6

    :cond_b
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    if-nez p1, :cond_c

    goto :goto_3

    :cond_c
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result p1

    if-nez p1, :cond_d

    goto :goto_3

    :cond_d
    int-to-byte v0, p1

    shr-int/lit8 v1, p1, 0x8

    int-to-byte v1, v1

    shr-int/lit8 v6, p1, 0x10

    int-to-byte v6, v6

    shr-int/lit8 p1, p1, 0x18

    int-to-byte p1, p1

    :try_start_0
    new-array v4, v4, [B

    aput-byte v0, v4, v5

    aput-byte v1, v4, v2

    aput-byte v6, v4, v7

    aput-byte p1, v4, v3

    invoke-static {v4}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p1
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-object p1, v8

    :goto_1
    :try_start_1
    new-instance v0, Ljava/net/ServerSocket;

    const/16 v1, 0x18e6

    invoke-direct {v0, v1, v2, p1}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :goto_2
    move-object v8, v0

    goto :goto_3

    :catch_1
    :try_start_2
    new-instance v0, Ljava/net/ServerSocket;

    invoke-direct {v0, v5, v2, p1}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    :goto_3
    if-nez v8, :cond_e

    const p1, 0x7f1001e6

    invoke-static {p0, p1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_6

    :cond_e
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->m()Ly10;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    iput-boolean v2, p1, Ly10;->g:Z

    new-instance v0, Lv10;

    invoke-direct {v0, p1, v8}, Lv10;-><init>(Ly10;Ljava/net/ServerSocket;)V

    invoke-virtual {p1, v0}, Ly10;->d(Lw10;)V

    const p1, 0x7f1001e7

    invoke-virtual {p0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v8}, Ljava/net/ServerSocket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v3, v7, [Ljava/lang/Object;

    aput-object v0, v3, v5

    aput-object v1, v3, v2

    const v0, 0x7f1001e8

    invoke-virtual {p0, v0, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/fastemulator/gba/EmulatorActivity;->n(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/app/ProgressDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    goto/16 :goto_6

    :cond_f
    const v0, 0x7f09014c

    if-ne p1, v0, :cond_10

    new-instance p1, Lcom/fastemulator/gba/EmulatorActivity$e;

    invoke-direct {p1}, Lcom/fastemulator/gba/EmulatorActivity$e;-><init>()V

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->D(Landroidx/fragment/app/i;)V

    return-void

    :cond_10
    const v0, 0x7f090135

    const/16 v9, 0x1f

    const-string v10, "android.permission.BLUETOOTH_CONNECT"

    if-ne p1, v0, :cond_13

    const-string p1, "android.permission.BLUETOOTH_ADVERTISE"

    filled-new-array {v10, p1}, [Ljava/lang/String;

    move-result-object p1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v9, :cond_12

    :goto_4
    if-ge v5, v7, :cond_12

    aget-object v0, p1, v5

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_11

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->W:Lo2;

    invoke-virtual {p0, p1}, Lo2;->a(Ljava/lang/Object;)V

    return-void

    :cond_11
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_12
    invoke-virtual {p0, v4}, Lcom/fastemulator/gba/EmulatorActivity;->i(I)Z

    move-result p1

    if-eqz p1, :cond_1c

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->s()V

    return-void

    :cond_13
    const v0, 0x7f090134

    if-ne p1, v0, :cond_16

    const-string p1, "android.permission.BLUETOOTH_SCAN"

    filled-new-array {v10, p1}, [Ljava/lang/String;

    move-result-object p1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v9, :cond_15

    :goto_5
    if-ge v5, v7, :cond_15

    aget-object v0, p1, v5

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_14

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->V:Lo2;

    invoke-virtual {p0, p1}, Lo2;->a(Ljava/lang/Object;)V

    return-void

    :cond_14
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_15
    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->i(I)Z

    move-result p1

    if-eqz p1, :cond_1c

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/fastemulator/gba/BluetoothDeviceListActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x6

    invoke-virtual {p0, p1, v0}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_16
    const v0, 0x7f09013e

    const/high16 v4, 0x1040000

    if-ne p1, v0, :cond_17

    new-instance p1, Landroid/widget/ArrayAdapter;

    const v0, 0x1090011

    iget-object v1, v6, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-direct {p1, p0, v0, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1000ed

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lul;

    invoke-direct {v1, p0, v7}, Lul;-><init>(Lcom/fastemulator/gba/EmulatorActivity;I)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lul;

    invoke-direct {v0, p0, v3}, Lul;-><init>(Lcom/fastemulator/gba/EmulatorActivity;I)V

    const p0, 0x7f100024

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v4, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_17
    const v0, 0x7f09013d

    if-ne p1, v0, :cond_18

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->t()V

    return-void

    :cond_18
    const v0, 0x7f09014a

    if-ne p1, v0, :cond_19

    new-instance p1, Landroid/widget/ArrayAdapter;

    const v0, 0x1090012

    iget-object v1, v6, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-direct {p1, p0, v0, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1001c6

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, v6, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    iget-object v3, v6, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    new-instance v3, Lul;

    invoke-direct {v3, p0, v2}, Lul;-><init>(Lcom/fastemulator/gba/EmulatorActivity;I)V

    invoke-virtual {v0, p1, v1, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v4, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_19
    const v0, 0x7f090137

    if-ne p1, v0, :cond_1b

    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1a

    new-instance p1, Lcom/fastemulator/gba/EmulatorActivity$b;

    invoke-direct {p1}, Lcom/fastemulator/gba/EmulatorActivity$b;-><init>()V

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->D(Landroidx/fragment/app/i;)V

    return-void

    :cond_1a
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->j()V

    return-void

    :cond_1b
    const v0, 0x7f090138

    if-ne p1, v0, :cond_1c

    new-instance p1, Lcom/fastemulator/gba/EmulatorActivity$a;

    invoke-direct {p1}, Lcom/fastemulator/gba/EmulatorActivity$a;-><init>()V

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->D(Landroidx/fragment/app/i;)V

    :cond_1c
    :goto_6
    return-void
.end method

.method public final c(Lhz;I)V
    .locals 5

    const v0, 0x7f09013f

    if-ne p2, v0, :cond_0

    const p0, 0x7f09014d

    const p2, 0x7f1001e7

    invoke-virtual {p1, p0, p2}, Lhz;->h(II)V

    const p0, 0x7f09014c

    const p2, 0x7f1001e5

    invoke-virtual {p1, p0, p2}, Lhz;->h(II)V

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    if-eqz p0, :cond_8

    const p0, 0x7f090135

    const p2, 0x7f100033

    invoke-virtual {p1, p0, p2}, Lhz;->h(II)V

    const p0, 0x7f090134

    const p2, 0x7f100032

    invoke-virtual {p1, p0, p2}, Lhz;->h(II)V

    return-void

    :cond_0
    iget-object p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object p2, p2, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-le p2, v2, :cond_2

    const v3, 0x7f09014a

    const v4, 0x7f1001c6

    invoke-virtual {p1, v3, v4}, Lhz;->h(II)V

    :cond_2
    const v3, 0x7f090140

    const v4, 0x7f1000ef

    invoke-virtual {p1, v3, v4}, Lhz;->h(II)V

    const v3, 0x7f090147

    const v4, 0x7f100199

    invoke-virtual {p1, v3, v4}, Lhz;->h(II)V

    if-nez v1, :cond_4

    iget-boolean v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->p:Z

    if-eqz v3, :cond_3

    const v3, 0x7f100177

    goto :goto_1

    :cond_3
    const v3, 0x7f10009d

    :goto_1
    const v4, 0x7f09013c

    invoke-virtual {p1, v4, v3}, Lhz;->h(II)V

    const v3, 0x7f090136

    const v4, 0x7f100054

    invoke-virtual {p1, v3, v4}, Lhz;->h(II)V

    :cond_4
    const v3, 0x7f090149

    const v4, 0x7f1001b0

    invoke-virtual {p1, v3, v4}, Lhz;->h(II)V

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->h()Z

    move-result p0

    if-eqz p0, :cond_5

    const p0, 0x7f1000eb

    invoke-virtual {p1, v0, p0}, Lhz;->h(II)V

    :cond_5
    const/4 p0, 0x4

    if-ge p2, p0, :cond_6

    if-nez v1, :cond_6

    const p0, 0x7f09013e

    const v0, 0x7f1000ea

    invoke-virtual {p1, p0, v0}, Lhz;->h(II)V

    :cond_6
    const p0, 0x7f0901f0

    const v0, 0x7f1001b1

    invoke-virtual {p1, p0, v0}, Lhz;->h(II)V

    const p0, 0x7f090148

    const v0, 0x7f1001a6

    invoke-virtual {p1, p0, v0}, Lhz;->h(II)V

    const p0, 0x7f090143

    const v0, 0x7f100194

    invoke-virtual {p1, p0, v0}, Lhz;->h(II)V

    if-eqz v1, :cond_7

    const p0, 0x7f09013d

    const v0, 0x7f1000e4

    invoke-virtual {p1, p0, v0}, Lhz;->h(II)V

    :cond_7
    const p0, 0x7f090137

    const v0, 0x7f10005c

    invoke-virtual {p1, p0, v0}, Lhz;->h(II)V

    if-le p2, v2, :cond_8

    const p0, 0x7f090138

    const p2, 0x7f10005d

    invoke-virtual {p1, p0, p2}, Lhz;->h(II)V

    :cond_8
    return-void
.end method

.method public final g(Lcu;)V
    .locals 1

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->S:Lxl;

    iput-object v0, p1, Lcu;->d:Lxl;

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->J:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final h()Z
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v0, v0, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    if-nez p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final i(I)Z
    .locals 3

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, p1}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    return v1
.end method

.method public final j()V
    .locals 3

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v1, v0, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    iget-object v1, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/fastemulator/gba/EmulatorActivity;->A(Lcom/fastemulator/gba/Console;)V

    invoke-virtual {v0, v1}, Lcom/fastemulator/gba/Link;->b(Lcom/fastemulator/gba/Console;)V

    iget-object v0, v0, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fastemulator/gba/Console;

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/EmulatorActivity;->A(Lcom/fastemulator/gba/Console;)V

    return-void
.end method

.method public final k(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 7

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->I:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lw2;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lw2;->destroy()V

    move-object v1, v2

    :cond_0
    const-string v3, "rumble"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x5

    const/4 v5, 0x1

    if-eqz v3, :cond_1

    const-string v2, "enableRumble"

    invoke-interface {p1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v2, "vibrator"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Vibrator;

    invoke-virtual {v2}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result v3

    if-eqz v3, :cond_8

    new-instance v1, Lea0;

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-direct {v1, v2, p0}, Lea0;-><init>(Landroid/os/Vibrator;Lhm;)V

    goto/16 :goto_0

    :cond_1
    const-string v3, "gyro"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v6, "sensor"

    if-eqz v3, :cond_4

    invoke-virtual {p0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/SensorManager;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    new-instance v2, Lws;

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-direct {v2, v1, p0}, Lws;-><init>(Landroid/hardware/SensorManager;Lhm;)V

    move-object v1, v2

    goto/16 :goto_0

    :cond_2
    sget-boolean v1, Lcom/fastemulator/gba/EmulatorActivity;->Z:Z

    if-nez v1, :cond_3

    sput-boolean v5, Lcom/fastemulator/gba/EmulatorActivity;->Z:Z

    const v1, 0x7f1000ab

    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/EmulatorActivity;->E(I)V

    :cond_3
    new-instance v1, Lyn0;

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-direct {v1, p0}, Lyn0;-><init>(Lhm;)V

    goto :goto_0

    :cond_4
    const-string v3, "tilt"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {p0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/SensorManager;

    invoke-virtual {v2, v5}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_5

    new-instance v1, Lvh0;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-direct {v1, v2, v3, p0}, Lvh0;-><init>(Landroid/hardware/SensorManager;Landroid/view/WindowManager;Lhm;)V

    goto :goto_0

    :cond_5
    const v2, 0x7f1001d9

    invoke-virtual {p0, v2}, Lcom/fastemulator/gba/EmulatorActivity;->E(I)V

    goto :goto_0

    :cond_6
    const-string v3, "solar"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    const-string v3, "solarEmulation"

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "light_sensor"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {p0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/SensorManager;

    invoke-virtual {v2, v4}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_7

    new-instance v1, Lzd0;

    iget-object v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-direct {v1, v2, v3}, Lzd0;-><init>(Landroid/hardware/SensorManager;Lhm;)V

    :cond_7
    if-nez v1, :cond_8

    new-instance v1, Lao0;

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-direct {v1, v2}, Lao0;-><init>(Lhm;)V

    sget-boolean v2, Lcom/fastemulator/gba/EmulatorActivity;->a0:Z

    if-nez v2, :cond_8

    sput-boolean v5, Lcom/fastemulator/gba/EmulatorActivity;->a0:Z

    const v2, 0x7f1001be

    invoke-virtual {p0, v2}, Lcom/fastemulator/gba/EmulatorActivity;->E(I)V

    :cond_8
    :goto_0
    if-eqz v1, :cond_9

    invoke-virtual {v0, p2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    instance-of p0, v1, Lw00;

    if-eqz p0, :cond_9

    check-cast v1, Lw00;

    const-string p0, "gyroSensitivity"

    invoke-interface {p1, p0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-interface {v1, p0}, Lw00;->a(I)V

    :cond_9
    return-void
.end method

.method public final m()Ly10;
    .locals 2

    new-instance v0, Ly10;

    invoke-static {p0}, Lcom/fastemulator/gba/db/RomDatabase;->k(Landroid/content/ContextWrapper;)Lcom/fastemulator/gba/db/RomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fastemulator/gba/db/RomDatabase;->l()Ll90;

    move-result-object v1

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->R:Lc3;

    invoke-direct {v0, p0, v1}, Ly10;-><init>(Lc3;Ll90;)V

    return-object v0
.end method

.method public final n(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/app/ProgressDialog;
    .locals 2

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->P:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->P:Landroid/app/ProgressDialog;

    :cond_0
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->P:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x1040000

    invoke-virtual {p0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    new-instance p2, Lul;

    invoke-direct {p2, p0, v1}, Lul;-><init>(Lcom/fastemulator/gba/EmulatorActivity;I)V

    const/4 p0, -0x2

    invoke-virtual {v0, p0, p1, p2}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-object v0
.end method

.method public final o(Lcom/fastemulator/gba/Console;)V
    .locals 6

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/fastemulator/gba/Console;->b(Landroid/content/res/AssetManager;)V

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v1, "enableCheats"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/fastemulator/gba/Console;->d:Ll90;

    iget-object v3, v1, Ll90;->a:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, p1}, Ll90;->B(Lcom/fastemulator/gba/Console;)V

    :cond_0
    const-string v1, "cpuCore"

    const-string v3, "auto"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v1, v4}, Lcom/fastemulator/gba/Console;->setOption(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "saveType"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "forceSaveType"

    invoke-virtual {p1, v3, v1}, Lcom/fastemulator/gba/Console;->setOption(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x2

    const-string v3, "smcCheck"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    add-int/lit8 v1, v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v3, v1}, Lcom/fastemulator/gba/Console;->setOption(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "speedHack"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "false"

    const-string v5, "true"

    if-eqz v3, :cond_1

    move-object v3, v5

    goto :goto_0

    :cond_1
    move-object v3, v4

    :goto_0
    invoke-virtual {p1, v1, v3}, Lcom/fastemulator/gba/Console;->setOption(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "enableMosaic"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    move-object v4, v5

    :cond_2
    invoke-virtual {p1, v1, v4}, Lcom/fastemulator/gba/Console;->setOption(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v0, "bootBios"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/fastemulator/gba/Console;->reset(Z)V

    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/t;->onActivityResult(IILandroid/content/Intent;)V

    const-string v0, "saveSlot"

    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    const/4 v2, 0x0

    const/4 v3, -0x1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    if-ne p2, v3, :cond_1

    const-string p1, "device_address"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->h()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->m()Ly10;

    move-result-object p2

    iput-object p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    :try_start_0
    iput-boolean v2, p2, Ly10;->g:Z

    new-instance p3, Lu10;

    invoke-direct {p3, p2, p1}, Lu10;-><init>(Ly10;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ly10;->d(Lw10;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const p1, 0x7f100032

    invoke-virtual {p0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    const p2, 0x7f10005b

    invoke-virtual {p0, p2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/fastemulator/gba/EmulatorActivity;->n(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/app/ProgressDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    :catch_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    return-void

    :pswitch_1
    if-ne p2, v3, :cond_1

    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/fastemulator/gba/BluetoothDeviceListActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 p2, 0x6

    invoke-virtual {p0, p1, p2}, Lld;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :pswitch_2
    if-ne p2, v3, :cond_1

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->s()V

    return-void

    :pswitch_3
    if-ne p2, v3, :cond_1

    new-instance p1, Lzl;

    invoke-direct {p1, p0}, Lzl;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    const/4 p2, 0x1

    new-array p2, p2, [Landroid/net/Uri;

    aput-object p0, p2, v2

    invoke-virtual {p1, p2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void

    :pswitch_4
    if-ne p2, v3, :cond_1

    iget-object p1, v1, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {p3, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/fastemulator/gba/EmulatorActivity;->z(Lcom/fastemulator/gba/Console;I)V

    return-void

    :pswitch_5
    if-ne p2, v3, :cond_1

    iget-object p1, v1, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {p3, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/fastemulator/gba/EmulatorActivity;->q(Lcom/fastemulator/gba/Console;I)V

    :cond_1
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    invoke-super {p0, p1}, Lld;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget v0, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p1, Landroid/content/res/Configuration;->navigationHidden:I

    if-ne p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iget-boolean p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->N:Z

    if-eq p1, v1, :cond_2

    iput-boolean v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->N:Z

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->T:Lbm;

    invoke-virtual {p0}, Lbm;->a()V

    :cond_2
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 8

    sget v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    invoke-super {p0, p1}, Landroidx/fragment/app/t;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.intent.action.VIEW"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->U:Lyl;

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v3, v2, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    sget v3, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    if-le v3, v1, :cond_2

    iget-object v3, v2, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v6, v4

    :goto_0
    if-ge v6, v5, :cond_1

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lcom/fastemulator/gba/Console;

    invoke-virtual {v7}, Lcom/fastemulator/gba/Console;->saveBattery()V

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    iput-object v3, v2, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {v2}, Lcom/fastemulator/gba/Link;->a()V

    :cond_2
    iget-object v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    if-nez v3, :cond_3

    new-instance v3, Lhm;

    invoke-direct {v3, v2}, Lhm;-><init>(Lcom/fastemulator/gba/Link;)V

    iput-object v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    :cond_3
    if-eqz p1, :cond_4

    const-string v3, "inFastForward"

    invoke-virtual {p1, v3, v4}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->p:Z

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->G()V

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget v3, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    if-ne v3, v1, :cond_5

    :goto_1
    move p1, v1

    goto :goto_2

    :cond_5
    iget p1, p1, Landroid/content/res/Configuration;->navigationHidden:I

    if-ne p1, v1, :cond_6

    goto :goto_1

    :cond_6
    move p1, v4

    :goto_2
    iput-boolean p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->N:Z

    const p1, 0x7f0c0032

    invoke-virtual {p0, p1}, Lld;->setContentView(I)V

    const p1, 0x7f09008a

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v3, Lq;

    const/16 v5, 0x11

    invoke-direct {v3, v5}, Lq;-><init>(I)V

    sget-object v5, Lpm0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1, v3}, Lgm0;->c(Landroid/view/View;Ln20;)V

    const p1, 0x7f0900c4

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/SurfaceView;

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v3

    iget-object v5, p0, Lcom/fastemulator/gba/EmulatorActivity;->T:Lbm;

    invoke-interface {v3, v5}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setKeepScreenOn(Z)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    new-instance p1, Lzu;

    iget-object v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    invoke-direct {p1, v3}, Lzu;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->K:Lzu;

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->g(Lcu;)V

    const-string p1, "enableVKeypad"

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_7

    new-instance p1, Lel0;

    iget-object v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    invoke-direct {p1, v3}, Lel0;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->L:Lel0;

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->g(Lcu;)V

    :cond_7
    const-string p1, "useSensor"

    const-string v3, "none"

    invoke-interface {v0, p1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    new-instance p1, Lnc0;

    invoke-direct {p1, p0}, Lnc0;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->M:Lnc0;

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->g(Lcu;)V

    :cond_8
    :try_start_0
    new-instance p1, Lp00;

    invoke-direct {p1, p0}, Lp00;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->g(Lcu;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Cannot create MOGA controller: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "myboy"

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->r()V

    iget-object p1, v2, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-nez p1, :cond_9

    const-string p1, "enableSyncNew"

    invoke-interface {v0, p1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "syncOnStart"

    invoke-interface {v0, p1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_9

    new-instance p1, Lug0;

    invoke-direct {p1}, Lug0;-><init>()V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "downloadOnly"

    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/o;->setArguments(Landroid/os/Bundle;)V

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->D(Landroidx/fragment/app/i;)V

    goto :goto_4

    :cond_9
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->a()V

    :goto_4
    return-void

    :cond_a
    :goto_5
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public final onDestroy()V
    .locals 4

    sget v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    invoke-super {p0}, Landroidx/fragment/app/t;->onDestroy()V

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->J:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcu;

    invoke-virtual {v3}, Lcu;->a()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->t()V

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->T:Lbm;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-virtual {v1, v0}, Lbm;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    :cond_1
    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    monitor-enter v0

    const/4 v2, 0x4

    :try_start_0
    iput v2, v0, Lhm;->p:I

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, v0, Lhm;->w:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    iput-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    goto :goto_2

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    iput-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_4

    sget v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    if-nez v0, :cond_4

    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/EmulatorActivity;->A(Lcom/fastemulator/gba/Console;)V

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    invoke-virtual {v0}, Lcom/fastemulator/gba/Link;->a()V

    :cond_4
    invoke-static {v1}, Lcom/fastemulator/gba/Console;->setGameSaveListener(Lcom/fastemulator/gba/Console$GameSaveListener;)V

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->T:Lbm;

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    :cond_5
    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_6

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->U:Lyl;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    :cond_6
    return-void
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/16 v0, 0x1b

    if-eq p1, v0, :cond_4

    const/16 v0, 0x54

    if-eq p1, v0, :cond_4

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_0
    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->L:Lel0;

    if-eqz p1, :cond_1

    iget-boolean p1, p1, Lel0;->J:Z

    if-nez p1, :cond_4

    :cond_1
    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->K:Lzu;

    iget-object p2, p1, Lzu;->g:Landroid/util/SparseIntArray;

    invoke-virtual {p2}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    :cond_2
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_3

    invoke-virtual {p2, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    const/high16 v2, 0x100000

    and-int/2addr v1, v2

    if-eqz v1, :cond_2

    invoke-virtual {p2, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result p2

    const/16 v0, 0x52

    if-ne p2, v0, :cond_4

    iget-object p1, p1, Lzu;->f:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->openOptionsMenu()V

    :cond_4
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final onNewIntent(Landroid/content/Intent;)V
    .locals 3

    invoke-super {p0, p1}, Lld;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v1, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/EmulatorActivity;->A(Lcom/fastemulator/gba/Console;)V

    invoke-virtual {v0}, Lcom/fastemulator/gba/Link;->a()V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    new-instance v0, Lzl;

    invoke-direct {v0, p0}, Lzl;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Landroid/net/Uri;

    const/4 v1, 0x0

    aput-object p0, p1, v1

    invoke-virtual {v0, p1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_2
    :goto_0
    return-void
.end method

.method public final onPause()V
    .locals 3

    invoke-super {p0}, Landroidx/fragment/app/t;->onPause()V

    invoke-static {}, Lcom/fastemulator/gba/HdAuto;->stop()V

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iget-boolean v1, v0, Lhm;->o:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iput-boolean v2, v0, Lhm;->o:Z

    invoke-virtual {v0}, Lhm;->b()V

    iget-object v0, v0, Lhm;->b:Lgm;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lgm;->onStop()V

    :cond_0
    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->J:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    check-cast v1, Lcu;

    invoke-virtual {v1}, Lcu;->e()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final onResume()V
    .locals 4

    invoke-super {p0}, Landroidx/fragment/app/t;->onResume()V

    invoke-static {p0}, Lcom/fastemulator/gba/HdAuto;->start(Lcom/fastemulator/gba/EmulatorActivity;)V

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->J:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcu;

    invoke-virtual {v3}, Lcu;->d()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iget-boolean v0, p0, Lhm;->o:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lhm;->o:Z

    iget-object v0, p0, Lhm;->b:Lgm;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lgm;->onStart()V

    :cond_1
    invoke-virtual {p0}, Lhm;->c()V

    :cond_2
    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Lld;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "inFastForward"

    iget-boolean p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->p:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public final onStart()V
    .locals 4

    invoke-super {p0}, Landroidx/fragment/app/t;->onStart()V

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->J:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcu;

    invoke-virtual {v3, v0}, Lcu;->b(Landroid/content/SharedPreferences;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onStop()V
    .locals 7

    invoke-super {p0}, Landroidx/fragment/app/t;->onStop()V

    sget v0, Lcom/fastemulator/gba/EmulatorActivity;->X:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    iget-object v0, v2, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_0

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lcom/fastemulator/gba/Console;

    invoke-virtual {v6}, Lcom/fastemulator/gba/Console;->saveBattery()V

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/fastemulator/gba/Link;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v3, :cond_1

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v3, "autoSave"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lcom/fastemulator/gba/EmulatorActivity;->z(Lcom/fastemulator/gba/Console;I)V

    :cond_1
    return-void
.end method

.method public final onTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/high16 v1, 0x42700000    # 60.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lhm;->j:I

    mul-float/2addr p1, v1

    float-to-int p1, p1

    iput p1, p0, Lhm;->k:I

    const/4 p0, 0x1

    return p0
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 5

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    iget-boolean v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->o:Z

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v4, "fullScreenImmersive"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v0

    :goto_0
    invoke-static {v2, v3}, Lv90;->R(Landroid/view/View;Z)V

    :cond_1
    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    if-eqz p0, :cond_4

    iget-boolean v2, p0, Lhm;->o:Z

    if-eqz p1, :cond_3

    if-nez v2, :cond_4

    iput-boolean v1, p0, Lhm;->o:Z

    iget-object p1, p0, Lhm;->b:Lgm;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lgm;->onStart()V

    :cond_2
    invoke-virtual {p0}, Lhm;->c()V

    return-void

    :cond_3
    if-eqz v2, :cond_4

    iput-boolean v0, p0, Lhm;->o:Z

    invoke-virtual {p0}, Lhm;->b()V

    iget-object p0, p0, Lhm;->b:Lgm;

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lgm;->onStop()V

    :cond_4
    return-void
.end method

.method public final openOptionsMenu()V
    .locals 1

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v0, v0, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {v0}, Lhm;->b()V

    const/4 v0, 0x0

    invoke-static {v0}, Lhz;->i(I)Lhz;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/EmulatorActivity;->D(Landroidx/fragment/app/i;)V

    :cond_0
    return-void
.end method

.method public final p(Lrn;)Ljava/lang/String;
    .locals 8

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Lq;

    const/16 v2, 0x15

    invoke-direct {v1, v2}, Lq;-><init>(I)V

    invoke-static {v0, p1, v1}, Lv90;->G(Landroid/content/ContentResolver;Lrn;Lq;)Ljava/io/InputStream;

    move-result-object v0

    const/high16 v1, 0x2000000

    :try_start_0
    invoke-static {v1}, Lcom/fastemulator/gba/Link;->allocateBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x1000

    :try_start_1
    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual {v1}, Ljava/nio/Buffer;->capacity()I

    move-result v5

    if-ge v4, v5, :cond_1

    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_1

    add-int v6, v4, v5

    invoke-virtual {v1}, Ljava/nio/Buffer;->capacity()I

    move-result v7

    if-le v6, v7, :cond_0

    invoke-virtual {v1}, Ljava/nio/Buffer;->capacity()I

    move-result v5

    sub-int/2addr v5, v4

    goto :goto_1

    :catchall_0
    move-exception p0

    goto/16 :goto_6

    :catch_0
    move-exception p0

    goto/16 :goto_5

    :cond_0
    :goto_1
    invoke-virtual {v1, v2, v3, v5}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/2addr v4, v5

    goto :goto_0

    :cond_1
    :try_start_2
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_2
    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v2, "autoIPS"

    const/4 v5, 0x1

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    if-eq v0, v2, :cond_6

    invoke-static {p0}, Lcom/fastemulator/gba/db/RomDatabase;->k(Landroid/content/ContextWrapper;)Lcom/fastemulator/gba/db/RomDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fastemulator/gba/db/RomDatabase;->m()Lm90;

    move-result-object v0

    iget-object p1, p1, Lrn;->c:Ljava/lang/String;

    const/16 v2, 0x2e

    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-ltz v2, :cond_3

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_3
    iget-object v0, v0, Lm90;->d:Ljava/lang/Object;

    check-cast v0, Lcom/fastemulator/gba/db/RomDatabase_Impl;

    new-instance v2, Li90;

    invoke-direct {v2, p1, v5}, Li90;-><init>(Ljava/lang/String;I)V

    invoke-static {v0, v5, v3, v2}, Lv90;->H(Lt90;ZZLir;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ln90;

    if-eqz p1, :cond_6

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p1, p1, Ln90;->b:Landroid/net/Uri;

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_1

    :try_start_4
    invoke-static {p1}, Lcom/google/android/gms/common/util/IOUtils;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object v0

    invoke-static {v1, v4, v0}, Lcom/fastemulator/gba/Link;->patch(Ljava/nio/ByteBuffer;I[B)I

    move-result v0

    const-string v2, "myboy"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Patch ROM: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-lez v0, :cond_4

    move v4, v0

    :cond_4
    if-eqz p1, :cond_6

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_4

    :catch_1
    move-exception p1

    goto :goto_3

    :catch_2
    move-exception p1

    goto :goto_3

    :catchall_1
    move-exception v0

    if-eqz p1, :cond_5

    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    :try_start_7
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw v0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_7} :catch_1

    :goto_3
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_6
    :goto_4
    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    invoke-virtual {p0, v1, v4}, Lcom/fastemulator/gba/Link;->loadRom(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :goto_5
    :try_start_8
    invoke-static {v1}, Lcom/fastemulator/gba/Link;->deallocateBuffer(Ljava/nio/ByteBuffer;)V

    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :goto_6
    if-eqz v0, :cond_7

    :try_start_9
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_7
    throw p0
.end method

.method public final q(Lcom/fastemulator/gba/Console;I)V
    .locals 2

    iget-object v0, p1, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    sget-object v1, Lcom/fastemulator/gba/SaveSlotsActivity;->g:[I

    const-string v1, "save"

    invoke-static {v1}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/fastemulator/gba/SaveSlotsActivity;->a(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {v0}, Lhm;->b()V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/fastemulator/gba/Console;->loadState(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    if-eqz p2, :cond_0

    :try_start_0
    invoke-virtual {p1}, Lcom/fastemulator/gba/Console;->saveStateToMemory()[B

    move-result-object p1

    array-length v0, p1

    add-int/lit8 v0, v0, 0x4

    const/4 v1, 0x6

    invoke-static {v1, v0}, Ly10;->a(SI)Ljava/nio/ByteBuffer;

    move-result-object v0

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object p2, p2, Ly10;->f:Lx10;

    invoke-virtual {p2, p1}, Lx10;->b(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/media/AudioTrack;->flush()V

    goto :goto_1

    :cond_1
    const/4 p1, -0x5

    if-eq p2, p1, :cond_4

    const/4 p1, -0x4

    if-eq p2, p1, :cond_3

    const/4 p1, -0x3

    if-eq p2, p1, :cond_2

    const p1, 0x7f10019c

    goto :goto_0

    :cond_2
    const p1, 0x7f10019f

    goto :goto_0

    :cond_3
    const p1, 0x7f10019d

    goto :goto_0

    :cond_4
    const p1, 0x7f10019e

    :goto_0
    new-instance p2, Lwl;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0, p0}, Lwl;-><init>(IILjava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_5
    :goto_1
    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {p0}, Lhm;->c()V

    :cond_6
    return-void
.end method

.method public final r()V
    .locals 5

    const-string v0, "enableSound"

    const-string v1, "fastForwardTrigger"

    const-string v2, "maxFrameSkips"

    const-string v3, "fullScreenMode"

    const-string v4, "screenOrientation"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x5

    if-ge v3, v4, :cond_0

    aget-object v4, v0, v3

    invoke-virtual {p0, v1, v4}, Lcom/fastemulator/gba/EmulatorActivity;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    iget-boolean v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->o:Z

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v1, "fullScreenImmersive"

    const/4 v3, 0x1

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    move v2, v3

    :cond_1
    invoke-static {v0, v2}, Lv90;->R(Landroid/view/View;Z)V

    return-void
.end method

.method public final s()V
    .locals 4

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->h()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->m()Ly10;

    move-result-object v0

    iput-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    iput-boolean v1, v0, Ly10;->g:Z

    new-instance v1, Lv10;

    invoke-direct {v1, v0}, Lv10;-><init>(Ly10;)V

    invoke-virtual {v0, v1}, Ly10;->d(Lw10;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const v0, 0x7f100033

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    const v1, 0x7f1001af

    invoke-virtual {p0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/fastemulator/gba/EmulatorActivity;->n(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/app/ProgressDialog;

    move-result-object v0

    const v1, 0x7f100108

    invoke-virtual {p0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v3, -0x3

    invoke-virtual {v0, v3, v1, v2}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.bluetooth.adapter.action.SCAN_MODE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->Q:Lh5;

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    new-instance v1, Lvl;

    invoke-direct {v1, p0}, Lvl;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lc9;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lc9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :catch_0
    iput-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    return-void
.end method

.method public final t()V
    .locals 4

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->P:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iput-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->P:Landroid/app/ProgressDialog;

    :cond_1
    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    iget-object v2, v0, Ly10;->d:Lw10;

    if-eqz v2, :cond_4

    const/4 v3, 0x1

    iput-boolean v3, v0, Ly10;->h:Z

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    iget-object v2, v0, Ly10;->d:Lw10;

    invoke-virtual {v2}, Lw10;->a()V

    :try_start_0
    iget-object v2, v0, Ly10;->d:Lw10;

    invoke-virtual {v2}, Ljava/lang/Thread;->join()V

    iput-object v1, v0, Ly10;->d:Lw10;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v2, v0, Ly10;->f:Lx10;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    :try_start_1
    iget-object v2, v0, Ly10;->f:Lx10;

    invoke-virtual {v2}, Ljava/lang/Thread;->join()V

    iput-object v1, v0, Ly10;->f:Lx10;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_2
    iget-object v2, v0, Ly10;->c:Lcom/fastemulator/gba/Console;

    if-eqz v2, :cond_3

    iget-object v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    invoke-virtual {v3, v2}, Lcom/fastemulator/gba/Link;->b(Lcom/fastemulator/gba/Console;)V

    iput-object v1, v0, Ly10;->c:Lcom/fastemulator/gba/Console;

    :cond_3
    iput-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iput-object v1, v0, Lhm;->r:Ly10;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lhm;->s:Z

    const/4 v1, 0x5

    iput v1, v0, Lhm;->t:I

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->F()V

    return-void

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public final u(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 9

    const-string v0, "maxFrameSkips"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lhm;->h:I

    return-void

    :cond_0
    const-string v0, "enableSound"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v3, -0x80000000

    const/4 v4, 0x3

    iget-object v5, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v2, :cond_5

    invoke-interface {p1, p2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    if-nez v0, :cond_1

    invoke-static {p1}, Lcom/fastemulator/gba/EmulatorActivity;->l(Landroid/content/SharedPreferences;)Landroid/media/AudioTrack;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    goto :goto_0

    :cond_1
    if-nez p2, :cond_2

    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/media/AudioTrack;->release()V

    iput-object v6, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    iget-object p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iput-object p1, p2, Lhm;->f:Landroid/media/AudioTrack;

    if-eqz p1, :cond_3

    move v3, v4

    :cond_3
    invoke-virtual {p0, v3}, Landroid/app/Activity;->setVolumeControlStream(I)V

    iget-object p0, v5, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-eqz p0, :cond_19

    if-eqz p1, :cond_4

    move v1, v7

    :cond_4
    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/Console;->enableSound(Z)V

    return-void

    :cond_5
    const-string v2, "soundVolume"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    iget-object p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    if-eqz p2, :cond_19

    const/16 p2, 0x64

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x42c80000    # 100.0f

    div-float/2addr p1, p2

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    invoke-virtual {p0, p1}, Landroid/media/AudioTrack;->setVolume(F)I

    return-void

    :cond_6
    const-string v2, "soundFrequency"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {p1, v0, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_19

    iget-object p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Landroid/media/AudioTrack;->release()V

    :cond_7
    invoke-static {p1}, Lcom/fastemulator/gba/EmulatorActivity;->l(Landroid/content/SharedPreferences;)Landroid/media/AudioTrack;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->f:Landroid/media/AudioTrack;

    iget-object p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    iput-object p1, p2, Lhm;->f:Landroid/media/AudioTrack;

    if-eqz p1, :cond_8

    move v3, v4

    :cond_8
    invoke-virtual {p0, v3}, Landroid/app/Activity;->setVolumeControlStream(I)V

    iget-object p0, v5, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    if-eqz p0, :cond_19

    if-eqz p1, :cond_9

    move v1, v7

    :cond_9
    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/Console;->enableSound(Z)V

    return-void

    :cond_a
    const-string v0, "useSensor"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->J:Ljava/util/ArrayList;

    if-eqz v0, :cond_d

    invoke-interface {p1, p2, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c

    const-string p2, "none"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_1

    :cond_b
    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->M:Lnc0;

    if-nez p1, :cond_19

    new-instance p1, Lnc0;

    invoke-direct {p1, p0}, Lnc0;-><init>(Lcom/fastemulator/gba/EmulatorActivity;)V

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->M:Lnc0;

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->g(Lcu;)V

    return-void

    :cond_c
    :goto_1
    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->M:Lnc0;

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Lcu;->a()V

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iput-object v6, p0, Lcom/fastemulator/gba/EmulatorActivity;->M:Lnc0;

    return-void

    :cond_d
    const-string v0, "enableVKeypad"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {p1, p2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iget-object p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->L:Lel0;

    if-nez p1, :cond_e

    if-eqz p2, :cond_19

    invoke-virtual {p2}, Lel0;->a()V

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iput-object v6, p0, Lcom/fastemulator/gba/EmulatorActivity;->L:Lel0;

    return-void

    :cond_e
    if-nez p2, :cond_19

    new-instance p1, Lel0;

    iget-object p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    invoke-direct {p1, p2}, Lel0;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->L:Lel0;

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/EmulatorActivity;->g(Lcu;)V

    return-void

    :cond_f
    const-string v0, "enableRumble"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p2, v5, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object p2, p2, Lcom/fastemulator/gba/Console;->a:Ljava/util/HashSet;

    const-string v0, "rumble"

    invoke-virtual {p2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_19

    invoke-virtual {p0, p1, v0}, Lcom/fastemulator/gba/EmulatorActivity;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void

    :cond_10
    const-string v0, "gyroSensitivity"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->I:Ljava/util/HashMap;

    if-eqz v0, :cond_12

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_11
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw2;

    instance-of v1, v0, Lw00;

    if-eqz v1, :cond_11

    check-cast v0, Lw00;

    const/4 v1, 0x5

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-interface {v0, v1}, Lw00;->a(I)V

    goto :goto_2

    :cond_12
    const-string v0, "solarEmulation"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p2, v5, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object p2, p2, Lcom/fastemulator/gba/Console;->a:Ljava/util/HashSet;

    const-string v0, "solar"

    invoke-virtual {p2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_19

    invoke-virtual {p0, p1, v0}, Lcom/fastemulator/gba/EmulatorActivity;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void

    :cond_13
    const-string v0, "fullScreenMode"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-interface {p1, v0, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iget-boolean p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->o:Z

    if-eq p2, p1, :cond_19

    iput-boolean p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->o:Z

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    if-eqz p1, :cond_14

    iget p1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit16 p1, p1, 0x400

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_3

    :cond_14
    iget p1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 p1, p1, -0x401

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    :goto_3
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void

    :cond_15
    const-string v0, "screenOrientation"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "lockScreenOrientation"

    if-nez v3, :cond_1a

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_4

    :cond_16
    const-string v0, "enableCheats"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    if-nez p1, :cond_19

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->F()V

    return-void

    :cond_17
    const-string v0, "fastForwardSpeed"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-boolean p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->p:Z

    if-eqz p1, :cond_19

    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->G()V

    return-void

    :cond_18
    const-string v0, "fastForwardTrigger"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    const-string v0, "hold"

    invoke-interface {p1, p2, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->q:Z

    if-eqz p1, :cond_19

    iget-boolean p1, p0, Lcom/fastemulator/gba/EmulatorActivity;->p:Z

    if-eqz p1, :cond_19

    invoke-virtual {p0, v1}, Lcom/fastemulator/gba/EmulatorActivity;->B(Z)V

    :cond_19
    return-void

    :cond_1a
    :goto_4
    const-string p2, "sensor"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/fastemulator/gba/settings/EmulatorSettings;->h(Ljava/lang/String;)I

    move-result p2

    if-eqz p2, :cond_20

    if-eq p2, v7, :cond_20

    const/16 v0, 0x8

    if-eq p2, v0, :cond_20

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_20

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lw2;

    instance-of v3, v3, Lw00;

    if-eqz v3, :cond_1b

    invoke-interface {p1, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_20

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-eq p1, v7, :cond_1e

    if-eq p1, v2, :cond_1c

    goto :goto_5

    :cond_1c
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getOrientation()I

    move-result p1

    if-eq p1, v2, :cond_1d

    if-eq p1, v4, :cond_1d

    goto :goto_6

    :cond_1d
    move v1, v0

    goto :goto_6

    :cond_1e
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getOrientation()I

    move-result p1

    if-eq p1, v2, :cond_1f

    if-eq p1, v4, :cond_1f

    move v1, v7

    goto :goto_6

    :cond_1f
    const/16 v1, 0x9

    goto :goto_6

    :cond_20
    :goto_5
    move v1, p2

    :goto_6
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    return-void
.end method

.method public final v()V
    .locals 3

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    if-nez v0, :cond_0

    iget-object v0, v2, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v2, "bootBios"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/fastemulator/gba/Console;->reset(Z)V

    return-void

    :cond_0
    iget-object v0, v2, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {v0, v1}, Lcom/fastemulator/gba/Console;->reset(Z)V

    :try_start_0
    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x5

    invoke-static {v0, v1}, Ly10;->a(SI)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object p0, p0, Ly10;->f:Lx10;

    invoke-virtual {p0, v0}, Lx10;->b(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final reloadShader()V
    .locals 5

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->T:Lbm;

    iget v1, v0, Lbm;->f:I

    if-eqz v1, :cond_0

    iget v2, v0, Lbm;->g:I

    iget-object v3, p0, Lcom/fastemulator/gba/EmulatorActivity;->g:Landroid/view/SurfaceView;

    invoke-virtual {v3}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v3

    invoke-virtual {v0, v3}, Lbm;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    invoke-virtual {v0, v3}, Lbm;->surfaceCreated(Landroid/view/SurfaceHolder;)V

    const/4 v4, 0x4

    invoke-virtual {v0, v3, v4, v1, v2}, Lbm;->surfaceChanged(Landroid/view/SurfaceHolder;III)V

    :cond_0
    return-void
.end method

.method public final w()V
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/16 v4, 0xf0

    const/16 v5, 0xa0

    invoke-static {v4, v5, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    iget-object v2, v2, Lhm;->e:Ljava/nio/ByteBuffer;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v3, v2}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v4, v4, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iget-object v4, v4, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v3, v2, v0}, Landroid/provider/MediaStore$Images$Media;->insertImage(Landroid/content/ContentResolver;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-eqz v0, :cond_0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v2, "image/*"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    :try_start_1
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_0
    return-void
.end method

.method public final x(Ljava/lang/String;)Lcom/fastemulator/gba/Console;
    .locals 3

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->c:Lcom/fastemulator/gba/Link;

    iget-object v1, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    iget-boolean v1, v1, Ly10;->g:Z

    invoke-virtual {v0, v1, p1}, Lcom/fastemulator/gba/Link;->c(ILjava/lang/String;)Lcom/fastemulator/gba/Console;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/fastemulator/gba/Console;->b(Landroid/content/res/AssetManager;)V

    const-string v0, "speedHack"

    const-string v1, "true"

    invoke-virtual {p1, v0, v1}, Lcom/fastemulator/gba/Console;->setOption(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/fastemulator/gba/Console;->reset(Z)V

    :try_start_0
    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->O:Ly10;

    iput-object p1, p0, Ly10;->c:Lcom/fastemulator/gba/Console;

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ly10;->a(SI)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v2, p0, Ly10;->f:Lx10;

    invoke-virtual {v2, v1}, Lx10;->b(Ljava/nio/ByteBuffer;)V

    monitor-enter p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget v1, p0, Ly10;->i:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    iput v0, p0, Ly10;->i:I

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    :goto_1
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_1
    return-object p1
.end method

.method public final y()V
    .locals 3

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v1, "enableSyncNew"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->i:Landroid/content/SharedPreferences;

    const-string v0, "syncOnChanges"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    const-string v0, "upload"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    sget v0, Lcom/fastemulator/gba/sync/SyncClientService;->d:I

    new-instance v0, Landroid/accounts/Account;

    const-string v1, "default"

    const-string v2, "com.fastemulator.gba"

    invoke-direct {v0, v1, v2}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "com.fastemulator.sync.provider"

    invoke-static {v0, v1, p0}, Landroid/content/ContentResolver;->requestSync(Landroid/accounts/Account;Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public final z(Lcom/fastemulator/gba/Console;I)V
    .locals 3

    iget-object v0, p1, Lcom/fastemulator/gba/Console;->c:Ljava/lang/String;

    sget-object v1, Lcom/fastemulator/gba/SaveSlotsActivity;->g:[I

    const-string v1, "save"

    invoke-static {v1}, Lch;->u(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/fastemulator/gba/SaveSlotsActivity;->a(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object p2

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {v0}, Lhm;->b()V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/fastemulator/gba/Console;->saveState(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".png"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v0, 0xa0

    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0xf0

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object p2, p2, Lhm;->e:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v0, p2}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    :try_start_0
    new-instance p2, Ljava/io/BufferedOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {p2, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {v0, p1, v1, p2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_1
    invoke-virtual {p0}, Lcom/fastemulator/gba/EmulatorActivity;->y()V

    :cond_0
    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {p0}, Lhm;->c()V

    return-void
.end method
