.class public final synthetic Lij0;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lik;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Lij0;->a:I

    iput-object p1, p0, Lij0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Ljk;ZFF)V
    .locals 6

    iget v0, p0, Lij0;->a:I

    iget-object p0, p0, Lij0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;

    invoke-static {p0, p1, p2, p3, p4}, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->a(Lcom/google/android/material/progressindicator/BaseProgressIndicator;Ljk;ZFF)V

    return-void

    :pswitch_0
    check-cast p0, Ljj0;

    iget-object p1, p0, Ljj0;->g:Lmj0;

    if-nez p2, :cond_2

    const/high16 p2, 0x3f800000    # 1.0f

    cmpg-float p2, p3, p2

    sget-object p3, Llj0;->D:Lbv;

    const/4 p4, 0x0

    if-gez p2, :cond_1

    invoke-virtual {p1}, Lmj0;->getTotalDurationMillis()J

    move-result-wide v0

    move-object p2, p1

    check-cast p2, Luj0;

    invoke-virtual {p2, p4}, Luj0;->g(I)Lmj0;

    move-result-object p2

    invoke-static {p2}, Lmj0;->access$000(Lmj0;)Lmj0;

    move-result-object p4

    const/4 v2, 0x0

    invoke-static {p2, v2}, Lmj0;->access$002(Lmj0;Lmj0;)Lmj0;

    iget-wide v2, p0, Ljj0;->a:J

    const-wide/16 v4, -0x1

    invoke-virtual {p1, v4, v5, v2, v3}, Lmj0;->setCurrentPlayTimeMillis(JJ)V

    invoke-virtual {p1, v0, v1, v4, v5}, Lmj0;->setCurrentPlayTimeMillis(JJ)V

    iput-wide v0, p0, Ljj0;->a:J

    iget-object p0, p0, Ljj0;->f:Lu4;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lu4;->run()V

    :cond_0
    iget-object p0, p1, Lmj0;->mAnimators:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    if-eqz p4, :cond_2

    const/4 p0, 0x1

    invoke-virtual {p4, p3, p0}, Lmj0;->notifyListeners(Llj0;Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1, p3, p4}, Lmj0;->notifyListeners(Llj0;Z)V

    :cond_2
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
