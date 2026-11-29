.class public final Lzg;
.super Ljava/lang/Object;
.source "MyBoy"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Lk3;

.field public final d:Lx1;

.field public final e:Ljava/util/List;

.field public final f:Z

.field public final g:Lr90;

.field public final h:Ljava/util/concurrent/Executor;

.field public final i:Ljava/util/concurrent/Executor;

.field public final j:Z

.field public final k:Z

.field public final l:Ljava/util/Set;

.field public final m:Ljava/util/List;

.field public final n:Ljava/util/List;

.field public final o:Z

.field public final p:Lja0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lk3;Lx1;Ljava/util/List;ZLr90;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Landroid/content/Intent;ZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Ljava/util/List;Ljava/util/List;ZLja0;Ldg;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzg;->a:Landroid/content/Context;

    iput-object p2, p0, Lzg;->b:Ljava/lang/String;

    iput-object p3, p0, Lzg;->c:Lk3;

    iput-object p4, p0, Lzg;->d:Lx1;

    iput-object p5, p0, Lzg;->e:Ljava/util/List;

    iput-boolean p6, p0, Lzg;->f:Z

    iput-object p7, p0, Lzg;->g:Lr90;

    iput-object p8, p0, Lzg;->h:Ljava/util/concurrent/Executor;

    iput-object p9, p0, Lzg;->i:Ljava/util/concurrent/Executor;

    iput-boolean p11, p0, Lzg;->j:Z

    iput-boolean p12, p0, Lzg;->k:Z

    iput-object p13, p0, Lzg;->l:Ljava/util/Set;

    move-object/from16 p1, p17

    iput-object p1, p0, Lzg;->m:Ljava/util/List;

    move-object/from16 p1, p18

    iput-object p1, p0, Lzg;->n:Ljava/util/List;

    move/from16 p1, p19

    iput-boolean p1, p0, Lzg;->o:Z

    move-object/from16 p1, p20

    iput-object p1, p0, Lzg;->p:Lja0;

    return-void
.end method
