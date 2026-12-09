.class public abstract Li4/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[Lr3/c;

.field public static final b:Lr3/c;

.field public static final c:LN3/l;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    const/4 v0, 0x0

    new-array v0, v0, [Lr3/c;

    sput-object v0, Li4/i;->a:[Lr3/c;

    new-instance v0, Lr3/c;

    const-string v1, "vision.barcode"

    const-wide/16 v2, 0x1

    invoke-direct {v0, v1, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v1, Lr3/c;

    const-string v4, "vision.custom.ica"

    invoke-direct {v1, v4, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v4, Lr3/c;

    const-string v5, "vision.face"

    invoke-direct {v4, v5, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v5, Lr3/c;

    const-string v6, "vision.ica"

    invoke-direct {v5, v6, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v6, Lr3/c;

    const-string v7, "vision.ocr"

    invoke-direct {v6, v7, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    sput-object v6, Li4/i;->b:Lr3/c;

    new-instance v7, Lr3/c;

    const-string v8, "mlkit.langid"

    invoke-direct {v7, v8, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v8, Lr3/c;

    const-string v9, "mlkit.nlclassifier"

    invoke-direct {v8, v9, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v9, Lr3/c;

    const-string v10, "tflite_dynamite"

    invoke-direct {v9, v10, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v11, Lr3/c;

    const-string v12, "mlkit.barcode.ui"

    invoke-direct {v11, v12, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v12, Lr3/c;

    const-string v13, "mlkit.smartreply"

    invoke-direct {v12, v13, v2, v3}, Lr3/c;-><init>(Ljava/lang/String;J)V

    new-instance v2, LF0/A;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, LF0/A;-><init>(I)V

    const-string v3, "barcode"

    invoke-virtual {v2, v3, v0}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v3, "custom_ica"

    invoke-virtual {v2, v3, v1}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v3, "face"

    invoke-virtual {v2, v3, v4}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v3, "ica"

    invoke-virtual {v2, v3, v5}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v3, "ocr"

    invoke-virtual {v2, v3, v6}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v3, "langid"

    invoke-virtual {v2, v3, v7}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v3, "nlclassifier"

    invoke-virtual {v2, v3, v8}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    invoke-virtual {v2, v10, v9}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v3, "barcode_ui"

    invoke-virtual {v2, v3, v11}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v3, "smart_reply"

    invoke-virtual {v2, v3, v12}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    iget-object v3, v2, LF0/A;->K:Ljava/lang/Object;

    check-cast v3, LN3/e;

    if-nez v3, :cond_3

    iget v3, v2, LF0/A;->I:I

    iget-object v10, v2, LF0/A;->J:Ljava/lang/Object;

    check-cast v10, [Ljava/lang/Object;

    invoke-static {v3, v10, v2}, LN3/l;->a(I[Ljava/lang/Object;LF0/A;)LN3/l;

    move-result-object v3

    iget-object v2, v2, LF0/A;->K:Ljava/lang/Object;

    check-cast v2, LN3/e;

    if-nez v2, :cond_2

    sput-object v3, Li4/i;->c:LN3/l;

    new-instance v2, LF0/A;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, LF0/A;-><init>(I)V

    const-string v3, "com.google.android.gms.vision.barcode"

    invoke-virtual {v2, v3, v0}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v0, "com.google.android.gms.vision.custom.ica"

    invoke-virtual {v2, v0, v1}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v0, "com.google.android.gms.vision.face"

    invoke-virtual {v2, v0, v4}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v0, "com.google.android.gms.vision.ica"

    invoke-virtual {v2, v0, v5}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v0, "com.google.android.gms.vision.ocr"

    invoke-virtual {v2, v0, v6}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v0, "com.google.android.gms.mlkit.langid"

    invoke-virtual {v2, v0, v7}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v0, "com.google.android.gms.mlkit.nlclassifier"

    invoke-virtual {v2, v0, v8}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v0, "com.google.android.gms.tflite_dynamite"

    invoke-virtual {v2, v0, v9}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    const-string v0, "com.google.android.gms.mlkit_smartreply"

    invoke-virtual {v2, v0, v12}, LF0/A;->k(Ljava/lang/String;Lr3/c;)V

    iget-object v0, v2, LF0/A;->K:Ljava/lang/Object;

    check-cast v0, LN3/e;

    if-nez v0, :cond_1

    iget v0, v2, LF0/A;->I:I

    iget-object v1, v2, LF0/A;->J:Ljava/lang/Object;

    check-cast v1, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, LN3/l;->a(I[Ljava/lang/Object;LF0/A;)LN3/l;

    iget-object v0, v2, LF0/A;->K:Ljava/lang/Object;

    check-cast v0, LN3/e;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, LN3/e;->a()Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :cond_1
    invoke-virtual {v0}, LN3/e;->a()Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :cond_2
    invoke-virtual {v2}, LN3/e;->a()Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :cond_3
    invoke-virtual {v3}, LN3/e;->a()Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 7

    const/4 v0, 0x1

    const-string v1, "com.google.android.gms"

    sget-object v2, LN3/d;->J:LN3/b;

    const-string v2, "ocr"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, LO3/e3;->a(I[Ljava/lang/Object;)V

    new-instance v3, LN3/g;

    invoke-direct {v3, v0, v2}, LN3/g;-><init>(I[Ljava/lang/Object;)V

    sget-object v2, Lr3/e;->b:Lr3/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v2, Lr3/f;->e:I

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    iget v4, v4, Landroid/content/pm/PackageInfo;->versionCode:I

    goto :goto_0

    :catch_0
    const-string v4, "GooglePlayServicesUtil"

    const-string v5, "Google Play services is missing."

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move v4, v2

    :goto_0
    const v5, 0xd33d260

    if-lt v4, v5, :cond_1

    iget v1, v3, LN3/g;->L:I

    new-array v4, v1, [Lr3/c;

    :goto_1
    if-ge v2, v1, :cond_0

    invoke-virtual {v3, v2}, LN3/g;->get(I)Ljava/lang/Object;

    move-result-object v5

    sget-object v6, Li4/i;->c:LN3/l;

    invoke-virtual {v6, v5}, LN3/l;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr3/c;

    invoke-static {v5}, Lu3/s;->f(Ljava/lang/Object;)V

    aput-object v5, v4, v2

    add-int/2addr v2, v0

    goto :goto_1

    :cond_0
    invoke-static {p0, v4}, Li4/i;->b(Landroid/content/Context;[Lr3/c;)V

    goto :goto_2

    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.google.android.gms.vision.DependencyBroadcastReceiverProxy"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.google.android.gms.vision.DEPENDENCY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, ","

    invoke-static {v1, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google.android.gms.vision.DEPENDENCIES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const-string v2, "requester_app_package"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :goto_2
    return-void
.end method

.method public static b(Landroid/content/Context;[Lr3/c;)V
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Li4/q;

    invoke-direct {v1, p1}, Li4/q;-><init>([Lr3/c;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const/4 v1, 0x1

    xor-int/2addr p1, v1

    const-string v2, "APIs must not be empty."

    invoke-static {v2, p1}, Lu3/s;->a(Ljava/lang/String;Z)V

    new-instance p1, Lz3/g;

    sget-object v7, Ls3/b;->g:Ls3/a;

    sget-object v8, Ls3/e;->c:Ls3/e;

    const/4 v5, 0x0

    sget-object v6, Lz3/g;->k:Lk/t;

    move-object v3, p1

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Ls3/f;-><init>(Landroid/content/Context;Landroidx/credentials/playservices/HiddenActivity;Lk/t;Ls3/b;Ls3/e;)V

    new-instance p0, Ljava/util/TreeSet;

    sget-object v2, Lz3/b;->I:Lz3/b;

    invoke-direct {p0, v2}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ls3/j;

    invoke-interface {v2}, Ls3/j;->c()[Lr3/c;

    move-result-object v2

    invoke-static {p0, v2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance v0, Lz3/a;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 p0, 0x0

    invoke-direct {v0, v2, v1, p0, p0}, Lz3/a;-><init>(Ljava/util/ArrayList;ZLjava/lang/String;Ljava/lang/String;)V

    iget-object p0, v0, Lz3/a;->I:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const/4 v2, 0x0

    if-eqz p0, :cond_1

    new-instance p0, Ly3/c;

    invoke-direct {p0, v2, v2}, Ly3/c;-><init>(IZ)V

    new-instance p1, LT3/j;

    invoke-direct {p1}, LT3/j;-><init>()V

    invoke-virtual {p1, p0}, LT3/j;->g(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    invoke-static {}, Lt3/l;->b()Lt3/l;

    move-result-object p0

    sget-object v3, LK3/b;->c:Lr3/c;

    filled-new-array {v3}, [Lr3/c;

    move-result-object v3

    iput-object v3, p0, Lt3/l;->a:[Lr3/c;

    iput-boolean v1, p0, Lt3/l;->b:Z

    const/16 v1, 0x6aa8

    iput v1, p0, Lt3/l;->c:I

    new-instance v1, Lr/l;

    invoke-direct {v1, p1, v0}, Lr/l;-><init>(Lz3/g;Lz3/a;)V

    iput-object v1, p0, Lt3/l;->d:Ljava/lang/Object;

    invoke-virtual {p0}, Lt3/l;->a()Lt3/l;

    move-result-object p0

    invoke-virtual {p1, v2, p0}, Ls3/f;->b(ILt3/l;)LT3/j;

    move-result-object p1

    :goto_1
    new-instance p0, LN3/v;

    const/16 v0, 0xd

    invoke-direct {p0, v0}, LN3/v;-><init>(I)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LT3/f;->a:LT3/i;

    invoke-virtual {p1, v0, p0}, LT3/j;->a(Ljava/util/concurrent/Executor;LT3/c;)V

    return-void
.end method
