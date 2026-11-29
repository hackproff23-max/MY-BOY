.class public final Lvz;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public final synthetic c:Lwz;


# direct methods
.method public constructor <init>(Lwz;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvz;->c:Lwz;

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 0

    iget-object p0, p0, Lvz;->c:Lwz;

    invoke-virtual {p0}, Lwz;->c()V

    return-void
.end method
