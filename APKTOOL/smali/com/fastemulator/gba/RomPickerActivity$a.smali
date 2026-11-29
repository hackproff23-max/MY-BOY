.class public Lcom/fastemulator/gba/RomPickerActivity$a;
.super Ll3;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fastemulator/gba/RomPickerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final b:Lg10;

.field public final c:Ll90;


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 2

    invoke-direct {p0, p1}, Ll3;-><init>(Landroid/app/Application;)V

    new-instance v0, Lg10;

    invoke-direct {v0}, Lex;-><init>()V

    iput-object v0, p0, Lcom/fastemulator/gba/RomPickerActivity$a;->b:Lg10;

    invoke-static {p1}, Lcom/fastemulator/gba/db/RomDatabase;->k(Landroid/content/ContextWrapper;)Lcom/fastemulator/gba/db/RomDatabase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/fastemulator/gba/db/RomDatabase;->l()Ll90;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/RomPickerActivity$a;->c:Ll90;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lh2;

    const/16 v1, 0x16

    invoke-direct {v0, p0, v1}, Lh2;-><init>(Ljava/lang/Object;I)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
