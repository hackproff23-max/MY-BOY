.class public final Lvh0;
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

.field public final e:Landroid/view/Display;

.field public f:F

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(Landroid/hardware/SensorManager;Landroid/view/WindowManager;Lhm;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x41a00000    # 20.0f

    iput v0, p0, Lvh0;->f:F

    iput-object p1, p0, Lvh0;->c:Landroid/hardware/SensorManager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lvh0;->d:Landroid/hardware/Sensor;

    invoke-interface {p2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    iput-object p1, p0, Lvh0;->e:Landroid/view/Display;

    iput-object p3, p0, Lvh0;->a:Lhm;

    invoke-virtual {p3, p0}, Lhm;->e(Lgm;)V

    iget-object p1, p3, Lhm;->n:Lcom/fastemulator/gba/Link;

    iget-object p1, p1, Lcom/fastemulator/gba/Link;->b:Lcom/fastemulator/gba/Console;

    iput-object p1, p0, Lvh0;->b:Lcom/fastemulator/gba/Console;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 0

    mul-int/lit8 p1, p1, 0x3

    add-int/lit8 p1, p1, 0x5

    int-to-float p1, p1

    iput p1, p0, Lvh0;->f:F

    return-void
.end method

.method public final destroy()V
    .locals 1

    iget-object p0, p0, Lvh0;->a:Lhm;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lhm;->e(Lgm;)V

    return-void
.end method

.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 4

    iget-object v0, p0, Lvh0;->e:Landroid/view/Display;

    invoke-virtual {v0}, Landroid/view/Display;->getOrientation()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 v3, 0x3

    if-eq v0, v3, :cond_0

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, p1, v1

    aget p1, p1, v2

    :goto_0
    neg-float p1, p1

    goto :goto_1

    :cond_0
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, p1, v2

    aget p1, p1, v1

    goto :goto_1

    :cond_1
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, p1, v1

    neg-float v0, v0

    aget p1, p1, v2

    goto :goto_1

    :cond_2
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, p1, v2

    neg-float v0, v0

    aget p1, p1, v1

    goto :goto_0

    :goto_1
    iget v1, p0, Lvh0;->f:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    const/16 v2, -0x96

    const/16 v3, 0x96

    if-ge v0, v2, :cond_3

    move v0, v2

    goto :goto_2

    :cond_3
    if-le v0, v3, :cond_4

    move v0, v3

    :cond_4
    :goto_2
    mul-float/2addr p1, v1

    float-to-int p1, p1

    if-ge p1, v2, :cond_5

    goto :goto_3

    :cond_5
    if-le p1, v3, :cond_6

    move v2, v3

    goto :goto_3

    :cond_6
    move v2, p1

    :goto_3
    iget p1, p0, Lvh0;->g:I

    if-ne v0, p1, :cond_8

    iget p1, p0, Lvh0;->h:I

    if-eq v2, p1, :cond_7

    goto :goto_4

    :cond_7
    return-void

    :cond_8
    :goto_4
    iget-object p1, p0, Lvh0;->b:Lcom/fastemulator/gba/Console;

    invoke-virtual {p1, v0, v2}, Lcom/fastemulator/gba/Console;->setTiltValue(II)V

    iput v0, p0, Lvh0;->g:I

    iput v2, p0, Lvh0;->h:I

    return-void
.end method

.method public final onStart()V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lvh0;->h:I

    iput v0, p0, Lvh0;->g:I

    iget-object v0, p0, Lvh0;->d:Landroid/hardware/Sensor;

    const/4 v1, 0x1

    iget-object v2, p0, Lvh0;->c:Landroid/hardware/SensorManager;

    invoke-virtual {v2, p0, v0, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method

.method public final onStop()V
    .locals 1

    iget-object v0, p0, Lvh0;->c:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method
