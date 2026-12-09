.class public final Lu4/d;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final synthetic a:Lu4/d;

.field public static final b:Lu4/e;

.field public static final c:Lu4/c;

.field public static final d:Lu4/f;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lu4/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lu4/d;->a:Lu4/d;

    new-instance v0, Lu4/e;

    invoke-direct {v0}, Lu4/e;-><init>()V

    sput-object v0, Lu4/d;->b:Lu4/e;

    new-instance v0, Lu4/c;

    invoke-direct {v0}, Lu4/c;-><init>()V

    sput-object v0, Lu4/d;->c:Lu4/c;

    new-instance v0, Lu4/f;

    invoke-direct {v0}, Lu4/f;-><init>()V

    sput-object v0, Lu4/d;->d:Lu4/f;

    return-void
.end method
