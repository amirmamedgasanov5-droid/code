.class public abstract LD4/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD4/f;

.field public static b:LD4/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LD4/f;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, LD4/f;-><init>(Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    sput-object v0, LD4/g;->a:LD4/f;

    return-void
.end method
