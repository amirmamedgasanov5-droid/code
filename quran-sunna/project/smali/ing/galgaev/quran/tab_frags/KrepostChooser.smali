.class public Ling/galgaev/quran/tab_frags/KrepostChooser;
.super Landroidx/fragment/app/Fragment;
.source "KrepostChooser.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final KREPOST:Ljava/lang/String; = "pref_Krepost"


# instance fields
.field private final KREP_ALL:I

.field private final KREP_GROUP:I

.field private final KREP_PICZ:I

.field private final KREP_RABBANA:I

.field private final KREP_STARS:I

.field SUGGESTIONS:[Ljava/lang/String;

.field private btKrepAll:Landroid/widget/Button;

.field private btKrepGroup:Landroid/widget/Button;

.field private btKrepPicz:Landroid/widget/Button;

.field private btKrepRabbana:Landroid/widget/ImageButton;

.field private fTrans:Landroidx/fragment/app/FragmentTransaction;

.field private fragExList:Ling/galgaev/quran/fragments/KrepostExListFragment;

.field private fragGrid:Ling/galgaev/quran/fragments/KrepostGridFragment;

.field private fragList:Ling/galgaev/quran/fragments/KrepostAllListFragment;

.field private fragRabbana:Ling/galgaev/quran/fragments/CommonListExtFragment;

.field private mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

.field normalStateBackStyle:I

.field private pageCorector:[I

.field pressedStateBackStyle:I

.field private sPref:Landroid/content/SharedPreferences;

.field private tf:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x1

    .line 60
    iput v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->KREP_ALL:I

    const/4 v0, 0x2

    iput v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->KREP_GROUP:I

    const/4 v0, 0x3

    iput v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->KREP_PICZ:I

    const/4 v0, 0x4

    iput v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->KREP_STARS:I

    const/4 v0, 0x5

    iput v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->KREP_RABBANA:I

    const v0, 0x7f080239

    .line 246
    iput v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->pressedStateBackStyle:I

    const v0, 0x7f080233

    .line 281
    iput v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->normalStateBackStyle:I

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/tab_frags/KrepostChooser;)Landroidx/cursoradapter/widget/SimpleCursorAdapter;
    .locals 0

    .line 47
    iget-object p0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/tab_frags/KrepostChooser;)[I
    .locals 0

    .line 47
    iget-object p0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->pageCorector:[I

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/tab_frags/KrepostChooser;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Ling/galgaev/quran/tab_frags/KrepostChooser;->populateAdapter(Ljava/lang/String;)V

    return-void
.end method

.method private allStyle()V
    .locals 2

    .line 250
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->styleRESET()V

    .line 253
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepAll:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->pressedStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private firstVisualLoad()V
    .locals 4

    .line 160
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 162
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x2

    const-string v2, "krepostLastMenuType"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const v2, 0x7f0900f5

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 165
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->allStyle()V

    .line 166
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragList:Ling/galgaev/quran/fragments/KrepostAllListFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    :cond_0
    if-ne v0, v1, :cond_1

    .line 168
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragExList:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 169
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->groupStyle()V

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 171
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->piczStyle()V

    .line 172
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragGrid:Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    :cond_2
    const/4 v1, 0x5

    if-ne v0, v1, :cond_3

    .line 177
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->fromQuranStyle()V

    .line 178
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragRabbana:Ling/galgaev/quran/fragments/CommonListExtFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 181
    :cond_3
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private fromQuranStyle()V
    .locals 2

    .line 276
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->styleRESET()V

    .line 277
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepRabbana:Landroid/widget/ImageButton;

    const v1, 0x7f08028d

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    return-void
.end method

.method private groupStyle()V
    .locals 2

    .line 257
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->styleRESET()V

    .line 258
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepGroup:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->pressedStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private piczStyle()V
    .locals 2

    .line 263
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->styleRESET()V

    .line 264
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepPicz:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->pressedStateBackStyle:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private populateAdapter(Ljava/lang/String;)V
    .locals 7

    .line 360
    new-instance v0, Landroid/database/MatrixCursor;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const/4 v4, 0x1

    const-string v5, "Azkar"

    aput-object v5, v2, v4

    invoke-direct {v0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 361
    :goto_0
    iget-object v5, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->SUGGESTIONS:[Ljava/lang/String;

    array-length v6, v5

    if-ge v2, v6, :cond_1

    .line 365
    aget-object v5, v5, v2

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    new-array v5, v1, [Ljava/lang/Object;

    .line 366
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    iget-object v6, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->SUGGESTIONS:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-static {v6}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v6

    aput-object v6, v5, v4

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 368
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p1, v0}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    return-void
.end method

.method private searchMenu()V
    .locals 8

    .line 82
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0335f8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->SUGGESTIONS:[Ljava/lang/String;

    .line 83
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0337ad

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->pageCorector:[I

    const/4 v0, 0x1

    new-array v5, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Azkar"

    aput-object v2, v5, v1

    new-array v6, v0, [I

    const v0, 0x1020014

    aput v0, v6, v1

    .line 87
    new-instance v0, Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x1090003

    const/4 v4, 0x0

    const/4 v7, 0x2

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    return-void
.end method

.method private setButtomData(Landroid/widget/Button;)V
    .locals 2

    .line 153
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->tf:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void
.end method

.method private styleRESET()V
    .locals 2

    .line 284
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepAll:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->normalStateBackStyle:I

    .line 285
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 286
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepGroup:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->normalStateBackStyle:I

    .line 287
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 288
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepPicz:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->normalStateBackStyle:I

    .line 289
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 292
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepRabbana:Landroid/widget/ImageButton;

    iget v1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->normalStateBackStyle:I

    .line 293
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    return-void
.end method

.method public static themeAttributeToColor(ILandroid/content/Context;I)I
    .locals 1

    const/4 p2, 0x1

    new-array p2, p2, [I

    const/4 v0, 0x0

    aput p0, p2, v0

    .line 148
    invoke-virtual {p1, p2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    const p1, 0x106000c

    .line 149
    invoke-virtual {p0, v0, p1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 188
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 189
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 191
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v1, "krepostLastMenuType"

    const v2, 0x7f0900f5

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/16 p1, 0xc8

    const-string v3, "\u0414\u0443\'\u0430"

    .line 226
    invoke-virtual {p0, v3, p1}, Ling/galgaev/quran/tab_frags/KrepostChooser;->showToast(Ljava/lang/String;I)V

    .line 227
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->fromQuranStyle()V

    .line 229
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragRabbana:Ling/galgaev/quran/fragments/CommonListExtFragment;

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x5

    .line 230
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 211
    :pswitch_1
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->piczStyle()V

    .line 213
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragGrid:Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x3

    .line 214
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 203
    :pswitch_2
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->groupStyle()V

    .line 205
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragExList:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x2

    .line 206
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 195
    :pswitch_3
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->allStyle()V

    .line 197
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragList:Ling/galgaev/quran/fragments/KrepostAllListFragment;

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x1

    .line 198
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 241
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 242
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :pswitch_data_0
    .packed-switch 0x7f09006b
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->searchMenu()V

    .line 76
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 1

    const v0, 0x7f0d000c

    .line 298
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 299
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 107
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const/4 v0, 0x0

    const-string v1, "pref_Krepost"

    invoke-virtual {p3, v1, v0}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->sPref:Landroid/content/SharedPreferences;

    .line 112
    new-instance p3, Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-direct {p3}, Ling/galgaev/quran/fragments/KrepostExListFragment;-><init>()V

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragExList:Ling/galgaev/quran/fragments/KrepostExListFragment;

    .line 113
    new-instance p3, Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-direct {p3}, Ling/galgaev/quran/fragments/KrepostGridFragment;-><init>()V

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragGrid:Ling/galgaev/quran/fragments/KrepostGridFragment;

    .line 114
    new-instance p3, Ling/galgaev/quran/fragments/KrepostAllListFragment;

    invoke-direct {p3}, Ling/galgaev/quran/fragments/KrepostAllListFragment;-><init>()V

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragList:Ling/galgaev/quran/fragments/KrepostAllListFragment;

    const p3, 0x7f0334d2

    .line 116
    invoke-static {p3}, Ling/galgaev/quran/fragments/CommonListExtFragment;->newInstance(I)Ling/galgaev/quran/fragments/CommonListExtFragment;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->fragRabbana:Ling/galgaev/quran/fragments/CommonListExtFragment;

    const p3, 0x7f0c0079

    .line 118
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 120
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    sget-object p3, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_15:Ljava/lang/String;

    invoke-static {p2, p3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->tf:Landroid/graphics/Typeface;

    const p2, 0x7f09006b

    .line 122
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepAll:Landroid/widget/Button;

    .line 123
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepAll:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/tab_frags/KrepostChooser;->setButtomData(Landroid/widget/Button;)V

    const p2, 0x7f09006c

    .line 124
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepGroup:Landroid/widget/Button;

    .line 125
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepGroup:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/tab_frags/KrepostChooser;->setButtomData(Landroid/widget/Button;)V

    const p2, 0x7f09006d

    .line 126
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepPicz:Landroid/widget/Button;

    .line 127
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepPicz:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/tab_frags/KrepostChooser;->setButtomData(Landroid/widget/Button;)V

    const p2, 0x7f09006e

    .line 131
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepRabbana:Landroid/widget/ImageButton;

    .line 132
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->btKrepRabbana:Landroid/widget/ImageButton;

    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const p3, 0x7f0401e2

    const v0, 0x7f080233

    invoke-static {p3, p2, v0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->themeAttributeToColor(ILandroid/content/Context;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->normalStateBackStyle:I

    .line 136
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const p3, 0x7f0401e3

    const v0, 0x7f080239

    invoke-static {p3, p2, v0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->themeAttributeToColor(ILandroid/content/Context;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->pressedStateBackStyle:I

    .line 139
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->firstVisualLoad()V

    const/4 p2, 0x1

    .line 141
    invoke-virtual {p0, p2}, Ling/galgaev/quran/tab_frags/KrepostChooser;->setHasOptionsMenu(Z)V

    return-object p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 375
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f09011a

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    const v1, 0x7f090123

    if-eq v0, v1, :cond_1

    const v1, 0x7f090158

    if-eq v0, v1, :cond_0

    goto/16 :goto_0

    .line 391
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v0, v0, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;

    if-eqz v0, :cond_4

    .line 394
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v1, "pref_Common"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 395
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x2

    const-string v2, "starsLastMenuInBox"

    .line 396
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 397
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 400
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;->showStarsFragment()V

    goto :goto_0

    .line 379
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "start_page_pos"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 381
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 382
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v2, "page"

    .line 383
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 384
    invoke-virtual {p0, v1}, Ling/galgaev/quran/tab_frags/KrepostChooser;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 407
    :cond_2
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 408
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v1, "ing.galgaev.quran_preferences"

    .line 407
    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "isUserAddDuaEnable"

    .line 409
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 412
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/KrepostAddDua_Activity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 413
    invoke-virtual {p0, v0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_3
    const/16 v0, 0x96

    const-string v1, "\u041d\u0430\u0445\u043e\u0434\u0438\u0442\u0441\u044f \u0432 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u043a\u0435"

    .line 415
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->showToast(Ljava/lang/String;I)V

    .line 426
    :cond_4
    :goto_0
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)V
    .locals 1

    .line 305
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onPrepareOptionsMenu(Landroid/view/Menu;)V

    const v0, 0x7f090036

    .line 306
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-static {p1}, Landroidx/core/view/MenuItemCompat;->getActionView(Landroid/view/MenuItem;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/SearchView;

    .line 307
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/KrepostChooser;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setSuggestionsAdapter(Landroidx/cursoradapter/widget/CursorAdapter;)V

    const/4 v0, 0x0

    .line 308
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setIconifiedByDefault(Z)V

    .line 311
    new-instance v0, Ling/galgaev/quran/tab_frags/KrepostChooser$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/KrepostChooser$1;-><init>(Ling/galgaev/quran/tab_frags/KrepostChooser;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setOnSuggestionListener(Landroidx/appcompat/widget/SearchView$OnSuggestionListener;)V

    .line 342
    new-instance v0, Ling/galgaev/quran/tab_frags/KrepostChooser$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/KrepostChooser$2;-><init>(Ling/galgaev/quran/tab_frags/KrepostChooser;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/SearchView$OnQueryTextListener;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 100
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    return-void
.end method

.method public showToast(Ljava/lang/String;I)V
    .locals 3

    .line 432
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/KrepostChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/16 v2, 0x50

    invoke-direct {v0, v1, p1, v2, p2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method
