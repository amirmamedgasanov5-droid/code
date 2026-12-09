.class public final LV/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final synthetic a:LV/b;

.field public static final b:LR/i0;

.field public static final c:LV/a;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LV/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LV/b;->a:LV/b;

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-static {v0, v0, v1, v2}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LV/b;->b:LR/i0;

    new-instance v0, LV/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LV/b;->c:LV/a;

    return-void
.end method
