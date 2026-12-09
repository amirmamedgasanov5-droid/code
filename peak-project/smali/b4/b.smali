.class public final synthetic Lb4/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/f;


# static fields
.field public static final b:Lb4/b;

.field public static final c:Lb4/b;


# instance fields
.field public final synthetic a:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lb4/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lb4/b;-><init>(I)V

    sput-object v0, Lb4/b;->b:Lb4/b;

    new-instance v0, Lb4/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lb4/b;-><init>(I)V

    sput-object v0, Lb4/b;->c:Lb4/b;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lb4/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lb4/b;->a:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/Boolean;

    check-cast p2, LZ3/g;

    sget-object v0, Lb4/d;->e:Lb4/c;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {p2, p1}, LZ3/g;->b(Z)LZ3/g;

    return-void

    :pswitch_0
    check-cast p1, Ljava/lang/String;

    check-cast p2, LZ3/g;

    sget-object v0, Lb4/d;->e:Lb4/c;

    invoke-interface {p2, p1}, LZ3/g;->a(Ljava/lang/String;)LZ3/g;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
