.class public final La1/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LH0/o;


# instance fields
.field public a:LG1/g;

.field public b:LV2/w0;

.field public c:Z

.field public final d:LI0/a;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LI0/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p0, v0, LI0/a;->L:Ljava/lang/Object;

    sget-object v1, La1/v;->I:La1/v;

    iput-object v1, v0, LI0/a;->J:Ljava/lang/Object;

    iput-object v0, p0, La1/x;->d:LI0/a;

    return-void
.end method
