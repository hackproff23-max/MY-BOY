.class public Lff;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final c:Ljava/util/logging/Logger;

.field public static final d:Lff;


# instance fields
.field public final a:Lf40;

.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lff;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lff;->c:Ljava/util/logging/Logger;

    new-instance v0, Lff;

    invoke-direct {v0}, Lff;-><init>()V

    sput-object v0, Lff;->d:Lff;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lff;->a:Lf40;

    const/4 v0, 0x0

    iput v0, p0, Lff;->b:I

    return-void
.end method

.method public constructor <init>(Lff;Lf40;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p2, p0, Lff;->a:Lf40;

    iget p1, p1, Lff;->b:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lff;->b:I

    const/16 p0, 0x3e8

    if-ne p1, p0, :cond_0

    sget-object p0, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    sget-object p2, Lff;->c:Ljava/util/logging/Logger;

    const-string v0, "Context ancestry chain length is abnormally long. This suggests an error in application code. Length exceeded: 1000"

    invoke-virtual {p2, p0, v0, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
