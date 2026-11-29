.class public final Lmc0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field public final synthetic a:Lnc0;


# direct methods
.method public constructor <init>(Lnc0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmc0;->a:Lnc0;

    return-void
.end method


# virtual methods
.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 8

    iget-object p0, p0, Lmc0;->a:Lnc0;

    iget-object v0, p0, Lcu;->d:Lxl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lnc0;->f:Landroid/view/Display;

    invoke-virtual {v0}, Landroid/view/Display;->getOrientation()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, p1, v2

    neg-float v0, v0

    aget p1, p1, v3

    goto :goto_1

    :cond_1
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, p1, v3

    aget p1, p1, v2

    goto :goto_1

    :cond_2
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, p1, v2

    aget p1, p1, v3

    :goto_0
    neg-float p1, p1

    goto :goto_1

    :cond_3
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, p1, v3

    neg-float v0, v0

    aget p1, p1, v2

    goto :goto_0

    :goto_1
    iget v4, p0, Lnc0;->i:F

    neg-float v5, v4

    cmpg-float v6, v0, v5

    const/4 v7, 0x0

    if-gez v6, :cond_4

    iget-object v0, p0, Lnc0;->j:[I

    aget v7, v0, v7

    goto :goto_2

    :cond_4
    cmpl-float v0, v0, v4

    if-lez v0, :cond_5

    iget-object v0, p0, Lnc0;->j:[I

    aget v7, v0, v3

    :cond_5
    :goto_2
    cmpg-float v0, p1, v5

    if-gez v0, :cond_6

    iget-object p1, p0, Lnc0;->j:[I

    aget p1, p1, v1

    :goto_3
    or-int/2addr v7, p1

    goto :goto_4

    :cond_6
    cmpl-float p1, p1, v4

    if-lez p1, :cond_7

    iget-object p1, p0, Lnc0;->j:[I

    aget p1, p1, v2

    goto :goto_3

    :cond_7
    :goto_4
    invoke-virtual {p0, v7}, Lcu;->c(I)V

    return-void
.end method
