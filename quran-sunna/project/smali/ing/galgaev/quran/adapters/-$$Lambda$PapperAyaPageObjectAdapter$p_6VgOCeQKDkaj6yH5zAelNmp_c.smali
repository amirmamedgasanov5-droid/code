.class public final synthetic Ling/galgaev/quran/adapters/-$$Lambda$PapperAyaPageObjectAdapter$p_6VgOCeQKDkaj6yH5zAelNmp_c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

.field private final synthetic f$1:I

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/adapters/-$$Lambda$PapperAyaPageObjectAdapter$p_6VgOCeQKDkaj6yH5zAelNmp_c;->f$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    iput p2, p0, Ling/galgaev/quran/adapters/-$$Lambda$PapperAyaPageObjectAdapter$p_6VgOCeQKDkaj6yH5zAelNmp_c;->f$1:I

    iput p3, p0, Ling/galgaev/quran/adapters/-$$Lambda$PapperAyaPageObjectAdapter$p_6VgOCeQKDkaj6yH5zAelNmp_c;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Ling/galgaev/quran/adapters/-$$Lambda$PapperAyaPageObjectAdapter$p_6VgOCeQKDkaj6yH5zAelNmp_c;->f$0:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    iget v1, p0, Ling/galgaev/quran/adapters/-$$Lambda$PapperAyaPageObjectAdapter$p_6VgOCeQKDkaj6yH5zAelNmp_c;->f$1:I

    iget v2, p0, Ling/galgaev/quran/adapters/-$$Lambda$PapperAyaPageObjectAdapter$p_6VgOCeQKDkaj6yH5zAelNmp_c;->f$2:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->lambda$refreshPage$0$PapperAyaPageObjectAdapter(II)V

    return-void
.end method
