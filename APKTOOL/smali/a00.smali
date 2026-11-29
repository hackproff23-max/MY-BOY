.class public final La00;
.super Lww;
.source "MyBoy"

# interfaces
.implements Loz;


# static fields
.field public static final d0:Ljava/lang/reflect/Method;


# instance fields
.field public c0:Lx1;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_0

    const-class v0, Landroid/widget/PopupWindow;

    const-string v1, "setTouchModal"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, La00;->d0:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    const-string v0, "MenuPopupWindow"

    const-string v1, "Could not find method setTouchModal() on PopupWindow. Oh well."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public final d(Lfz;Landroid/view/MenuItem;)V
    .locals 0

    iget-object p0, p0, La00;->c0:Lx1;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2}, Lx1;->d(Lfz;Landroid/view/MenuItem;)V

    :cond_0
    return-void
.end method

.method public final g(Lfz;Lpz;)V
    .locals 0

    iget-object p0, p0, La00;->c0:Lx1;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2}, Lx1;->g(Lfz;Lpz;)V

    :cond_0
    return-void
.end method

.method public final o(Landroid/content/Context;Z)Lbk;
    .locals 1

    new-instance v0, Lzz;

    invoke-direct {v0, p1, p2}, Lzz;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v0, p0}, Lzz;->setHoverListener(Loz;)V

    return-object v0
.end method
