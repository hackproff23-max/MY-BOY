.class public Lcom/fastemulator/gba/settings/KeyMappingPreference;
.super Landroidx/preference/DialogPreference;
.source "MyBoy"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fastemulator/gba/settings/KeyMappingPreference$PreferenceDialog;
    }
.end annotation


# instance fields
.field public t0:I


# virtual methods
.method public final D(I)V
    .locals 3

    iput p1, p0, Lcom/fastemulator/gba/settings/KeyMappingPreference;->t0:I

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->v(I)V

    iget-object v0, p0, Landroidx/preference/Preference;->c:Landroid/content/Context;

    if-eqz p1, :cond_c

    const/16 v1, 0x1b

    if-eq p1, v1, :cond_b

    const/16 v1, 0x4a

    if-eq p1, v1, :cond_a

    const/16 v1, 0x50

    if-eq p1, v1, :cond_9

    const/16 v1, 0x52

    if-eq p1, v1, :cond_8

    const/16 v1, 0x54

    if-eq p1, v1, :cond_7

    const/4 v1, 0x4

    if-eq p1, v1, :cond_6

    const/4 v1, 0x5

    if-eq p1, v1, :cond_5

    const/16 v1, 0x42

    if-eq p1, v1, :cond_4

    const/16 v1, 0x43

    if-eq p1, v1, :cond_3

    const/16 v1, 0x4c

    if-eq p1, v1, :cond_2

    const/16 v1, 0x4d

    if-eq p1, v1, :cond_1

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    packed-switch p1, :pswitch_data_3

    const/16 v1, 0xbc

    if-lt p1, v1, :cond_0

    const/16 v1, 0xcb

    if-gt p1, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Button "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit16 p1, p1, -0xbb

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const p1, 0x7f1000dd

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    :pswitch_0
    const-string p1, "Button Select"

    goto/16 :goto_0

    :pswitch_1
    const-string p1, "Button Start"

    goto/16 :goto_0

    :pswitch_2
    const-string p1, "Thumb Right"

    goto/16 :goto_0

    :pswitch_3
    const-string p1, "Thumb Left"

    goto/16 :goto_0

    :pswitch_4
    const-string p1, "Button R2"

    goto/16 :goto_0

    :pswitch_5
    const-string p1, "Button L2"

    goto/16 :goto_0

    :pswitch_6
    const-string p1, "Button R1"

    goto/16 :goto_0

    :pswitch_7
    const-string p1, "Button L1"

    goto/16 :goto_0

    :pswitch_8
    const-string p1, "Button Z"

    goto/16 :goto_0

    :pswitch_9
    const-string p1, "Button Y"

    goto/16 :goto_0

    :pswitch_a
    const-string p1, "Button X"

    goto/16 :goto_0

    :pswitch_b
    const-string p1, "Button C"

    goto/16 :goto_0

    :pswitch_c
    const-string p1, "Button B"

    goto/16 :goto_0

    :pswitch_d
    const-string p1, "Button A"

    goto/16 :goto_0

    :pswitch_e
    const-string p1, "SPACE"

    goto/16 :goto_0

    :pswitch_f
    const-string p1, "TAB"

    goto/16 :goto_0

    :pswitch_10
    const-string p1, "SHIFT (right)"

    goto/16 :goto_0

    :pswitch_11
    const-string p1, "SHIFT (left)"

    goto/16 :goto_0

    :pswitch_12
    const-string p1, "ALT (right)"

    goto/16 :goto_0

    :pswitch_13
    const-string p1, "ALT (left)"

    goto/16 :goto_0

    :pswitch_14
    const-string p1, "."

    goto/16 :goto_0

    :pswitch_15
    const-string p1, ","

    goto/16 :goto_0

    :pswitch_16
    const-string p1, "Z"

    goto/16 :goto_0

    :pswitch_17
    const-string p1, "Y"

    goto/16 :goto_0

    :pswitch_18
    const-string p1, "X"

    goto/16 :goto_0

    :pswitch_19
    const-string p1, "W"

    goto/16 :goto_0

    :pswitch_1a
    const-string p1, "V"

    goto/16 :goto_0

    :pswitch_1b
    const-string p1, "U"

    goto/16 :goto_0

    :pswitch_1c
    const-string p1, "T"

    goto/16 :goto_0

    :pswitch_1d
    const-string p1, "S"

    goto/16 :goto_0

    :pswitch_1e
    const-string p1, "R"

    goto/16 :goto_0

    :pswitch_1f
    const-string p1, "Q"

    goto/16 :goto_0

    :pswitch_20
    const-string p1, "P"

    goto/16 :goto_0

    :pswitch_21
    const-string p1, "O"

    goto/16 :goto_0

    :pswitch_22
    const-string p1, "N"

    goto/16 :goto_0

    :pswitch_23
    const-string p1, "M"

    goto/16 :goto_0

    :pswitch_24
    const-string p1, "L"

    goto/16 :goto_0

    :pswitch_25
    const-string p1, "K"

    goto/16 :goto_0

    :pswitch_26
    const-string p1, "J"

    goto/16 :goto_0

    :pswitch_27
    const-string p1, "I"

    goto/16 :goto_0

    :pswitch_28
    const-string p1, "H"

    goto/16 :goto_0

    :pswitch_29
    const-string p1, "G"

    goto/16 :goto_0

    :pswitch_2a
    const-string p1, "F"

    goto/16 :goto_0

    :pswitch_2b
    const-string p1, "E"

    goto/16 :goto_0

    :pswitch_2c
    const-string p1, "D"

    goto/16 :goto_0

    :pswitch_2d
    const-string p1, "C"

    goto/16 :goto_0

    :pswitch_2e
    const-string p1, "B"

    goto/16 :goto_0

    :pswitch_2f
    const-string p1, "A"

    goto/16 :goto_0

    :pswitch_30
    const-string p1, "Volume DOWN"

    goto/16 :goto_0

    :pswitch_31
    const-string p1, "Volume UP"

    goto/16 :goto_0

    :pswitch_32
    const-string p1, "DPAD Center"

    goto/16 :goto_0

    :pswitch_33
    const-string p1, "DPAD Right"

    goto/16 :goto_0

    :pswitch_34
    const-string p1, "DPAD Left"

    goto :goto_0

    :pswitch_35
    const-string p1, "DPAD Down"

    goto :goto_0

    :pswitch_36
    const-string p1, "DPAD Up"

    goto :goto_0

    :pswitch_37
    const-string p1, "9"

    goto :goto_0

    :pswitch_38
    const-string p1, "8"

    goto :goto_0

    :pswitch_39
    const-string p1, "7"

    goto :goto_0

    :pswitch_3a
    const-string p1, "6"

    goto :goto_0

    :pswitch_3b
    const-string p1, "5"

    goto :goto_0

    :pswitch_3c
    const-string p1, "4"

    goto :goto_0

    :pswitch_3d
    const-string p1, "3"

    goto :goto_0

    :pswitch_3e
    const-string p1, "2"

    goto :goto_0

    :pswitch_3f
    const-string p1, "1"

    goto :goto_0

    :pswitch_40
    const-string p1, "0"

    goto :goto_0

    :cond_1
    const-string p1, "@"

    goto :goto_0

    :cond_2
    const-string p1, "/"

    goto :goto_0

    :cond_3
    const-string p1, "DEL"

    goto :goto_0

    :cond_4
    const-string p1, "ENTER"

    goto :goto_0

    :cond_5
    const-string p1, "CALL"

    goto :goto_0

    :cond_6
    const-string p1, "BACK"

    goto :goto_0

    :cond_7
    const-string p1, "SEARCH"

    goto :goto_0

    :cond_8
    const-string p1, "MENU"

    goto :goto_0

    :cond_9
    const-string p1, "FOCUS"

    goto :goto_0

    :cond_a
    const-string p1, ";"

    goto :goto_0

    :cond_b
    const-string p1, "CAMERA"

    goto :goto_0

    :cond_c
    const p1, 0x7f1000d5

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->z(Ljava/lang/CharSequence;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1d
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x60
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final q(Landroid/content/res/TypedArray;I)Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    invoke-virtual {p1, p2, p0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public final t(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->f(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/fastemulator/gba/settings/KeyMappingPreference;->D(I)V

    return-void
.end method
