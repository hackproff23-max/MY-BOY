.class public final Lws;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lw2;
.implements Lw00;
.implements Lgm;
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field public final a:Lhm;

.field public final b:Lcom/fastemulator/gba/Console;

.field public final c:Landroid/hardware/SensorManager;

.field public final d:Landroid/hardware/Sensor;

.field public e:I

.field public f:F


# direct methods
.method public constructor <init>(Landroid/hardware/SensorManager;Lhm;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x42a00000    # 80.0f

    iput v0, p0, Lws;->f:F

    iput-object p1, p0, Lws;->c:Landroid/hardware/SensorManager;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lws;->d:Landroid/hardware/Sensor;

    iput-object p2, p0, Lws;->a:Lhm;

    invoke-virtual {p2, p0}, Lhm;->e(Lgm;)V

    iget-object p1, p2, Lhm;->n:Lcom/fastemulator/gba/Link;

    iget-object p1, p1, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iput-object p1, p0, Lws;->b:Lcom/fastemulator/gba/Console;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 0

    mul-int/lit8 p1, p1, 0xa

    add-int/lit8 p1, p1, 0x1e

    int-to-float p1, p1

    iput p1, p0, Lws;->f:F

    return-void
.end method

.method public final destroy()V
    .locals 1

    iget-object p0, p0, Lws;->a:Lhm;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lhm;->e(Lgm;)V

    return-void
.end method

.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 1

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v0, 0x2

    aget p1, p1, v0

    iget v0, p0, Lws;->f:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    neg-int p1, p1

    const/16 v0, 0x7ff

    if-le p1, v0, :cond_0

    move p1, v0

    :cond_0
    const/16 v0, -0x800

    if-ge p1, v0, :cond_1

    move p1, v0

    :cond_1
    iget v0, p0, Lws;->e:I

    if-eq v0, p1, :cond_2

    iput p1, p0, Lws;->e:I

    iget-object p0, p0, Lws;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/Console;->setGyroValue(I)V

    :cond_2
    return-void
.end method

.method public final onStart()V
    .locals 3

    iget-object v0, p0, Lws;->d:Landroid/hardware/Sensor;

    const/4 v1, 0x1

    iget-object v2, p0, Lws;->c:Landroid/hardware/SensorManager;

    invoke-virtual {v2, p0, v0, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method

.method public final onStop()V
    .locals 1

    iget-object v0, p0, Lws;->c:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method
