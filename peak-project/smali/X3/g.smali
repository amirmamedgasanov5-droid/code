.class public final synthetic LX3/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ld4/a;


# static fields
.field public static final b:LX3/g;

.field public static final c:LX3/g;


# instance fields
.field public final synthetic a:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, LX3/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LX3/g;-><init>(I)V

    sput-object v0, LX3/g;->b:LX3/g;

    new-instance v0, LX3/g;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LX3/g;-><init>(I)V

    sput-object v0, LX3/g;->c:LX3/g;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LX3/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    iget v0, p0, LX3/g;->a:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    return-object v0

    :pswitch_0
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
