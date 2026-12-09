.class public abstract LO3/z4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Ljava/lang/String;Ljava/lang/String;)Lb2/e;
    .locals 3

    :try_start_0
    new-instance v0, Lb2/d;

    new-instance v1, Lc2/a;

    const/16 v2, 0x1a

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lb2/d;-><init>(Lc2/a;Ljava/lang/CharSequence;)V

    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_ABORT_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lc2/a;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_0
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_CONSTRAINT_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Lc2/a;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_1
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_DATA_CLONE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_DATA_CLONE_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_2
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_DATA_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Lc2/a;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_3
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_ENCODING_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Lc2/a;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_4
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_HIERARCHY_REQUEST_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_HIERARCHY_REQUEST_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_5
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_IN_USE_ATTRIBUTE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_IN_USE_ATTRIBUTE_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_6
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_INVALID_CHARACTER_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_INVALID_CHARACTER_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_7
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_INVALID_MODIFICATION_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_INVALID_MODIFICATION_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_8
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_INVALID_NODE_TYPE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_INVALID_NODE_TYPE_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_9
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_INVALID_STATE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    new-instance v1, Lc2/a;

    const/16 v2, 0xa

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_a
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NAMESPACE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_NAMESPACE_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_b
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NETWORK_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    new-instance v1, Lc2/a;

    const/16 v2, 0xc

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_c
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NO_MODIFICATION_ALLOWED_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_NO_MODIFICATION_ALLOWED_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_d
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NOT_ALLOWED_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    new-instance v1, Lc2/a;

    const/16 v2, 0xe

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_e
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NOT_FOUND_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_NOT_FOUND_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_f
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NOT_READABLE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    new-instance v1, Lc2/a;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_10
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NOT_SUPPORTED_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    new-instance v1, Lc2/a;

    const/16 v2, 0x11

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_11
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_OPERATION_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_OPERATION_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_12
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_OPT_OUT_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_OPT_OUT_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_13
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_QUOTA_EXCEEDED_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_QUOTA_EXCEEDED_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_14
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_READ_ONLY_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_READ_ONLY_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_15
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_SECURITY_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    new-instance v1, Lc2/a;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_16
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_SYNTAX_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_SYNTAX_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_17
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_TIMEOUT_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    new-instance v1, Lc2/a;

    const/16 v2, 0x18

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_18
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_TRANSACTION_INACTIVE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_TRANSACTION_INACTIVE_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_19
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_UNKNOWN_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    new-instance v1, Lc2/a;

    const/16 v2, 0x1a

    invoke-direct {v1, v2}, Lc2/a;-><init>(I)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_1a
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_VERSION_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_VERSION_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_1b
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_WRONG_DOCUMENT_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    new-instance v1, Lc2/a;

    const-string v2, "androidx.credentials.TYPE_WRONG_DOCUMENT_ERROR"

    invoke-direct {v1, v2}, Lc2/a;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1, v0}, LO3/y4;->a(Lc2/a;Ljava/lang/String;Lb2/d;)Ljava/lang/Exception;

    move-result-object v0

    :goto_0
    check-cast v0, Lb2/e;

    goto :goto_1

    :cond_1c
    new-instance v0, Le2/a;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
    :try_end_0
    .catch Le2/a; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    new-instance v0, Lb2/d;

    invoke-direct {v0, p0, p1}, Lb2/d;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-object v0
.end method
