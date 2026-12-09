.class public final Lo2/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lo2/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lo2/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lo2/c;->a:Lo2/c;

    return-void
.end method
