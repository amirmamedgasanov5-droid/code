.class public abstract La0/v;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:La0/n;


# direct methods
.method static constructor <clinit>()V
    .locals 21

    new-instance v5, La0/u;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    sget-object v12, Ly4/s;->I:Ly4/s;

    sget-object v17, LV/v0;->I:LV/v0;

    sget-object v0, LB4/j;->I:LB4/j;

    invoke-static {v0}, LU4/y;->a(LB4/i;)LZ4/d;

    move-result-object v8

    invoke-static {}, LO3/y;->a()LD1/d;

    move-result-object v9

    const/16 v0, 0xf

    const/4 v1, 0x0

    invoke-static {v1, v1, v0}, LD1/b;->b(III)J

    move-result-wide v10

    new-instance v20, La0/n;

    move-object/from16 v0, v20

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v19, 0x0

    invoke-direct/range {v0 .. v19}, La0/n;-><init>(La0/o;IZFLe1/M;FZLU4/w;LD1/c;JLjava/util/List;IIIZLV/v0;II)V

    sput-object v20, La0/v;->a:La0/n;

    return-void
.end method

.method public static final a(Lv0/r;)La0/s;
    .locals 5

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v2, La0/s;->x:Lo0/p;

    invoke-virtual {p0, v0}, Lv0/r;->d(I)Z

    move-result v3

    invoke-virtual {p0, v0}, Lv0/r;->d(I)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {p0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_0

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v4, v3, :cond_1

    :cond_0
    new-instance v4, La0/t;

    invoke-direct {v4, v0, v0}, La0/t;-><init>(II)V

    invoke-virtual {p0, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v4, LK4/a;

    invoke-static {v1, v2, v4, p0, v0}, LE0/p;->c([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, La0/s;

    return-object p0
.end method
