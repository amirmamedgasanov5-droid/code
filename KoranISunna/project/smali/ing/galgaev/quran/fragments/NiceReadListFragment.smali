.class public Ling/galgaev/quran/fragments/NiceReadListFragment;
.super Landroidx/fragment/app/Fragment;
.source "NiceReadListFragment.java"

# interfaces
.implements Ling/galgaev/quran/intrface/MyAdapterClickListner;


# static fields
.field public static final NICE_READ_FRAG:Ljava/lang/String; = "nice_read_target"

.field private static final NICE_READ_MSG:Ljava/lang/String; = "showMessageNiceRead"


# instance fields
.field private sp_Menu:Landroid/content/SharedPreferences;

.field values:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private getChtecTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const-string p1, ""

    return-object p1
.end method

.method private perviiPuskCheck()V
    .locals 3

    .line 69
    iget-object v0, p0, Ling/galgaev/quran/fragments/NiceReadListFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "showMessageNiceRead"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 71
    iget-object v0, p0, Ling/galgaev/quran/fragments/NiceReadListFragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    .line 72
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 73
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->showMessage()V

    :cond_0
    return-void
.end method

.method private showMessage()V
    .locals 3

    .line 130
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 131
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/VaiMessage;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "nice_read_target"

    const/4 v2, 0x1

    .line 132
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 134
    invoke-virtual {p0, v0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public longClick(ILandroid/view/View;)V
    .locals 0

    .line 194
    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/NiceReadListFragment;->showToast(I)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 1

    const v0, 0x7f0d0012

    .line 102
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 103
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 43
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f0339b5

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/fragments/NiceReadListFragment;->values:[Ljava/lang/String;

    const/4 p3, 0x0

    const v0, 0x7f0c0036

    .line 51
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 53
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 54
    new-instance p2, Ling/galgaev/quran/adapters/NiceReadListAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/NiceReadListFragment;->values:[Ljava/lang/String;

    invoke-direct {p2, v0, v1, p0}, Ling/galgaev/quran/adapters/NiceReadListAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V

    .line 55
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 58
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-string v0, "pref_Quran_Visual"

    invoke-virtual {p2, v0, p3}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/fragments/NiceReadListFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 p2, 0x1

    .line 60
    invoke-virtual {p0, p2}, Ling/galgaev/quran/fragments/NiceReadListFragment;->setHasOptionsMenu(Z)V

    .line 62
    invoke-direct {p0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->perviiPuskCheck()V

    return-object p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 5

    .line 109
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 111
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f090126

    if-eq v0, v1, :cond_1

    const v1, 0x7f090170

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->showMessage()V

    goto :goto_0

    .line 119
    :cond_1
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/16 v2, 0x50

    const/16 v3, 0x96

    const-string v4, "\u041d\u0430\u0445\u043e\u0434\u0438\u0442\u0441\u044f \u0432 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u043a\u0435"

    invoke-direct {v0, v1, v4, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 126
    :goto_0
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public showToast(I)V
    .locals 2

    .line 140
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/NiceReadListFragment;->values:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/NiceReadListFragment;->getChtecTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x11

    .line 142
    invoke-virtual {p1, v1, v0, v0}, Landroid/widget/Toast;->setGravity(III)V

    .line 147
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public simpleClick(ILandroid/view/View;)V
    .locals 6

    .line 157
    iget-object p2, p0, Ling/galgaev/quran/fragments/NiceReadListFragment;->values:[Ljava/lang/String;

    aget-object p1, p2, p1

    const-string p2, ":"

    .line 160
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    const/4 v0, 0x0

    .line 161
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "\u2013"

    .line 164
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 p2, p2, 0x1

    .line 165
    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    const-string v2, "*"

    .line 168
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    .line 169
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const-string v3, "#"

    .line 173
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    .line 174
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    const-string v4, "%"

    .line 177
    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 180
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 181
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/NiceReadListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    const-class v5, Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v4, "nomerSuri"

    .line 183
    invoke-virtual {v3, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "nomerAya"

    .line 184
    invoke-virtual {v3, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "nomerAyaEND"

    .line 185
    invoke-virtual {v3, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "chtecQurana"

    .line 186
    invoke-virtual {v3, p2, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "rolikBackVer"

    .line 187
    invoke-virtual {v3, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 188
    invoke-virtual {p0, v3}, Ling/galgaev/quran/fragments/NiceReadListFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
