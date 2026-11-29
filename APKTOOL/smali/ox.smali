.class public final Lox;
.super Ljava/lang/Object;
.source "MyBoy"


# static fields
.field public static final b:Lox;


# instance fields
.field public final a:Lqx;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/util/Locale;

    invoke-static {v0}, Lox;->a([Ljava/util/Locale;)Lox;

    move-result-object v0

    sput-object v0, Lox;->b:Lox;

    return-void
.end method

.method public constructor <init>(Lqx;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lox;->a:Lqx;

    return-void
.end method

.method public static varargs a([Ljava/util/Locale;)Lox;
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    invoke-static {p0}, Lqd;->c([Ljava/util/Locale;)Landroid/os/LocaleList;

    move-result-object p0

    new-instance v0, Lox;

    new-instance v1, Lrx;

    invoke-direct {v1, p0}, Lrx;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Lox;-><init>(Lqx;)V

    return-object v0

    :cond_0
    new-instance v0, Lox;

    new-instance v1, Lpx;

    invoke-direct {v1, p0}, Lpx;-><init>([Ljava/util/Locale;)V

    invoke-direct {v0, v1}, Lox;-><init>(Lqx;)V

    return-object v0
.end method

.method public static b(Ljava/lang/String;)Lox;
    .locals 4

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, ","

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    new-array v1, v0, [Ljava/util/Locale;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    invoke-static {v3}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v1}, Lox;->a([Ljava/util/Locale;)Lox;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_1
    sget-object p0, Lox;->b:Lox;

    return-object p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lox;

    if-eqz v0, :cond_0

    check-cast p1, Lox;

    iget-object p1, p1, Lox;->a:Lqx;

    iget-object p0, p0, Lox;->a:Lqx;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Lox;->a:Lqx;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lox;->a:Lqx;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
