.class public abstract Lde0;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final b:Ljava/util/Map;


# instance fields
.field public final a:Lee0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    sput-object v0, Lde0;->b:Ljava/util/Map;

    const-class v0, Lce0;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lee0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "context"

    invoke-static {p1, v0}, Lv90;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lde0;->a:Lee0;

    return-void
.end method
