.class public final Lq50;
.super Lo20;
.source "MyBoy"

# interfaces
.implements Lqd0;


# instance fields
.field public final d:Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lo20;-><init>(Z)V

    iput-object p1, p0, Lq50;->d:Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;

    invoke-virtual {p1}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->g()Ltd0;

    move-result-object p1

    iget-object p1, p1, Ltd0;->M:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 0

    iget-object p0, p0, Lq50;->d:Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;

    invoke-virtual {p0}, Lcom/fastemulator/gba/settings/PreferenceHeaderFragmentCompat;->g()Ltd0;

    move-result-object p0

    invoke-virtual {p0}, Ltd0;->a()Z

    return-void
.end method
