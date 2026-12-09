.class public abstract Lk0/j;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD0/g;

.field public static final b:LD0/g;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget-object v0, Lk0/i;->K:Lk0/i;

    new-instance v1, LD0/g;

    const v2, 0x25ecfd93

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, Lk0/j;->a:LD0/g;

    sget-object v0, Lk0/i;->J:Lk0/i;

    new-instance v1, LD0/g;

    const v2, -0x50ee6e26

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, Lk0/j;->b:LD0/g;

    return-void
.end method
