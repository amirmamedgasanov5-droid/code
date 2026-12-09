.class public final La1/b;
.super LD0/l;
.source "SourceFile"


# static fields
.field public static final J:La1/b;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, La1/b;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, v2, v1}, LD0/l;-><init>(ILjava/lang/String;)V

    sput-object v0, La1/b;->J:La1/b;

    return-void
.end method
