.class public final Ls2/a;
.super Ls2/b;
.source "SourceFile"


# static fields
.field public static final b:Ls2/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ls2/a;

    invoke-direct {v0}, Ls2/b;-><init>()V

    sput-object v0, Ls2/a;->b:Ls2/a;

    return-void
.end method
