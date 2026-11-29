.class public final Lea0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lw2;


# instance fields
.field public final a:Lhm;

.field public final b:Lcom/fastemulator/gba/Console;

.field public final c:Landroid/os/Vibrator;

.field public final d:[J


# direct methods
.method public constructor <init>(Landroid/os/Vibrator;Lhm;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    new-array v0, v0, [J

    iput-object v0, p0, Lea0;->d:[J

    iput-object p1, p0, Lea0;->c:Landroid/os/Vibrator;

    iput-object p2, p0, Lea0;->a:Lhm;

    iput-object p0, p2, Lhm;->d:Lea0;

    iget-object p1, p2, Lhm;->n:Lcom/fastemulator/gba/Link;

    iget-object p1, p1, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iput-object p1, p0, Lea0;->b:Lcom/fastemulator/gba/Console;

    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Lcom/fastemulator/gba/Console;->enableRumble(Z)V

    return-void
.end method


# virtual methods
.method public final destroy()V
    .locals 2

    iget-object v0, p0, Lea0;->a:Lhm;

    const/4 v1, 0x0

    iput-object v1, v0, Lhm;->d:Lea0;

    iget-object p0, p0, Lea0;->b:Lcom/fastemulator/gba/Console;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/fastemulator/gba/Console;->enableRumble(Z)V

    return-void
.end method
