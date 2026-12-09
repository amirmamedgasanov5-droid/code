.class public Ling/galgaev/quran/tab_frags/HadisChooser;
.super Landroidx/fragment/app/Fragment;
.source "HadisChooser.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final KREPOST:Ljava/lang/String; = "pref_Krepost"


# instance fields
.field private final HADIS_BUHARI:I

.field private final HADIS_MUSLIM:I

.field private final HADIS_NAVAVI:I

.field private final HADIS_STARS:I

.field private final KREP_RABBANA:I

.field SUGGESTIONS:[Ljava/lang/String;

.field private btKrepAll:Landroid/widget/Button;

.field private btKrepGroup:Landroid/widget/Button;

.field private btKrepPicz:Landroid/widget/Button;

.field private btKrepRabbana:Landroid/widget/ImageButton;

.field color:I

.field defualtStyle:I

.field private fTrans:Landroidx/fragment/app/FragmentTransaction;

.field private fragBuhari:Ling/galgaev/quran/fragments/KrepostExListFragment;

.field private fragMuslim:Ling/galgaev/quran/fragments/KrepostGridFragment;

.field private fragNavavi:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

.field private fragRabbana:Ling/galgaev/quran/fragments/CommonListExtFragment;

.field private mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

.field private pageCorector:[I

.field private sPref:Landroid/content/SharedPreferences;

.field private tf:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x1

    .line 53
    iput v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->HADIS_NAVAVI:I

    const/4 v0, 0x2

    iput v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->HADIS_BUHARI:I

    const/4 v0, 0x3

    iput v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->HADIS_MUSLIM:I

    const/4 v0, 0x4

    iput v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->HADIS_STARS:I

    const/4 v0, 0x5

    iput v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->KREP_RABBANA:I

    const v0, 0x7f080239

    .line 228
    iput v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->color:I

    const v0, 0x7f080233

    .line 263
    iput v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->defualtStyle:I

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/tab_frags/HadisChooser;)Landroidx/cursoradapter/widget/SimpleCursorAdapter;
    .locals 0

    .line 40
    iget-object p0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/tab_frags/HadisChooser;)[I
    .locals 0

    .line 40
    iget-object p0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->pageCorector:[I

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/tab_frags/HadisChooser;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Ling/galgaev/quran/tab_frags/HadisChooser;->populateAdapter(Ljava/lang/String;)V

    return-void
.end method

.method private allStyle()V
    .locals 2

    .line 232
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->styleRESET()V

    .line 235
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepAll:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->color:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private firstVisualLoad()V
    .locals 4

    .line 142
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 144
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x2

    const-string v2, "krepostLastMenuType"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const v2, 0x7f0900f5

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 147
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->allStyle()V

    .line 148
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragNavavi:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    :cond_0
    if-ne v0, v1, :cond_1

    .line 150
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragBuhari:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 151
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->groupStyle()V

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 153
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->piczStyle()V

    .line 154
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragMuslim:Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    :cond_2
    const/4 v1, 0x5

    if-ne v0, v1, :cond_3

    .line 159
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->fromQuranStyle()V

    .line 160
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragRabbana:Ling/galgaev/quran/fragments/CommonListExtFragment;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 163
    :cond_3
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private fromQuranStyle()V
    .locals 2

    .line 258
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->styleRESET()V

    .line 259
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepRabbana:Landroid/widget/ImageButton;

    const v1, 0x7f08028d

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    return-void
.end method

.method private groupStyle()V
    .locals 2

    .line 239
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->styleRESET()V

    .line 240
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepGroup:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->color:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private piczStyle()V
    .locals 2

    .line 245
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->styleRESET()V

    .line 246
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepPicz:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->color:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private populateAdapter(Ljava/lang/String;)V
    .locals 7

    .line 335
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

    .line 336
    :goto_0
    iget-object v5, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->SUGGESTIONS:[Ljava/lang/String;

    array-length v6, v5

    if-ge v2, v6, :cond_1

    .line 340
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

    .line 341
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    iget-object v6, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->SUGGESTIONS:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-static {v6}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v6

    aput-object v6, v5, v4

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 343
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p1, v0}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    return-void
.end method

.method private searchMenu()V
    .locals 8

    .line 75
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0335f8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->SUGGESTIONS:[Ljava/lang/String;

    .line 76
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0337ad

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->pageCorector:[I

    const/4 v0, 0x1

    new-array v5, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Azkar"

    aput-object v2, v5, v1

    new-array v6, v0, [I

    const v0, 0x1020014

    aput v0, v6, v1

    .line 80
    new-instance v0, Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x1090003

    const/4 v4, 0x0

    const/4 v7, 0x2

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    return-void
.end method

.method private setButtomData(Landroid/widget/Button;)V
    .locals 2

    .line 135
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->tf:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void
.end method

.method private styleRESET()V
    .locals 2

    .line 266
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepAll:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->defualtStyle:I

    .line 267
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 268
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepGroup:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->defualtStyle:I

    .line 269
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 270
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepPicz:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->defualtStyle:I

    .line 271
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 274
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepRabbana:Landroid/widget/ImageButton;

    iget v1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->defualtStyle:I

    .line 275
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 170
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 171
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 173
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v1, "krepostLastMenuType"

    const v2, 0x7f0900f5

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 208
    :pswitch_0
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->showToast()V

    .line 209
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->fromQuranStyle()V

    .line 211
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragRabbana:Ling/galgaev/quran/fragments/CommonListExtFragment;

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x5

    .line 212
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 193
    :pswitch_1
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->piczStyle()V

    .line 195
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragMuslim:Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x3

    .line 196
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 185
    :pswitch_2
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->groupStyle()V

    .line 187
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragBuhari:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x2

    .line 188
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 177
    :pswitch_3
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->allStyle()V

    .line 179
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragNavavi:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x1

    .line 180
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 223
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 224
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

    .line 67
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->searchMenu()V

    .line 69
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 1

    const v0, 0x7f0d000c

    .line 280
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 281
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 100
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const/4 v0, 0x0

    const-string v1, "pref_Krepost"

    invoke-virtual {p3, v1, v0}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->sPref:Landroid/content/SharedPreferences;

    .line 105
    new-instance p3, Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-direct {p3}, Ling/galgaev/quran/fragments/KrepostExListFragment;-><init>()V

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragBuhari:Ling/galgaev/quran/fragments/KrepostExListFragment;

    .line 106
    new-instance p3, Ling/galgaev/quran/fragments/KrepostGridFragment;

    invoke-direct {p3}, Ling/galgaev/quran/fragments/KrepostGridFragment;-><init>()V

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragMuslim:Ling/galgaev/quran/fragments/KrepostGridFragment;

    .line 107
    new-instance p3, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-direct {p3}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;-><init>()V

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragNavavi:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    const p3, 0x7f0334d2

    .line 109
    invoke-static {p3}, Ling/galgaev/quran/fragments/CommonListExtFragment;->newInstance(I)Ling/galgaev/quran/fragments/CommonListExtFragment;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->fragRabbana:Ling/galgaev/quran/fragments/CommonListExtFragment;

    const p3, 0x7f0c0079

    .line 111
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 113
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    sget-object p3, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_15:Ljava/lang/String;

    invoke-static {p2, p3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->tf:Landroid/graphics/Typeface;

    const p2, 0x7f09006b

    .line 115
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepAll:Landroid/widget/Button;

    .line 116
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepAll:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/tab_frags/HadisChooser;->setButtomData(Landroid/widget/Button;)V

    const p2, 0x7f09006c

    .line 117
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepGroup:Landroid/widget/Button;

    .line 118
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepGroup:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/tab_frags/HadisChooser;->setButtomData(Landroid/widget/Button;)V

    const p2, 0x7f09006d

    .line 119
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepPicz:Landroid/widget/Button;

    .line 120
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepPicz:Landroid/widget/Button;

    invoke-direct {p0, p2}, Ling/galgaev/quran/tab_frags/HadisChooser;->setButtomData(Landroid/widget/Button;)V

    const p2, 0x7f09006e

    .line 124
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepRabbana:Landroid/widget/ImageButton;

    .line 125
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->btKrepRabbana:Landroid/widget/ImageButton;

    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->firstVisualLoad()V

    const/4 p2, 0x1

    .line 129
    invoke-virtual {p0, p2}, Ling/galgaev/quran/tab_frags/HadisChooser;->setHasOptionsMenu(Z)V

    return-object p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 350
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f090123

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    const v1, 0x7f090158

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 366
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v0, v0, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;

    if-eqz v0, :cond_2

    .line 369
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v1, "pref_Common"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 370
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x2

    const-string v2, "starsLastMenuInBox"

    .line 371
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 372
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 375
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;->showStarsFragment()V

    goto :goto_0

    .line 354
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "start_page_pos"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 356
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 357
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v2, "page"

    .line 358
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 359
    invoke-virtual {p0, v1}, Ling/galgaev/quran/tab_frags/HadisChooser;->startActivity(Landroid/content/Intent;)V

    .line 384
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)V
    .locals 1

    .line 287
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onPrepareOptionsMenu(Landroid/view/Menu;)V

    const v0, 0x7f090036

    .line 288
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-static {p1}, Landroidx/core/view/MenuItemCompat;->getActionView(Landroid/view/MenuItem;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/SearchView;

    .line 289
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisChooser;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setSuggestionsAdapter(Landroidx/cursoradapter/widget/CursorAdapter;)V

    const/4 v0, 0x0

    .line 290
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setIconifiedByDefault(Z)V

    .line 293
    new-instance v0, Ling/galgaev/quran/tab_frags/HadisChooser$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/HadisChooser$1;-><init>(Ling/galgaev/quran/tab_frags/HadisChooser;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setOnSuggestionListener(Landroidx/appcompat/widget/SearchView$OnSuggestionListener;)V

    .line 317
    new-instance v0, Ling/galgaev/quran/tab_frags/HadisChooser$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/HadisChooser$2;-><init>(Ling/galgaev/quran/tab_frags/HadisChooser;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/SearchView$OnQueryTextListener;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 93
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    return-void
.end method

.method public showToast()V
    .locals 5

    .line 390
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisChooser;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "\u0414\u0443\'\u0430"

    const/16 v3, 0x50

    const/16 v4, 0xc8

    invoke-direct {v0, v1, v2, v3, v4}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method
