.class public abstract Lon0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:Lun0;

.field public static final b:Lwa;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    new-instance v0, Lvn0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lon0;->a:Lun0;

    goto :goto_0

    :cond_0
    new-instance v0, Lun0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lon0;->a:Lun0;

    :goto_0
    new-instance v0, Lwa;

    const-string v1, "translationAlpha"

    const/4 v2, 0x5

    const-class v3, Ljava/lang/Float;

    invoke-direct {v0, v1, v2, v3}, Lwa;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lon0;->b:Lwa;

    new-instance v0, Lwa;

    const-string v1, "clipBounds"

    const/4 v2, 0x6

    const-class v3, Landroid/graphics/Rect;

    invoke-direct {v0, v1, v2, v3}, Lwa;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    return-void
.end method

.method public static a(Landroid/view/View;IIII)V
    .locals 6

    sget-object v0, Lon0;->a:Lun0;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lun0;->b0(Landroid/view/View;IIII)V

    return-void
.end method

.method public static b(Landroid/view/View;I)V
    .locals 1

    sget-object v0, Lon0;->a:Lun0;

    invoke-virtual {v0, p0, p1}, Lun0;->c0(Landroid/view/View;I)V

    return-void
.end method
