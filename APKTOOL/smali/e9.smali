.class public final synthetic Le9;
.super Ljava/lang/Object;
.source "MyBoy"

# interfaces
.implements Lh1;
.implements Lcom/google/common/util/concurrent/ClosingFuture$AsyncClosingFunction;
.implements Lf50;
.implements Ll2;
.implements Ll20;
.implements Le50;
.implements Lcom/google/android/material/canvas/CanvasCompat$CanvasOperation;
.implements Lcom/google/android/material/shape/MaterialShapeDrawable$OnCornerSizeChangeListener;
.implements Ln20;
.implements Lcom/google/android/material/internal/StaticLayoutBuilderConfigurer;


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Le9;->c:I

    iput-object p1, p0, Le9;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Z
    .locals 0

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    check-cast p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;

    sget-boolean p1, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->L:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->q:Z

    sput-boolean p1, Lcom/fastemulator/gba/settings/KeyMappingsFragment;->L:Z

    return p1
.end method

.method public apply(Lcom/google/common/util/concurrent/ClosingFuture$DeferredCloser;Ljava/lang/Object;)Lcom/google/common/util/concurrent/ClosingFuture;
    .locals 0

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    check-cast p0, Lcom/google/common/util/concurrent/AsyncFunction;

    invoke-static {p0, p1, p2}, Lcom/google/common/util/concurrent/ClosingFuture;->a(Lcom/google/common/util/concurrent/AsyncFunction;Lcom/google/common/util/concurrent/ClosingFuture$DeferredCloser;Ljava/lang/Object;)Lcom/google/common/util/concurrent/ClosingFuture;

    move-result-object p0

    return-object p0
.end method

.method public b(Ljava/lang/Object;)V
    .locals 8

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    check-cast p0, Lcom/fastemulator/gba/settings/ImportConfigDialog;

    check-cast p1, Lk2;

    iget v0, p1, Lk2;->c:I

    iget-object p1, p1, Lk2;->d:Landroid/content/Intent;

    const/4 v1, -0x1

    if-ne v0, v1, :cond_4

    if-eqz p1, :cond_4

    new-instance v0, Lst;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lst;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    iget-object p1, v0, Lst;->d:Landroid/net/Uri;

    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const-string p1, "_display_name"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    iget-object v2, v0, Lst;->c:Landroid/content/ContentResolver;

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "MyBoy"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0

    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    :goto_2
    if-nez v1, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/i;->requireDialog()Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lg3;

    const v0, 0x7f1000b2

    invoke-virtual {p0, v0}, Landroidx/fragment/app/o;->getString(I)Ljava/lang/String;

    move-result-object p0

    iget-object p1, p1, Lg3;->c:Le3;

    iput-object p0, p1, Le3;->f:Ljava/lang/CharSequence;

    iget-object p1, p1, Le3;->F:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    invoke-virtual {p0}, Landroidx/fragment/app/i;->requireDialog()Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lg3;

    const v1, 0x108009b

    iget-object v2, p1, Lg3;->c:Le3;

    invoke-virtual {v2, v1}, Le3;->d(I)V

    const/4 v1, -0x3

    invoke-virtual {p1, v1}, Lg3;->b(I)Landroid/widget/Button;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, -0x2

    invoke-virtual {p1, v1}, Lg3;->b(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lc9;

    const/4 v3, 0x5

    invoke-direct {v2, v0, v3}, Lc9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lg10;

    invoke-direct {v1}, Lex;-><init>()V

    new-instance v2, Le9;

    const/4 v3, 0x6

    invoke-direct {v2, p1, v3}, Le9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, p0, v2}, Lex;->d(Luv;Ll20;)V

    iput-object v1, v0, Lst;->g:Lg10;

    new-instance v1, Lg10;

    invoke-direct {v1}, Lex;-><init>()V

    new-instance v2, Lcm;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p0, p1}, Lcm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, p0, v2}, Lex;->d(Luv;Ll20;)V

    iput-object v1, v0, Lst;->f:Lg10;

    iget-object p1, p0, Lcom/fastemulator/gba/settings/ImportConfigDialog;->d:Ljava/util/concurrent/ExecutorService;

    if-nez p1, :cond_3

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/fastemulator/gba/settings/ImportConfigDialog;->d:Ljava/util/concurrent/ExecutorService;

    :cond_3
    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_4
    return-void
.end method

