.class Ling/galgaev/quran/menu/MenuF_Audio$11;
.super Ljava/lang/Object;
.source "MenuF_Audio.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuF_Audio;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/menu/MenuF_Audio;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuF_Audio;)V
    .locals 0

    .line 274
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$11;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 281
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$11;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_Audio;->Bez_intervalnoe_chtenie:Landroid/preference/SwitchPreference;

    invoke-virtual {p1}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 282
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$11;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_Audio;->access$100(Ling/galgaev/quran/menu/MenuF_Audio;)V

    goto :goto_0

    .line 286
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$11;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_Audio;->access$000(Ling/galgaev/quran/menu/MenuF_Audio;)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method
