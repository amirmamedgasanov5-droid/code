.class public abstract Lh1/S0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh1/R0;


# static fields
.field public static final a:Lv0/g0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, La1/y;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, La1/y;-><init>(I)V

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    sput-object v0, Lh1/S0;->a:Lv0/g0;

    return-void
.end method
