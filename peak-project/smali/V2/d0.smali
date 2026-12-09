.class public final synthetic LV2/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:Z

.field public final synthetic L:Z

.field public final synthetic M:Z

.field public final synthetic N:Z

.field public final synthetic O:Z

.field public final synthetic P:LK4/a;

.field public final synthetic Q:I

.field public final synthetic R:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/d0;->I:Ljava/lang/String;

    iput-object p2, p0, LV2/d0;->J:Ljava/lang/String;

    iput-boolean p3, p0, LV2/d0;->K:Z

    iput-boolean p4, p0, LV2/d0;->L:Z

    iput-boolean p5, p0, LV2/d0;->M:Z

    iput-boolean p6, p0, LV2/d0;->N:Z

    iput-boolean p7, p0, LV2/d0;->O:Z

    iput-object p8, p0, LV2/d0;->P:LK4/a;

    iput p9, p0, LV2/d0;->Q:I

    iput p10, p0, LV2/d0;->R:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    move-object v8, p1

    check-cast v8, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LV2/d0;->Q:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v9

    iget-object v0, p0, LV2/d0;->I:Ljava/lang/String;

    iget-object v7, p0, LV2/d0;->P:LK4/a;

    iget v10, p0, LV2/d0;->R:I

    iget-object v1, p0, LV2/d0;->J:Ljava/lang/String;

    iget-boolean v2, p0, LV2/d0;->K:Z

    iget-boolean v3, p0, LV2/d0;->L:Z

    iget-boolean v4, p0, LV2/d0;->M:Z

    iget-boolean v5, p0, LV2/d0;->N:Z

    iget-boolean v6, p0, LV2/d0;->O:Z

    invoke-static/range {v0 .. v10}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
