.class public final Lzd0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lw2;
.implements Lgm;
.implements Landroid/hardware/SensorEventListener;


# static fields
.field public static final e:[I

.field public static final f:[F


# instance fields
.field public final a:Lhm;

.field public final b:Lcom/fastemulator/gba/Console;

.field public final c:Landroid/hardware/SensorManager;

.field public final d:Landroid/hardware/Sensor;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xb

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lzd0;->e:[I

    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lzd0;->f:[F

    return-void

    nop

    :array_0
    .array-data 4
        0xe8
        0xe0
        0xdb
        0xd2
        0xc8
        0xba
        0xaa
        0x98
        0x82
        0x68
        0x50
    .end array-data

    :array_1
    .array-data 4
        0x43960000    # 300.0f
        0x447a0000    # 1000.0f
        0x44fa0000    # 2000.0f
        0x459c4000    # 5000.0f
        0x45fa0000    # 8000.0f
        0x463b8000    # 12000.0f
        0x467a0000    # 16000.0f
        0x469c4000    # 20000.0f
        0x46ea6000    # 30000.0f
        0x47435000    # 50000.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/hardware/SensorManager;Lhm;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzd0;->c:Landroid/hardware/SensorManager;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lzd0;->d:Landroid/hardware/Sensor;

    iput-object p2, p0, Lzd0;->a:Lhm;

    invoke-virtual {p2, p0}, Lhm;->e(Lgm;)V

    iget-object p1, p2, Lhm;->n:Lcom/fastemulator/gba/Link;

    iget-object p1, p1, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iput-object p1, p0, Lzd0;->b:Lcom/fastemulator/gba/Console;

    return-void
.end method


# virtual methods
.method public final destroy()V
    .locals 1

    iget-object p0, p0, Lzd0;->a:Lhm;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lhm;->e(Lgm;)V

    return-void
.end method

.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 5

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v0, 0x0

    aget p1, p1, v0

    const/16 v1, 0x9

    :goto_0
    if-gt v0, v1, :cond_1

    add-int v2, v0, v1

    div-int/lit8 v2, v2, 0x2

    sget-object v3, Lzd0;->f:[F

    aget v3, v3, v2

    cmpg-float v4, p1, v3

    if-gez v4, :cond_0

    add-int/lit8 v2, v2, -0x1

    move v1, v2

    goto :goto_0

    :cond_0
    cmpl-float v3, p1, v3

    if-lez v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    move v0, v2

    goto :goto_0

    :cond_1
    sget-object p1, Lzd0;->e:[I

    aget p1, p1, v0

    iget-object p0, p0, Lzd0;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/Console;->setSolarValue(I)V

    return-void
.end method

.method public final onStart()V
    .locals 3

    iget-object v0, p0, Lzd0;->d:Landroid/hardware/Sensor;

    const/4 v1, 0x3

    iget-object v2, p0, Lzd0;->c:Landroid/hardware/SensorManager;

    invoke-virtual {v2, p0, v0, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method

.method public final onStop()V
    .locals 1

    iget-object v0, p0, Lzd0;->c:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method
