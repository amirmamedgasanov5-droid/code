"""Применяет новое название и логотип к apktool-проекту.
Использование: python3 apply_branding.py <папка apktool-проекта> <logo.png> "<название>"
Повторный запуск безопасен."""
import re, sys, pathlib
from PIL import Image

proj, logo, name = pathlib.Path(sys.argv[1]), Image.open(sys.argv[2]).convert("RGBA"), sys.argv[3]
res = proj / "res"

# 1. Название: подпись под значком и app_name
man = proj / "AndroidManifest.xml"
t = man.read_text(encoding="utf-8")
t = re.sub(r'(<application [^>]*?android:label=")[^"]*"', lambda m: m.group(1) + name + '"', t, count=1)
man.write_text(t, encoding="utf-8")
sx = res / "values" / "strings.xml"
t = sx.read_text(encoding="utf-8")
t = re.sub(r'(<string name="app_name">)[^<]*(</string>)', lambda m: m.group(1) + name + m.group(2), t, count=1)
sx.write_text(t, encoding="utf-8")

# 2. Значок приложения (все плотности) — логотип целиком, как есть
for dens, px in {"ldpi": 36, "mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}.items():
    logo.resize((px, px), Image.LANCZOS).save(res / f"drawable-{dens}" / "icon_last.png")

# 3. Логотип в боковой панели и в верхней панели главного меню
logo.resize((512, 512), Image.LANCZOS).save(res / "drawable" / "icon_white_512.png")
(res / "drawable-nodpi").mkdir(exist_ok=True)
logo.resize((192, 192), Image.LANCZOS).save(res / "drawable-nodpi" / "toolbar_logo.png")

lay = res / "layout" / "activity_main_appbar.xml"
t = lay.read_text(encoding="utf-8")
if "toolbar_logo" not in t:
    img = ('\n            <ImageView android:id="@+id/toolbar_logo" android:layout_width="wrap_content" '
           'android:layout_height="34.0dip" android:layout_gravity="center" android:adjustViewBounds="true" '
           'android:scaleType="fitCenter" android:visibility="gone" android:src="@drawable/toolbar_logo" />\n        ')
    t = re.sub(r'(app:popupTheme="@style/ThemeOverlay.AppCompat.Light")\s*/>',
               lambda m: m.group(1) + ' >' + img + '</androidx.appcompat.widget.Toolbar>', t, count=1)
    lay.write_text(t, encoding="utf-8")

# 4. Smali: на главной странице показываем логотип вместо заголовка «Ислам»
sm = proj / "smali" / "ing" / "galgaev" / "quran" / "First_Main_Activity.smali"
t = sm.read_text(encoding="utf-8")
if "updateLogo" not in t:
    C = "Ling/galgaev/quran/First_Main_Activity;"
    ST = "invoke-virtual {v0, %s}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V"
    for reg in ("v1", "p1"):
        t = t.replace(ST % reg, ST % reg + f"\n\n    invoke-direct {{p0, {reg}}}, {C}->updateLogo(Ljava/lang/CharSequence;)V")
    helper = f'''
.method private updateLogo(Ljava/lang/CharSequence;)V
    .locals 4

    invoke-virtual {{p0}}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "toolbar_logo"
    const-string v2, "id"
    invoke-virtual {{p0}}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {{v0, v1, v2, v3}}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {{p0, v0}}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :cond_end
    const-string v1, "\\u0418\\u0441\\u043b\\u0430\\u043c"
    invoke-virtual {{v1, p1}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_hide
    const/4 v1, 0x0
    invoke-virtual {{v0, v1}}, Landroid/view/View;->setVisibility(I)V
    iget-object v0, p0, {C}->toolbar:Landroidx/appcompat/widget/Toolbar;
    const-string v1, ""
    invoke-virtual {{v0, v1}}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V
    goto :cond_end
    :cond_hide
    const/16 v1, 0x8
    invoke-virtual {{v0, v1}}, Landroid/view/View;->setVisibility(I)V
    :cond_end
    return-void
.end method
'''
    t = t.rstrip("\n") + "\n" + helper
    sm.write_text(t, encoding="utf-8")
print("ok:", name)
