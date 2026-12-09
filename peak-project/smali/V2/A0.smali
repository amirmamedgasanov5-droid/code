.class public final synthetic LV2/A0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:Z

.field public final synthetic K:LK4/a;

.field public final synthetic L:I

.field public final synthetic M:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ZLK4/a;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/A0;->I:Ljava/lang/String;

    iput-boolean p2, p0, LV2/A0;->J:Z

    iput-object p3, p0, LV2/A0;->K:LK4/a;

    iput p4, p0, LV2/A0;->L:I

    iput p5, p0, LV2/A0;->M:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    move-object v3, p1

    check-cast v3, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LV2/A0;->L:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v4

    iget-object v0, p0, LV2/A0;->I:Ljava/lang/String;

    iget-object v2, p0, LV2/A0;->K:LK4/a;

    iget v5, p0, LV2/A0;->M:I

    iget-boolean v1, p0, LV2/A0;->J:Z

    invoke-static/range {v0 .. v5}, LV2/S0;->a(Ljava/lang/String;ZLK4/a;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
