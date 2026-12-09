.class public abstract Le1/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Le1/l;

.field public static final b:Le1/l;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Le1/l;

    sget-object v1, Le1/a;->I:Le1/a;

    invoke-direct {v0, v1}, Le1/l;-><init>(LK4/e;)V

    sput-object v0, Le1/c;->a:Le1/l;

    new-instance v0, Le1/l;

    sget-object v1, Le1/b;->I:Le1/b;

    invoke-direct {v0, v1}, Le1/l;-><init>(LK4/e;)V

    sput-object v0, Le1/c;->b:Le1/l;

    return-void
.end method
