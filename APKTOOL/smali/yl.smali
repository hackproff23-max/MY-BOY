.class public final Lyl;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field public final synthetic a:Lcom/fastemulator/gba/EmulatorActivity;


# direct methods
.method public constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lyl;->a:Lcom/fastemulator/gba/EmulatorActivity;

    return-void
.end method


# virtual methods
.method public final onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    iget-object p0, p0, Lyl;->a:Lcom/fastemulator/gba/EmulatorActivity;

    iget-object v0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {v0}, Lhm;->b()V

    invoke-virtual {p0, p1, p2}, Lcom/fastemulator/gba/EmulatorActivity;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/fastemulator/gba/EmulatorActivity;->d:Lhm;

    invoke-virtual {p0}, Lhm;->c()V

    return-void
.end method
