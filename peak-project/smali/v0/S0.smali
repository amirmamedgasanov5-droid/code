.class public final Lv0/S0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;
.implements LL4/a;


# instance fields
.field public final I:Lv0/C0;

.field public final J:I

.field public final K:Lv0/b;


# direct methods
.method public constructor <init>(Lv0/C0;ILv0/M;Lv0/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/S0;->I:Lv0/C0;

    iput p2, p0, Lv0/S0;->J:I

    iput-object p4, p0, Lv0/S0;->K:Lv0/b;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 5

    new-instance v0, Lv0/L;

    iget-object v1, p0, Lv0/S0;->K:Lv0/b;

    iget-object v2, p0, Lv0/S0;->I:Lv0/C0;

    iget v3, p0, Lv0/S0;->J:I

    const/4 v4, 0x0

    invoke-direct {v0, v2, v3, v4, v1}, Lv0/L;-><init>(Lv0/C0;ILv0/M;Lv0/b;)V

    return-object v0
.end method
