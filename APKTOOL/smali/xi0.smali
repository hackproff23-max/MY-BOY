.class public final Lxi0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final a:Ll8;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x20

    if-gt v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    new-instance v1, Ll8;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ll8;-><init>(Ljava/util/List;)V

    sput-object v1, Lxi0;->a:Ll8;

    return-void

    :cond_1
    const-string v0, "Invalid size"

    invoke-static {v0}, Lbv;->s(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ll8;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p0, "parent"

    invoke-static {p1, p0}, Lv90;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
