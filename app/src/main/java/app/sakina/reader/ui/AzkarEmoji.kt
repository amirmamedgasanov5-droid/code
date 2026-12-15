package app.sakina.reader.ui

import app.sakina.reader.R

/** Плоские цветные иконки Twemoji (CC BY 4.0) и Noto v1 (Apache 2.0), без лиц, животных и глаз для глав азкаров: номер главы (с 1) → картинка. */
object AzkarEmoji {
    private val byIndex = intArrayOf(
        R.drawable.em_c_1f305,  // 1 пробуждение ото сна
        R.drawable.em_c_1f455,  // 2 при одевании
        R.drawable.em_c_1f455,  // 3 при облачении в новую одежду
        R.drawable.em_c_1f455,  // 4 "поздравления" за новую одежду
        R.drawable.em_c_1f455,  // 5 снимая одежду
        R.drawable.em_c_1f6bd,  // 6 входя в отхожее место
        R.drawable.em_c_1f6bd,  // 7 выходя из отхожего места
        R.drawable.em_c_1f4a7,  // 8 перед омовением (вуду)
        R.drawable.em_c_1f4a7,  // 9 после омовения (вуду)
        R.drawable.em_c_1f3e0,  // 10 выходя из дома
        R.drawable.em_c_1f3e0,  // 11 входя в дом
        R.drawable.em_c_1f54c,  // 12 отправляясь в мечеть
        R.drawable.em_c_1f54c,  // 13 при входе в мечеть
        R.drawable.em_c_1f54c,  // 14 при выходе из мечети
        R.drawable.em_c_1f54c,  // 15 во время азана
        R.drawable.em_c_262a_fe0f,  // 16 перед началом молитвы
        R.drawable.em_c_262a_fe0f,  // 17 "во время поясного поклона (руку')"
        R.drawable.em_c_262a_fe0f,  // 18 "при выпрямлении после руку'"
        R.drawable.em_c_262a_fe0f,  // 19 во время земного поклона (суджуд)
        R.drawable.em_c_262a_fe0f,  // 20 между двумя земными поклонами
        R.drawable.em_c_262a_fe0f,  // 21 суджуд при чтении корана - ۩
        R.drawable.em_c_1f4ff,  // 22 слова ташаххуда
        R.drawable.em_c_1f4ff,  // 23 салават после ташаххуда
        R.drawable.em_c_1f4ff,  // 24 перед приветствием (таслимом)
        R.drawable.em_c_1f4ff,  // 25 после таслима - в конце молитвы
        R.drawable.em_c_262a_fe0f,  // 26 испрошение благословения (истихара)
        R.drawable.em_c_1f305,  // 27 утром и вечером
        R.drawable.p_bed,  // 28 перед сном
        R.drawable.p_bed,  // 29 тому, кто ворочается ночью
        R.drawable.p_bed,  // 30 тревога или испуг "во сне"
        R.drawable.p_bed,  // 31 видение или бессвязный сон
        R.drawable.em_c_262a_fe0f,  // 32 во время витра
        R.drawable.em_c_262a_fe0f,  // 33 после витра
        R.drawable.em_c_1f327_fe0f,  // 34 беспокойство и грусть
        R.drawable.em_c_1f327_fe0f,  // 35 скорбь
        R.drawable.em_c_1f6e1_fe0f,  // 36 враг или несправедливый правитель
        R.drawable.em_c_1f6e1_fe0f,  // 37 несправедливость правителя
        R.drawable.em_c_1f6e1_fe0f,  // 38 проклятие на врага
        R.drawable.em_c_1f327_fe0f,  // 39 страх перед человеком
        R.drawable.em_c_1f932,  // 40 испытание сомнения в вере
        R.drawable.em_c_1f4b0,  // 41 уплата долга
        R.drawable.em_c_262a_fe0f,  // 42 во время молитвы и чтения корана
        R.drawable.em_c_1f932,  // 43 при трудностях
        R.drawable.em_c_1f932,  // 44 если совершил грех
        R.drawable.em_c_1f6e1_fe0f,  // 45 удаление шайтана, наущений
        R.drawable.em_c_1f932,  // 46 что-то не нравится или бессилие
        R.drawable.em_c_1f37c,  // 47 поздравление за новорождённого
        R.drawable.em_c_1f37c,  // 48 защита детей
        R.drawable.em_c_1fa7a,  // 49 посещение больного
        R.drawable.em_c_1fa7a,  // 50 польза посещения больного
        R.drawable.em_c_1fa7a,  // 51 больному потерявщему надежду выжить
        R.drawable.em_c_1faa6,  // 52 напоминание умирающему
        R.drawable.em_c_1f327_fe0f,  // 53 несчастье
        R.drawable.em_c_1faa6,  // 54 за покойного после закрытия глаз
        R.drawable.em_c_1faa6,  // 55 за умершего
        R.drawable.em_c_1faa6,  // 56 за умершего ребёнка
        R.drawable.em_c_1faa6,  // 57 выражение утешений
        R.drawable.em_c_1faa6,  // 58 опускание в могилу
        R.drawable.em_c_1faa6,  // 59 после погребения
        R.drawable.em_c_1faa6,  // 60 посещения могил
        R.drawable.em_c_1f4a8,  // 61 сильный ветер
        R.drawable.em_c_26c8_fe0f,  // 62 раскаты грома
        R.drawable.em_c_1f327_fe0f,  // 63 о ниспослании дождя
        R.drawable.em_c_1f327_fe0f,  // 64 во время дождя
        R.drawable.em_c_1f327_fe0f,  // 65 после дождя
        R.drawable.em_c_1f327_fe0f,  // 66 очищении неба от туч
        R.drawable.em_c_1f319,  // 67 молодой месяц
        R.drawable.em_c_1f37d_fe0f,  // 68 после разговения
        R.drawable.em_c_1f37d_fe0f,  // 69 перед едой
        R.drawable.em_c_1f37d_fe0f,  // 70 после еды
        R.drawable.em_c_1f37d_fe0f,  // 71 за угощение
        R.drawable.em_c_1f37d_fe0f,  // 72 за предложенное питье
        R.drawable.em_c_1f37d_fe0f,  // 73 при разговении в гостях
        R.drawable.em_c_1f37d_fe0f,  // 74 ответ не желающего прерывать пост
        R.drawable.em_c_1f37d_fe0f,  // 75 ответ постящегося на брань
        R.drawable.em_c_1f37d_fe0f,  // 76 первые плоды
        R.drawable.em_c_1f9fb,  // 77 при чихании
        R.drawable.em_c_1f9fb,  // 78 при чихании неверного
        R.drawable.em_c_1f48d,  // 79 мольба за молодожёна
        R.drawable.em_c_1f48d,  // 80 женитьба, покупка служанки
        R.drawable.em_c_1f48d,  // 81 половое сношение
        R.drawable.em_c_1f525,  // 82 гнев
        R.drawable.em_c_1fa7a,  // 83 увидев больного
        R.drawable.em_c_1f465,  // 84 находясь в собрании
        R.drawable.em_c_1f465,  // 85 искупление за собрание
        R.drawable.em_c_1f932,  // 86 ответ на: «да простит тебя аллах»
        R.drawable.em_c_1f54c,  // 87 за оказанное добро
        R.drawable.em_c_1f6e1_fe0f,  // 88 защита от лжемессии (ад-даджжаль)
        R.drawable.em_c_2764_fe0f,  // 89 «поистине, я люблю тебя ради аллаха»
        R.drawable.em_c_1f4b0,  // 90 за предложенные деньги
        R.drawable.em_c_1f4b0,  // 91 должник - возвращая долг
        R.drawable.em_c_1f327_fe0f,  // 92 боязнь многобожия
        R.drawable.em_c_1f44b,  // 93 ответ на благословление
        R.drawable.em_c_1f31f,  // 94 "дурное" знамение
        R.drawable.em_c_1f9f3,  // 95 садясь верхом
        R.drawable.em_c_1f9f3,  // 96 отправляясь в путь
        R.drawable.em_c_1f9f3,  // 97 при въезде в селение
        R.drawable.em_c_1f6d2,  // 98 при входе на рынок
        R.drawable.em_c_1f9f3,  // 99 если верховое животное споткнётся
        R.drawable.em_c_1f9f3,  // 100 за остающихся (путнику)
        R.drawable.em_c_1f9f3,  // 101 мольба остающегося
        R.drawable.em_c_1f9f3,  // 102 зикры в пути
        R.drawable.em_c_1f9f3,  // 103 путнику перед рассветом
        R.drawable.em_c_1f9f3,  // 104 остановка где-либо
        R.drawable.em_c_1f3e0,  // 105 возвращение домой
        R.drawable.em_c_2600_fe0f,  // 106 радость, неприязнь
        R.drawable.em_c_1f4ff,  // 107 достоинство салавата
        R.drawable.em_c_1f44b,  // 108 приветствие
        R.drawable.em_c_1f44b,  // 109 приветствие неверного
        R.drawable.em_c_1f514,  // 110 крик петуха, осла
        R.drawable.em_c_1f50a,  // 111 собачий лай
        R.drawable.em_c_1f525,  // 112 поношение
        R.drawable.em_c_1f64f,  // 113 похвала мусульманина
        R.drawable.em_c_1f64f,  // 114 восхваление мусульманина
        R.drawable.em_c_1f54b,  // 115 тальбийя в  состоянии ихрама
        R.drawable.em_c_1f54b,  // 116 подходя к чёрному камню
        R.drawable.em_c_1f54b,  // 117 между йеменским углом каабы
        R.drawable.em_c_1f54b,  // 118 холмы ас-сафа и аль-марва
        R.drawable.em_c_1f54b,  // 119 стояние у ‘арафата
        R.drawable.em_c_1f54b,  // 120 у аль-маш‘ар аль-харам
        R.drawable.em_c_1f54b,  // 121 бросание в столбы
        R.drawable.em_c_2728,  // 122 удивление
        R.drawable.em_c_2600_fe0f,  // 123 радость
        R.drawable.em_c_1fa7a,  // 124 боль
        R.drawable.em_c_1f6e1_fe0f,  // 125 сглаз
        R.drawable.em_c_1f327_fe0f,  // 126 испуг
        R.drawable.em_c_1f969,  // 127 жертвоприношение
        R.drawable.em_c_1f6e1_fe0f,  // 128 защита от козней шайтанов
        R.drawable.em_c_1f932,  // 129 принесение покаяния
        R.drawable.em_c_1f4ff,  // 130 о пользе зикра
        R.drawable.em_c_1f932,  // 131 поминание аллаха
        R.drawable.em_c_1f48e,  // 132 благие правила и нормы этики
        R.drawable.em_c_1f932,  // 133 мольбы пророка ﷺ
    )
    fun of(chapter: Int): Int = byIndex.getOrElse(chapter - 1) { R.drawable.em_dua }
}
