.class public final synthetic Lz3;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Landroid/animation/ValueAnimator$DurationScaleChangeListener;


# instance fields
.field public final synthetic a:Lm90;


# direct methods
.method public synthetic constructor <init>(Lm90;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz3;->a:Lm90;

    return-void
.end method


# virtual methods
.method public final onChanged(F)V
    .locals 0

    iget-object p0, p0, Lz3;->a:Lm90;

    iget-object p0, p0, Lm90;->f:Ljava/lang/Object;

    check-cast p0, Lb4;

    iput p1, p0, Lb4;->g:F

    return-void
.end method
