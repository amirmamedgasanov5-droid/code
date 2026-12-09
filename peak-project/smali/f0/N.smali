.class public abstract Lf0/N;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lh4/c;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget v0, Lf0/M;->J:I

    new-instance v0, Lf0/L;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lf0/L;-><init>(I)V

    new-instance v1, Lh4/c;

    const/16 v2, 0x13

    invoke-direct {v1, v2, v0}, Lh4/c;-><init>(ILjava/lang/Object;)V

    sput-object v1, Lf0/N;->a:Lh4/c;

    return-void
.end method
