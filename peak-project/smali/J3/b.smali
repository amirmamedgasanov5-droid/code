.class public final LJ3/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LJ3/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Ljava/lang/Object;Ls3/g;Ls3/h;)Ls3/c;
    .locals 16

    move-object/from16 v0, p0

    iget v1, v0, LJ3/b;->a:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p5

    check-cast v1, Lt3/p;

    move-object/from16 v8, p6

    check-cast v8, Lt3/p;

    iget v2, v0, LJ3/b;->a:I

    sparse-switch v2, :sswitch_data_0

    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v2, "buildClient must be implemented"

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    :sswitch_0
    move-object/from16 v2, p4

    check-cast v2, Ls3/a;

    new-instance v9, Lz3/h;

    const/16 v5, 0x134

    move-object v2, v9

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v6, p3

    move-object v7, v1

    invoke-direct/range {v2 .. v8}, Lcom/google/android/gms/common/internal/a;-><init>(Landroid/content/Context;Landroid/os/Looper;ILP3/j5;Ls3/g;Ls3/h;)V

    goto :goto_0

    :sswitch_1
    move-object/from16 v6, p4

    check-cast v6, Lu3/k;

    new-instance v9, Lw3/c;

    move-object v2, v9

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object v7, v1

    invoke-direct/range {v2 .. v8}, Lw3/c;-><init>(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Lu3/k;Lt3/p;Lt3/p;)V

    goto :goto_0

    :sswitch_2
    move-object/from16 v2, p4

    check-cast v2, Lo3/n;

    new-instance v9, LJ3/f;

    move-object v2, v9

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object v6, v1

    move-object v7, v8

    invoke-direct/range {v2 .. v7}, LJ3/f;-><init>(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Lt3/p;Lt3/p;)V

    goto :goto_0

    :sswitch_3
    move-object/from16 v2, p4

    check-cast v2, Lo3/l;

    new-instance v9, LJ3/m;

    move-object v2, v9

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object v6, v1

    move-object v7, v8

    invoke-direct/range {v2 .. v7}, LJ3/m;-><init>(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Lt3/p;Lt3/p;)V

    :goto_0
    return-object v9

    :pswitch_0
    move-object/from16 v5, p4

    check-cast v5, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    new-instance v8, Lq3/e;

    move-object/from16 v6, p5

    check-cast v6, Lt3/p;

    move-object/from16 v7, p6

    check-cast v7, Lt3/p;

    move-object v1, v8

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct/range {v1 .. v7}, Lq3/e;-><init>(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;Lt3/p;Lt3/p;)V

    return-object v8

    :pswitch_1
    move-object/from16 v13, p4

    check-cast v13, Ln3/b;

    new-instance v1, LJ3/k;

    move-object/from16 v14, p5

    check-cast v14, Lt3/p;

    move-object/from16 v15, p6

    check-cast v15, Lt3/p;

    move-object v9, v1

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    invoke-direct/range {v9 .. v15}, LJ3/k;-><init>(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Ln3/b;Lt3/p;Lt3/p;)V

    return-object v1

    :pswitch_2
    invoke-static/range {p4 .. p4}, LA/f;->i(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    move-result-object v1

    throw v1

    :pswitch_3
    move-object/from16 v1, p4

    check-cast v1, LR3/a;

    new-instance v8, LS3/a;

    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v5, p3

    iget-object v1, v5, LP3/j5;->N:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v2, "com.google.android.gms.signin.internal.clientRequestedAccount"

    const/4 v3, 0x0

    invoke-virtual {v6, v2, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    if-eqz v1, :cond_0

    const-string v2, "com.google.android.gms.common.internal.ClientSettings.sessionId"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v6, v2, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_0
    const-string v1, "com.google.android.gms.signin.internal.offlineAccessRequested"

    const/4 v2, 0x0

    invoke-virtual {v6, v1, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "com.google.android.gms.signin.internal.idTokenRequested"

    invoke-virtual {v6, v1, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "com.google.android.gms.signin.internal.serverClientId"

    invoke-virtual {v6, v1, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "com.google.android.gms.signin.internal.usePromptModeForAuthCode"

    const/4 v4, 0x1

    invoke-virtual {v6, v1, v4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "com.google.android.gms.signin.internal.forceCodeForRefreshToken"

    invoke-virtual {v6, v1, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "com.google.android.gms.signin.internal.hostedDomain"

    invoke-virtual {v6, v1, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "com.google.android.gms.signin.internal.logSessionId"

    invoke-virtual {v6, v1, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "com.google.android.gms.signin.internal.waitForAccessTokenRefresh"

    invoke-virtual {v6, v1, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    move-object v1, v8

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v6

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, LS3/a;-><init>(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Landroid/os/Bundle;Ls3/g;Ls3/h;)V

    return-object v8

    :pswitch_4
    move-object/from16 v5, p3

    move-object/from16 v1, p4

    check-cast v1, Ls3/a;

    new-instance v8, LM3/t0;

    const/16 v4, 0x94

    move-object v1, v8

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/google/android/gms/common/internal/a;-><init>(Landroid/content/Context;Landroid/os/Looper;ILP3/j5;Ls3/g;Ls3/h;)V

    return-object v8

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x1 -> :sswitch_2
        0x7 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method
