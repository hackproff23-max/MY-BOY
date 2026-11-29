.class public final Lv50;
.super Ly70;
.source "MyBoy"


# instance fields
.field public final a:Landroidx/recyclerview/widget/RecyclerView;

.field public final b:Lh0;

.field public final c:Lu50;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    invoke-direct {p0, p1}, Ly70;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-super {p0}, Ly70;->getItemDelegate()Lh0;

    move-result-object v0

    iput-object v0, p0, Lv50;->b:Lh0;

    new-instance v0, Lu50;

    invoke-direct {v0, p0}, Lu50;-><init>(Lv50;)V

    iput-object v0, p0, Lv50;->c:Lu50;

    iput-object p1, p0, Lv50;->a:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method


# virtual methods
.method public final getItemDelegate()Lh0;
    .locals 0

    iget-object p0, p0, Lv50;->c:Lu50;

    return-object p0
.end method
