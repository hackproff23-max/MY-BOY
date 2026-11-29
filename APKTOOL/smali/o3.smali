.class public final Lo3;
.super Landroid/graphics/drawable/Animatable2$AnimationCallback;
.source "MyBoy"


# instance fields
.field public final synthetic a:Lp3;


# direct methods
.method public constructor <init>(Lp3;)V
    .locals 0

    iput-object p1, p0, Lo3;->a:Lp3;

    invoke-direct {p0}, Landroid/graphics/drawable/Animatable2$AnimationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iget-object p0, p0, Lo3;->a:Lp3;

    invoke-virtual {p0, p1}, Lp3;->onAnimationEnd(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final onAnimationStart(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iget-object p0, p0, Lo3;->a:Lp3;

    invoke-virtual {p0, p1}, Lp3;->onAnimationStart(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
