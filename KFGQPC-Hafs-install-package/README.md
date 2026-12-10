# KFGQPC Uthmanic Script Hafs — установочный пакет

Арабский (коранический) шрифт, который, по сравнению со скриншотами приложения
`ing.galgaev.quran`, совпадает с тем, что показывает приложение.

## Установка
- **Windows:** запустите `install-windows.bat` (ставит для текущего пользователя, права админа не нужны).
  Либо: двойной клик по `font/KFGQPC-UthmanicScriptHafs-Regular.otf` → «Установить».
- **macOS / Linux:** `./install-linux-mac.sh`
- **Android-проект:** файл `android/kfgqpc_uthmanic_hafs.otf` → `app/src/main/res/font/`,
  затем `android:fontFamily="@font/kfgqpc_uthmanic_hafs"`.
- **Web:** `@font-face{font-family:Hafs;src:url(font/KFGQPC-UthmanicScriptHafs-Regular.otf)}`; пример — `test.html`.

## Таджвид
Файл `Quran-Tajweed-KFGQPC.html` — все 114 сур с цветным таджвидом (шрифт и данные внутри, открывается двойным кликом). Данные: Quran.com через пакет react-native-quran-tajweed (MIT).

## Доказательства (папка `proof/`)
- `proof-2-8-screenshot-vs-fonts.png` — аят 2:8: скриншот приложения и тот же текст в трёх шрифтах.
- `proof-rahman-rahim-closeup.png` — «ар-Рахман ар-Рахим» крупно: скриншот, KFGQPC и Amiri Quran.
- `other-candidates.png` — другие проверенные варианты.

Совпадают: тонкий ровный штрих, наклон письма, положение шадды/фатхи над «ра», сукун на «ха»,
кинжальный алиф высоко над растяжкой, тонкий хвост конечной «мим», форма вастлы (ٱ).

## Честные оговорки
- Внутри присланного APK арабского шрифта нет (в нём только Roboto и Chakra Petch; проверено
  сканированием всех файлов). Поэтому вывод сделан по визуальному сравнению, а не по файлу из APK.
- Файл взят из npm-пакета `kfgqpc-uthmanic-script-hafs-regular` (источник — arabicfonts.net).
  Автор шрифта — Комплекс короля Фахда (KFGQPC); его условия использования проверьте на
  сайте комплекса, особенно для коммерческого проекта.
