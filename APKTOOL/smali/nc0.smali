.class public final Lnc0;
.super Lcu;
.source "MyBoy"


# static fields
.field public static final I:[I

.field public static final J:[I

.field public static final p:[F

.field public static final q:[I


# instance fields
.field public final f:Landroid/view/Display;

.field public final g:Landroid/hardware/SensorManager;

.field public i:F

.field public j:[I

.field public final o:Lmc0;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lnc0;->p:[F

    const/16 v0, 0x40

    const/16 v1, 0x80

    const/16 v2, 0x20

    const/16 v3, 0x10

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lnc0;->q:[I

    const/4 v0, 0x0

    filled-new-array {v2, v3, v0, v0}, [I

    move-result-object v1

    sput-object v1, Lnc0;->I:[I

    const/16 v1, 0x200

    const/16 v2, 0x100

    filled-new-array {v1, v2, v0, v0}, [I

    move-result-object v0

    sput-object v0, Lnc0;->J:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x41f00000    # 30.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
        0x41200000    # 10.0f
        0x41000000    # 8.0f
        0x40c00000    # 6.0f
        0x40a00000    # 5.0f
        0x40400000    # 3.0f
        0x40000000    # 2.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Lcom/fastemulator/gba/EmulatorActivity;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lnc0;->p:[F

    const/4 v1, 0x7

    aget v0, v0, v1

    iput v0, p0, Lnc0;->i:F

    new-instance v0, Lmc0;

    invoke-direct {v0, p0}, Lmc0;-><init>(Lnc0;)V

    iput-object v0, p0, Lnc0;->o:Lmc0;

    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lnc0;->g:Landroid/hardware/SensorManager;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    iput-object p1, p0, Lnc0;->f:Landroid/view/Display;

    return-void
.end method


# virtual methods
.method public final b(Landroid/content/SharedPreferences;)V
    .locals 2

    const-string v0, "useSensor"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "left_right"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v0, Lnc0;->I:[I

    goto :goto_0

    :cond_0
    const-string v1, "tl_tr"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lnc0;->J:[I

    goto :goto_0

    :cond_1
    sget-object v0, Lnc0;->q:[I

    :goto_0
    iput-object v0, p0, Lnc0;->j:[I

    const-string v0, "sensorSensitivity"

    const/4 v1, 0x5

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-gez p1, :cond_2

    const/4 p1, 0x0

    :cond_2
    const/16 v0, 0xa

    if-lt p1, v0, :cond_3

    const/16 p1, 0x9

    :cond_3
    sget-object v0, Lnc0;->p:[F

    aget p1, v0, p1

    iput p1, p0, Lnc0;->i:F

    return-void
.end method

.method public final d()V
    .locals 3

    const/4 v0, 0x3

    iget-object v1, p0, Lnc0;->g:Landroid/hardware/SensorManager;

    invoke-virtual {v1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iget-object p0, p0, Lnc0;->o:Lmc0;

    const/4 v2, 0x1

    invoke-virtual {v1, p0, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method

.method public final e()V
    .locals 1

    iget-object v0, p0, Lnc0;->g:Landroid/hardware/SensorManager;

    iget-object p0, p0, Lnc0;->o:Lmc0;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method
