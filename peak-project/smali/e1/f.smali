.class public abstract Le1/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lf1/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, Le1/e;->J:Le1/e;

    new-instance v1, Lf1/f;

    invoke-direct {v1, v0}, Lf1/f;-><init>(LK4/a;)V

    sput-object v1, Le1/f;->a:Lf1/f;

    return-void
.end method
