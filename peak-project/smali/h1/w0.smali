.class public final Lh1/w0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LB4/h;
.implements Lv1/l;


# static fields
.field public static final synthetic I:Lh1/w0;

.field public static final J:LL2/a;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lh1/w0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lh1/w0;->I:Lh1/w0;

    new-instance v0, LL2/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LL2/a;-><init>(I)V

    sput-object v0, Lh1/w0;->J:LL2/a;

    return-void
.end method
