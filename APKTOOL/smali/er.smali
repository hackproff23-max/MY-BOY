.class public final Ler;
.super Ldr;
.source "MyBoy"

# interfaces
.implements Lig0;


# instance fields
.field public final d:Landroid/database/sqlite/SQLiteStatement;


# direct methods
.method public constructor <init>(Landroid/database/sqlite/SQLiteStatement;)V
    .locals 0

    invoke-direct {p0, p1}, Ldr;-><init>(Landroid/database/sqlite/SQLiteProgram;)V

    iput-object p1, p0, Ler;->d:Landroid/database/sqlite/SQLiteStatement;

    return-void
.end method