.method public c(Landroidx/preference/Preference;)V
    .locals 2

    iget p1, p0, Le9;->c:I

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    check-cast p0, Lcom/fastemulator/gba/settings/EmulatorSettings$VKeypadFragment;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/fastemulator/gba/settings/LayoutsActivity;->n(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/fragment/app/o;->startActivity(Landroid/content/Intent;)V

    return-void

    :pswitch_0
    check-cast p0, Lcom/fastemulator/gba/settings/EmulatorSettings$InputFragment;

    invoke-virtual {p0}, Landroidx/fragment/app/o;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "input_method"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Landroid/view/inputmethod/InputMethodManager;->showInputMethodPicker()V

    return-void

    :pswitch_1
    check-cast p0, Lcom/fastemulator/gba/settings/EmulatorSettings$AdvancedFragment;

    const-string p1, "cpuCore"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/ListPreference;

    const-string v0, "auto"

    invoke-virtual {p1, v0}, Landroidx/preference/ListPreference;->F(Ljava/lang/String;)V

    const-string p1, "useBios"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/TwoStatePreference;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->D(Z)V

    const-string p1, "bootBios"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/TwoStatePreference;

    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->D(Z)V

    const-string p1, "saveType"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/ListPreference;

    invoke-virtual {p1, v0}, Landroidx/preference/ListPreference;->F(Ljava/lang/String;)V

    const-string p1, "smcCheck"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SeekBarPreference;

    const/4 v0, 0x2

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroidx/preference/SeekBarPreference;->D(IZ)V

    const-string p1, "speedHack"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/TwoStatePreference;

    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->D(Z)V

    const-string p1, "enableMosaic"

    invoke-virtual {p0, p1}, Ll50;->g(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p0

    check-cast p0, Landroidx/preference/TwoStatePreference;

    invoke-virtual {p0, v1}, Landroidx/preference/TwoStatePreference;->D(Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public configure(Landroid/text/StaticLayout$Builder;)V
    .locals 0

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/material/textfield/TextInputLayout;

    invoke-static {p0, p1}, Lcom/google/android/material/textfield/TextInputLayout;->b(Lcom/google/android/material/textfield/TextInputLayout;Landroid/text/StaticLayout$Builder;)V

    return-void
.end method

.method public d(Lx1;ILandroid/os/Bundle;)Z
    .locals 6

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    check-cast p0, Ls5;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lt v0, v1, :cond_1

    and-int/2addr p2, v3

    if-eqz p2, :cond_1

    :try_start_0
    iget-object p2, p1, Lx1;->d:Ljava/lang/Object;

    check-cast p2, Lbu;

    invoke-interface {p2}, Lbu;->i()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p2, p1, Lx1;->d:Ljava/lang/Object;

    check-cast p2, Lbu;

    invoke-interface {p2}, Lbu;->f()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Parcelable;

    if-nez p3, :cond_0

    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1, p3}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    move-object p3, v1

    :goto_0
    const-string v1, "androidx.core.view.extra.INPUT_CONTENT_INFO"

    invoke-virtual {p3, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "InputConnectionCompat"

    const-string p2, "Can\'t insert content from IME; requestPermission() failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2

    :cond_1
    :goto_1
    new-instance p2, Landroid/content/ClipData;

    iget-object p1, p1, Lx1;->d:Ljava/lang/Object;

    check-cast p1, Lbu;

    invoke-interface {p1}, Lbu;->c()Landroid/content/ClipDescription;

    move-result-object v1

    new-instance v4, Landroid/content/ClipData$Item;

    invoke-interface {p1}, Lbu;->g()Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/content/ClipData$Item;-><init>(Landroid/net/Uri;)V

    invoke-direct {p2, v1, v4}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    const/16 v1, 0x1f

    const/4 v4, 0x2

    if-lt v0, v1, :cond_2

    new-instance v0, Lx1;

    invoke-direct {v0, p2, v4}, Lx1;-><init>(Landroid/content/ClipData;I)V

    goto :goto_2

    :cond_2
    new-instance v0, Laf;

    invoke-direct {v0}, Laf;-><init>()V

    iput-object p2, v0, Laf;->d:Landroid/content/ClipData;

    iput v4, v0, Laf;->f:I

    :goto_2
    invoke-interface {p1}, Lbu;->l()Landroid/net/Uri;

    move-result-object p1

    invoke-interface {v0, p1}, Lze;->l(Landroid/net/Uri;)V

    invoke-interface {v0, p3}, Lze;->setExtras(Landroid/os/Bundle;)V

    invoke-interface {v0}, Lze;->build()Lcf;

    move-result-object p1

    invoke-static {p0, p1}, Lpm0;->k(Landroid/view/View;Lcf;)Lcf;

    move-result-object p0

    if-nez p0, :cond_3

    return v3

    :cond_3
    return v2
.end method

.method public onApplyWindowInsets(Landroid/view/View;Lzp0;)Lzp0;
    .locals 5

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    check-cast p0, Lyg0;

    iget-object p1, p0, Lyg0;->b:Ljava/util/ArrayList;

    iget-object v0, p2, Lzp0;->a:Lvp0;

    const/16 v1, 0x207

    invoke-virtual {v0, v1}, Lvp0;->h(I)Ldu;

    move-result-object v2

    const/16 v3, 0x40

    invoke-virtual {v0, v3}, Lvp0;->h(I)Ldu;

    move-result-object v4

    invoke-static {v2, v4}, Ldu;->b(Ldu;Ldu;)Ldu;

    move-result-object v2

    invoke-virtual {v0, v1}, Lvp0;->i(I)Ldu;

    move-result-object v1

    invoke-virtual {v0, v3}, Lvp0;->i(I)Ldu;

    move-result-object v0

    invoke-static {v1, v0}, Ldu;->b(Ldu;Ldu;)Ldu;

    move-result-object v0

    iget-object v1, p0, Lyg0;->c:Ldu;

    invoke-virtual {v2, v1}, Ldu;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lyg0;->d:Ldu;

    invoke-virtual {v0, v1}, Ldu;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    iput-object v2, p0, Lyg0;->c:Ldu;

    iput-object v0, p0, Lyg0;->d:Ldu;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    :goto_0
    if-ltz p0, :cond_1

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj60;

    iput-object v2, v1, Lj60;->c:Ldu;

    iput-object v0, v1, Lj60;->d:Ldu;

    invoke-virtual {v1}, Lj60;->c()V

    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_1
    return-object p2
.end method

.method public onCornerSizeChange(F)V
    .locals 0

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/material/button/MaterialButton;

    invoke-static {p0, p1}, Lcom/google/android/material/button/MaterialButton;->f(Lcom/google/android/material/button/MaterialButton;F)V

    return-void
.end method

.method public p(Ljava/lang/Object;)V
    .locals 2

    iget v0, p0, Le9;->c:I

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    check-cast p0, Lcom/fastemulator/gba/RomPickerActivity;

    check-cast p1, Ljava/util/List;

    sget v0, Lcom/fastemulator/gba/RomPickerActivity;->g:I

    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x109000f

    invoke-direct {v0, p0, v1, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/fastemulator/gba/RomPickerActivity;->f:Landroid/widget/ArrayAdapter;

    new-instance p1, Lmo;

    const/4 v1, 0x3

    invoke-direct {p1, v1}, Lmo;-><init>(I)V

    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->sort(Ljava/util/Comparator;)V

    iget-object p1, p0, Lcom/fastemulator/gba/RomPickerActivity;->d:Landroid/widget/ListView;

    iget-object p0, p0, Lcom/fastemulator/gba/RomPickerActivity;->f:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void

    :sswitch_0
    check-cast p0, Landroid/widget/ProgressBar;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void

    :sswitch_1
    check-cast p0, Lg3;

    check-cast p1, Ljava/lang/String;

    iget-object p0, p0, Lg3;->c:Le3;

    iput-object p1, p0, Le3;->f:Ljava/lang/CharSequence;

    iget-object p0, p0, Le3;->F:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_1
        0xc -> :sswitch_0
    .end sparse-switch
.end method

.method public perform(Landroid/view/View;Lz0;)Z
    .locals 0

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;

    invoke-static {p0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->c(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public run(Landroid/graphics/Canvas;)V
    .locals 1

    iget v0, p0, Le9;->c:I

    iget-object p0, p0, Le9;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lcom/google/android/material/navigation/NavigationView;

    invoke-static {p0, p1}, Lcom/google/android/material/navigation/NavigationView;->a(Lcom/google/android/material/navigation/NavigationView;Landroid/graphics/Canvas;)V

    return-void

    :pswitch_0
    check-cast p0, Lcom/google/android/material/carousel/MaskableFrameLayout;

    invoke-static {p0, p1}, Lcom/google/android/material/carousel/MaskableFrameLayout;->b(Lcom/google/android/material/carousel/MaskableFrameLayout;Landroid/graphics/Canvas;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_0
    .end packed-switch
.end method
