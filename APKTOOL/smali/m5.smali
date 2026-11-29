.class public final synthetic Lm5;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lxu;


# instance fields
.field public final synthetic c:Ln5;


# direct methods
.method public synthetic constructor <init>(Ln5;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm5;->c:Ln5;

    return-void
.end method


# virtual methods
.method public final superDispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    iget-object p0, p0, Lm5;->c:Ln5;

    invoke-virtual {p0, p1}, Ln5;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method
