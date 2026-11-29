.class public final synthetic Lxc0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lh1;


# instance fields
.field public final synthetic c:Lcom/google/android/material/sidesheet/SideSheetBehavior;

.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/material/sidesheet/SideSheetBehavior;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxc0;->c:Lcom/google/android/material/sidesheet/SideSheetBehavior;

    iput p2, p0, Lxc0;->d:I

    return-void
.end method


# virtual methods
.method public final perform(Landroid/view/View;Lz0;)Z
    .locals 0

    iget-object p2, p0, Lxc0;->c:Lcom/google/android/material/sidesheet/SideSheetBehavior;

    iget p0, p0, Lxc0;->d:I

    invoke-static {p2, p1, p0}, Lcom/google/android/material/sidesheet/SideSheetBehavior;->a(Lcom/google/android/material/sidesheet/SideSheetBehavior;Landroid/view/View;I)Z

    move-result p0

    return p0
.end method
