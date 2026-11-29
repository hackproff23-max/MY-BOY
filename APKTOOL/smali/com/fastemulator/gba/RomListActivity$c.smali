.class public Lcom/fastemulator/gba/RomListActivity$c;
.super Ll3;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/RomListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final b:Lg10;

.field public final c:Ljava/util/concurrent/ExecutorService;

.field public final d:Ll90;

.field public final e:Lm90;


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 2

    invoke-direct {p0, p1}, Ll3;-><init>(Landroid/app/Application;)V

    new-instance v0, Lg10;

    invoke-direct {v0}, Lex;-><init>()V

    iput-object v0, p0, Lcom/fastemulator/gba/RomListActivity$c;->b:Lg10;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/fastemulator/gba/RomListActivity$c;->c:Ljava/util/concurrent/ExecutorService;

    invoke-static {p1}, Lcom/fastemulator/gba/db/RomDatabase;->k(Landroid/content/ContextWrapper;)Lcom/fastemulator/gba/db/RomDatabase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/fastemulator/gba/db/RomDatabase;->l()Ll90;

    move-result-object v1

    iput-object v1, p0, Lcom/fastemulator/gba/RomListActivity$c;->d:Ll90;

    invoke-virtual {p1}, Lcom/fastemulator/gba/db/RomDatabase;->m()Lm90;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/RomListActivity$c;->e:Lm90;

    new-instance p1, Lh2;

    const/16 v1, 0x15

    invoke-direct {p1, p0, v1}, Lh2;-><init>(Ljava/lang/Object;I)V

    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
