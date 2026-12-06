import Foundation

/// Arabic learning content – simple Modern Standard Arabic with Levantine words where they sound natural
/// (iOS only has a Standard Arabic voice). Not shipped yet: the app only becomes Arabic once the interface
/// texts are translated too (see UEBERGABE.md, "Mehrsprachigkeit"). Must be checked by a native speaker.
///
/// Differences to German on purpose: no pigs or wild boars (duck and bear instead), and two extra animal babies
/// with their own Arabic names (camel, lion).
extension ContentPack {
    static let arabic: ContentPack = {
        // MARK: - Zahlen

        let countables: [Countable] = [
            Countable(emoji: "🐞", singular: "دعسوقة", plural: "دعسوقات", one: "دعسوقة واحدة",
                      leavesOne: "طارت", leavesMany: "طارت", two: "دعسوقتان", isFeminine: true),
            Countable(emoji: "🍎", singular: "تفاحة", plural: "تفاحات", one: "تفاحة واحدة",
                      leavesOne: "أُكِلَت", leavesMany: "أُكِلَت", two: "تفاحتان", isFeminine: true),
            Countable(emoji: "🐟", singular: "سمكة", plural: "سمكات", one: "سمكة واحدة",
                      leavesOne: "سبحت بعيدًا", leavesMany: "سبحت بعيدًا", two: "سمكتان", isFeminine: true),
            Countable(emoji: "🌼", singular: "زهرة", plural: "زهرات", one: "زهرة واحدة",
                      leavesOne: "قُطِفَت", leavesMany: "قُطِفَت", two: "زهرتان", isFeminine: true),
            Countable(emoji: "🐥", singular: "كتكوت", plural: "كتاكيت", one: "كتكوت واحد",
                      leavesOne: "ركض بعيدًا", leavesMany: "ركضت بعيدًا", two: "كتكوتان", isFeminine: false),
            Countable(emoji: "🦋", singular: "فراشة", plural: "فراشات", one: "فراشة واحدة",
                      leavesOne: "طارت", leavesMany: "طارت", two: "فراشتان", isFeminine: true),
            Countable(emoji: "🍓", singular: "حبة فراولة", plural: "حبات فراولة", one: "حبة فراولة واحدة",
                      leavesOne: "أُكِلَت", leavesMany: "أُكِلَت", two: "حبتا فراولة", isFeminine: true),
            Countable(emoji: "🐌", singular: "حلزون", plural: "حلزونات", one: "حلزون واحد",
                      leavesOne: "زحف بعيدًا", leavesMany: "زحفت بعيدًا", two: "حلزونان", isFeminine: false),
            Countable(emoji: "🦆", singular: "بطة", plural: "بطات", one: "بطة واحدة",
                      leavesOne: "مشت بعيدًا", leavesMany: "مشت بعيدًا", two: "بطتان", isFeminine: true),
            Countable(emoji: "🍊", singular: "برتقالة", plural: "برتقالات", one: "برتقالة واحدة",
                      leavesOne: "أُكِلَت", leavesMany: "أُكِلَت", two: "برتقالتان", isFeminine: true),
        ]

        // MARK: - Tiere

        let forest = Habitat(id: "forest", picture: Picture(emoji: "🌲", name: "الغابة"), phrase: "في الغابة")
        let sea = Habitat(id: "sea", picture: Picture(emoji: "🌊", name: "البحر"), phrase: "في البحر")
        let farm = Habitat(id: "farm", picture: Picture(emoji: "🚜", name: "المزرعة"), phrase: "في المزرعة")
        let jungle = Habitat(id: "jungle", picture: Picture(emoji: "🌴", name: "الغابة الاستوائية"),
                             phrase: "في الغابة الاستوائية")
        let savanna = Habitat(id: "savanna", picture: Picture(emoji: "🌾", name: "السافانا"), phrase: "في السافانا")
        let ice = Habitat(id: "ice", picture: Picture(emoji: "❄️", name: "الثلج والجليد"), phrase: "في الثلج والجليد")

        let habitats = [forest, sea, farm, jungle, savanna, ice]

        let animals: [Animal] = [
            Animal(picture: Picture(emoji: "🦊", name: "ثعلب"), subject: "الثعلب", habitat: forest),
            Animal(picture: Picture(emoji: "🦌", name: "أيّل"), subject: "الأيّل", habitat: forest),
            Animal(picture: Picture(emoji: "🐿️", name: "سنجاب"), subject: "السنجاب", habitat: forest),
            Animal(picture: Picture(emoji: "🦔", name: "قنفذ"), subject: "القنفذ", habitat: forest),
            Animal(picture: Picture(emoji: "🦉", name: "بومة"), subject: "البومة", habitat: forest),
            Animal(picture: Picture(emoji: "🐻", name: "دب"), subject: "الدب", habitat: forest),
            Animal(picture: Picture(emoji: "🦡", name: "غرير"), subject: "الغرير", habitat: forest),
            Animal(picture: Picture(emoji: "🐳", name: "حوت"), subject: "الحوت", habitat: sea),
            Animal(picture: Picture(emoji: "🐬", name: "دلفين"), subject: "الدلفين", habitat: sea),
            Animal(picture: Picture(emoji: "🐙", name: "أخطبوط"), subject: "الأخطبوط", habitat: sea),
            Animal(picture: Picture(emoji: "🦀", name: "سلطعون"), subject: "السلطعون", habitat: sea),
            Animal(picture: Picture(emoji: "🦈", name: "قرش"), subject: "القرش", habitat: sea),
            Animal(picture: Picture(emoji: "🐄", name: "بقرة"), subject: "البقرة", habitat: farm),
            Animal(picture: Picture(emoji: "🦆", name: "بطة"), subject: "البطة", habitat: farm),
            Animal(picture: Picture(emoji: "🐑", name: "خروف"), subject: "الخروف", habitat: farm),
            Animal(picture: Picture(emoji: "🐔", name: "دجاجة"), subject: "الدجاجة", habitat: farm),
            Animal(picture: Picture(emoji: "🐴", name: "حصان"), subject: "الحصان", habitat: farm),
            Animal(picture: Picture(emoji: "🐐", name: "عنزة"), subject: "العنزة", habitat: farm),
            Animal(picture: Picture(emoji: "🐒", name: "قرد"), subject: "القرد", habitat: jungle),
            Animal(picture: Picture(emoji: "🦜", name: "ببغاء"), subject: "الببغاء", habitat: jungle),
            Animal(picture: Picture(emoji: "🦍", name: "غوريلا"), subject: "الغوريلا", habitat: jungle),
            Animal(picture: Picture(emoji: "🦥", name: "كسلان"), subject: "الكسلان", habitat: jungle),
            Animal(picture: Picture(emoji: "🦁", name: "أسد"), subject: "الأسد", habitat: savanna),
            Animal(picture: Picture(emoji: "🦒", name: "زرافة"), subject: "الزرافة", habitat: savanna),
            Animal(picture: Picture(emoji: "🦓", name: "حمار وحشي"), subject: "الحمار الوحشي", habitat: savanna),
            Animal(picture: Picture(emoji: "🦏", name: "وحيد القرن"), subject: "وحيد القرن", habitat: savanna),
            Animal(picture: Picture(emoji: "🐧", name: "بطريق"), subject: "البطريق", habitat: ice),
            Animal(picture: Picture(emoji: "🐻‍❄️", name: "دب قطبي"), subject: "الدب القطبي", habitat: ice),
        ]

        let foodPairs: [FoodPair] = [
            FoodPair(animal: Picture(emoji: "🐰", name: "أرنب"), food: Picture(emoji: "🥕", name: "جزرة"),
                     fact: "الأرنب يحب أكل الجزر."),
            FoodPair(animal: Picture(emoji: "🐒", name: "قرد"), food: Picture(emoji: "🍌", name: "موزة"),
                     fact: "القرد يحب الموز."),
            FoodPair(animal: Picture(emoji: "🐿️", name: "سنجاب"), food: Picture(emoji: "🌰", name: "جوزة"),
                     fact: "السنجاب يجمع الجوز للشتاء."),
            FoodPair(animal: Picture(emoji: "🐼", name: "باندا"), food: Picture(emoji: "🎋", name: "خيزران"),
                     fact: "الباندا يأكل الخيزران كل يوم."),
            FoodPair(animal: Picture(emoji: "🐝", name: "نحلة"), food: Picture(emoji: "🌼", name: "زهرة"),
                     fact: "النحلة تجمع الرحيق الحلو من الأزهار."),
            FoodPair(animal: Picture(emoji: "🐄", name: "بقرة"), food: Picture(emoji: "🌿", name: "عشب"),
                     fact: "البقرة تأكل العشب في المرعى."),
            FoodPair(animal: Picture(emoji: "🐻", name: "دب"), food: Picture(emoji: "🍯", name: "عسل"),
                     fact: "الدب يحب العسل كثيرًا."),
            FoodPair(animal: Picture(emoji: "🐧", name: "بطريق"), food: Picture(emoji: "🐟", name: "سمكة"),
                     fact: "البطريق يصطاد السمك في البحر."),
            FoodPair(animal: Picture(emoji: "🐸", name: "ضفدع"), food: Picture(emoji: "🪰", name: "ذبابة"),
                     fact: "الضفدع يصطاد الذباب بلسانه الطويل."),
            FoodPair(animal: Picture(emoji: "🐭", name: "فأر"), food: Picture(emoji: "🌾", name: "حبوب"),
                     fact: "الفأر يحب أكل الحبوب."),
            FoodPair(animal: Picture(emoji: "🦔", name: "قنفذ"), food: Picture(emoji: "🐌", name: "حلزون"),
                     fact: "القنفذ يأكل الحلزون والخنافس."),
            FoodPair(animal: Picture(emoji: "🐛", name: "يرقة"), food: Picture(emoji: "🍃", name: "ورقة"),
                     fact: "اليرقة تأكل أوراقًا كثيرة."),
        ]

        let babies: [AnimalBaby] = [
            AnimalBaby(parent: Picture(emoji: "🐄", name: "بقرة"), ofParent: "البقرة", baby: "عِجل"),
            AnimalBaby(parent: Picture(emoji: "🐴", name: "حصان"), ofParent: "الحصان", baby: "مُهر"),
            AnimalBaby(parent: Picture(emoji: "🐑", name: "نعجة"), ofParent: "النعجة", baby: "حَمَل"),
            AnimalBaby(parent: Picture(emoji: "🐪", name: "جمل"), ofParent: "الجمل", baby: "حُوار"),
            AnimalBaby(parent: Picture(emoji: "🐶", name: "كلب"), ofParent: "الكلب", baby: "جرو"),
            AnimalBaby(parent: Picture(emoji: "🐱", name: "قطة"), ofParent: "القطة", baby: "هريرة"),
            AnimalBaby(parent: Picture(emoji: "🐔", name: "دجاجة"), ofParent: "الدجاجة", baby: "كتكوت"),
            AnimalBaby(parent: Picture(emoji: "🐐", name: "عنزة"), ofParent: "العنزة", baby: "جَدي"),
            AnimalBaby(parent: Picture(emoji: "🐸", name: "ضفدع"), ofParent: "الضفدع", baby: "شُرغوف"),
            AnimalBaby(parent: Picture(emoji: "🦁", name: "أسد"), ofParent: "الأسد", baby: "شِبل"),
            AnimalBaby(parent: Picture(emoji: "🦋", name: "فراشة"), ofParent: "الفراشة", baby: "يرقة"),
        ]

        // MARK: - Natur

        let seasons = [
            Season(id: 0, name: "الربيع", icon: "🌼", tint: .green),
            Season(id: 1, name: "الصيف", icon: "☀️", tint: .yellow),
            Season(id: 2, name: "الخريف", icon: "🍁", tint: .orange),
            Season(id: 3, name: "الشتاء", icon: "⛄️", tint: .blue),
        ]

        let seasonItems: [SeasonItem] = [
            SeasonItem(picture: Picture(emoji: "🌷", name: "توليب"), subject: "التوليب", season: 0,
                       fact: "في الربيع تتفتح أزهار التوليب."),
            SeasonItem(picture: Picture(emoji: "🐣", name: "كتكوت"), subject: "الكتكوت", season: 0,
                       fact: "في الربيع تفقس كتاكيت كثيرة."),
            SeasonItem(picture: Picture(emoji: "🌸", name: "زهر الكرز"), subject: "زهر الكرز", season: 0,
                       fact: "في الربيع تزهر أشجار الكرز."),
            SeasonItem(picture: Picture(emoji: "🌱", name: "نبتة صغيرة"), subject: "النبتة الصغيرة", season: 0,
                       fact: "في الربيع تنمو نباتات جديدة في كل مكان."),
            SeasonItem(picture: Picture(emoji: "🍦", name: "بوظة"), subject: "البوظة", season: 1,
                       fact: "في الصيف الجو حار. البوظة تبرّدنا."),
            SeasonItem(picture: Picture(emoji: "🏖️", name: "شاطئ"), subject: "الشاطئ", season: 1,
                       fact: "في الصيف نلعب على الشاطئ."),
            SeasonItem(picture: Picture(emoji: "🩱", name: "لباس السباحة"), subject: "لباس السباحة", season: 1,
                       fact: "في الصيف نذهب للسباحة."),
            SeasonItem(picture: Picture(emoji: "🍉", name: "بطيخ"), subject: "البطيخ", season: 1,
                       fact: "في الصيف نأكل البطيخ البارد."),
            SeasonItem(picture: Picture(emoji: "🌻", name: "دوّار الشمس"), subject: "دوّار الشمس", season: 1,
                       fact: "في الصيف تتفتح أزهار دوّار الشمس."),
            SeasonItem(picture: Picture(emoji: "🎃", name: "يقطين"), subject: "اليقطين", season: 2,
                       fact: "في الخريف نقطف اليقطين."),
            SeasonItem(picture: Picture(emoji: "🌰", name: "كستناء"), subject: "الكستناء", season: 2,
                       fact: "في الخريف تسقط الكستناء من الأشجار."),
            SeasonItem(picture: Picture(emoji: "🍄", name: "فطر"), subject: "الفطر", season: 2,
                       fact: "في الخريف ينمو الفطر في الغابة."),
            SeasonItem(picture: Picture(emoji: "🪁", name: "طائرة ورقية"), subject: "الطائرة الورقية", season: 2,
                       fact: "في الخريف تهبّ الرياح، فتطير الطائرات الورقية."),
            SeasonItem(picture: Picture(emoji: "🍂", name: "أوراق ملونة"), subject: "الأوراق الملونة", season: 2,
                       fact: "في الخريف تتلون الأوراق وتسقط."),
            SeasonItem(picture: Picture(emoji: "🧤", name: "قفازات"), subject: "القفازات", season: 3,
                       fact: "في الشتاء تدفئ القفازات أيدينا."),
            SeasonItem(picture: Picture(emoji: "🧣", name: "لفحة"), subject: "اللفحة", season: 3,
                       fact: "في الشتاء تدفئ اللفحة رقبتنا."),
            SeasonItem(picture: Picture(emoji: "🛷", name: "زلاجة"), subject: "الزلاجة", season: 3,
                       fact: "في الشتاء ننزل عن التلة بالزلاجة."),
            SeasonItem(picture: Picture(emoji: "❄️", name: "ندفة ثلج"), subject: "ندفة الثلج", season: 3,
                       fact: "في الشتاء تتساقط ندف الثلج من السماء."),
            SeasonItem(picture: Picture(emoji: "⛸️", name: "حذاء التزلج"), subject: "حذاء التزلج", season: 3,
                       fact: "في الشتاء نتزلج على الجليد."),
        ]

        let weathers: [Weather] = [
            Weather(picture: Picture(emoji: "🌧️", name: "مطر"), sentence: "إنها تمطر.", isSunny: false, items: [
                WeatherItem(picture: Picture(emoji: "☂️", name: "مظلة"),
                            fact: "بالمظلة تبقى جافًّا.", canBeWrongAnswer: true),
                WeatherItem(picture: Picture(emoji: "👢", name: "جزمة مطر"),
                            fact: "بجزمة المطر تقفز في البرك.", canBeWrongAnswer: true),
            ]),
            Weather(picture: Picture(emoji: "☀️", name: "شمس"), sentence: "الشمس مشرقة.", isSunny: true, items: [
                WeatherItem(picture: Picture(emoji: "🕶️", name: "نظارة شمسية"),
                            fact: "النظارة الشمسية تحمي عينيك.", canBeWrongAnswer: true),
                WeatherItem(picture: Picture(emoji: "👒", name: "قبعة الشمس"),
                            fact: "قبعة الشمس تحمي رأسك من الشمس.", canBeWrongAnswer: true),
                WeatherItem(picture: Picture(emoji: "🧴", name: "واقي الشمس"),
                            fact: "واقي الشمس يحمي جلدك من الحروق.", canBeWrongAnswer: true),
            ]),
            Weather(picture: Picture(emoji: "🌨️", name: "ثلج"), sentence: "إنها تثلج.", isSunny: false, items: [
                WeatherItem(picture: Picture(emoji: "🧤", name: "قفازات"),
                            fact: "القفازات تدفئ يديك.", canBeWrongAnswer: true),
                WeatherItem(picture: Picture(emoji: "🧣", name: "لفحة"),
                            fact: "اللفحة تدفئ رقبتك.", canBeWrongAnswer: true),
                WeatherItem(picture: Picture(emoji: "⛄️", name: "رجل الثلج"),
                            fact: "من الثلج تبني رجل ثلج.", canBeWrongAnswer: true),
            ]),
            Weather(picture: Picture(emoji: "⛈️", name: "عاصفة"), sentence: "هناك برق ورعد.", isSunny: false, items: [
                WeatherItem(picture: Picture(emoji: "🏠", name: "إلى البيت"),
                            fact: "في العاصفة تكون آمنًا في البيت.", canBeWrongAnswer: false),
            ]),
        ]

        let produce: [Produce] = [
            Produce(picture: Picture(emoji: "🍎", name: "تفاحة"), subject: "التفاحة", isFruit: true, isCommon: true,
                    fact: "التفاحة فاكهة. تنمو على شجرة."),
            Produce(picture: Picture(emoji: "🍐", name: "إجاصة"), subject: "الإجاصة", isFruit: true, isCommon: true,
                    fact: "الإجاصة فاكهة. تنمو على شجرة."),
            Produce(picture: Picture(emoji: "🍌", name: "موزة"), subject: "الموزة", isFruit: true, isCommon: true,
                    fact: "الموزة فاكهة. تنمو في البلاد الحارة."),
            Produce(picture: Picture(emoji: "🍓", name: "فراولة"), subject: "الفراولة", isFruit: true, isCommon: true,
                    fact: "الفراولة فاكهة. حمراء وحلوة."),
            Produce(picture: Picture(emoji: "🍒", name: "كرز"), subject: "الكرز", isFruit: true, isCommon: true,
                    fact: "الكرز فاكهة. ينمو على شجرة."),
            Produce(picture: Picture(emoji: "🍇", name: "عنب"), subject: "العنب", isFruit: true, isCommon: false,
                    fact: "العنب فاكهة. ينمو على الدالية."),
            Produce(picture: Picture(emoji: "🍋", name: "ليمونة"), subject: "الليمونة", isFruit: true, isCommon: false,
                    fact: "الليمونة فاكهة. طعمها حامض جدًّا."),
            Produce(picture: Picture(emoji: "🍍", name: "أناناس"), subject: "الأناناس", isFruit: true, isCommon: false,
                    fact: "الأناناس فاكهة. ينمو في البلاد الحارة."),
            Produce(picture: Picture(emoji: "🥝", name: "كيوي"), subject: "الكيوي", isFruit: true, isCommon: false,
                    fact: "الكيوي فاكهة. لونه أخضر من الداخل."),
            Produce(picture: Picture(emoji: "🍊", name: "برتقالة"), subject: "البرتقالة", isFruit: true, isCommon: false,
                    fact: "البرتقالة فاكهة. عصيرها لذيذ."),
            Produce(picture: Picture(emoji: "🥕", name: "جزرة"), subject: "الجزرة", isFruit: false, isCommon: true,
                    fact: "الجزرة من الخضار. تنمو تحت التراب."),
            Produce(picture: Picture(emoji: "🥦", name: "بروكلي"), subject: "البروكلي", isFruit: false, isCommon: true,
                    fact: "البروكلي من الخضار. يشبه شجرة صغيرة."),
            Produce(picture: Picture(emoji: "🥔", name: "بطاطا"), subject: "البطاطا", isFruit: false, isCommon: true,
                    fact: "البطاطا من الخضار. تنمو تحت التراب."),
            Produce(picture: Picture(emoji: "🥒", name: "خيارة"), subject: "الخيارة", isFruit: false, isCommon: true,
                    fact: "الخيار من الخضار. طازج ومقرمش."),
            Produce(picture: Picture(emoji: "🥬", name: "خس"), subject: "الخس", isFruit: false, isCommon: true,
                    fact: "الخس من الخضار. له أوراق خضراء كثيرة."),
            Produce(picture: Picture(emoji: "🫑", name: "فليفلة"), subject: "الفليفلة", isFruit: false, isCommon: false,
                    fact: "الفليفلة من الخضار. منها الأحمر والأصفر والأخضر."),
            Produce(picture: Picture(emoji: "🧅", name: "بصلة"), subject: "البصلة", isFruit: false, isCommon: false,
                    fact: "البصل من الخضار. أحيانًا يجعل عيوننا تدمع."),
            Produce(picture: Picture(emoji: "🧄", name: "ثوم"), subject: "الثوم", isFruit: false, isCommon: false,
                    fact: "الثوم من الخضار. رائحته قوية."),
        ]

        let egg = Picture(emoji: "🥚", name: "بيضة")
        let hen = Picture(emoji: "🐔", name: "دجاجة")
        let tree = Picture(emoji: "🌳", name: "شجرة")
        let moon = Picture(emoji: "🌙", name: "ليل")
        let apple = Picture(emoji: "🍎", name: "تفاحة حمراء")
        let snowman = Picture(emoji: "⛄️", name: "رجل الثلج")
        let rainbow = Picture(emoji: "🌈", name: "قوس قزح")
        let chick = Picture(emoji: "🐥", name: "كتكوت")
        let butterfly = Picture(emoji: "🦋", name: "فراشة")
        let fish = Picture(emoji: "🐟", name: "سمكة")
        let hedgehog = Picture(emoji: "🦔", name: "قنفذ")

        let growth: [GrowthSequence] = [
            GrowthSequence(steps: [egg, Picture(emoji: "🐣", name: "كتكوت يفقس"), chick, hen],
                           wrong: [tree, moon, apple, snowman, rainbow],
                           fact: "من البيضة يخرج كتكوت، والكتكوت يصير دجاجة."),
            GrowthSequence(steps: [egg, Picture(emoji: "🐛", name: "يرقة"), butterfly],
                           wrong: [tree, snowman, moon, apple, Picture(emoji: "🌧️", name: "مطر")],
                           fact: "من البيضة تخرج يرقة، واليرقة تصير فراشة."),
            GrowthSequence(steps: [Picture(emoji: "🌰", name: "بذرة"), Picture(emoji: "🌱", name: "نبتة"), tree],
                           wrong: [hen, moon, snowman, butterfly, rainbow],
                           fact: "من بذرة صغيرة تنمو شجرة كبيرة."),
            GrowthSequence(steps: [Picture(emoji: "🌸", name: "زهرة"), Picture(emoji: "🍏", name: "تفاحة خضراء"), apple],
                           wrong: [chick, moon, snowman, rainbow, fish],
                           fact: "من الزهرة تصير تفاحة، ثم تحمرّ وتنضج."),
            GrowthSequence(steps: [Picture(emoji: "🌅", name: "صباح"), Picture(emoji: "☀️", name: "ظهر"),
                                   Picture(emoji: "🌇", name: "مساء"), moon],
                           wrong: [Picture(emoji: "🐣", name: "كتكوت يفقس"), apple, tree, butterfly, fish],
                           fact: "الصباح، ثم الظهر، ثم المساء، ثم الليل: هكذا يمضي اليوم."),
            GrowthSequence(steps: [Picture(emoji: "🌷", name: "الربيع"), Picture(emoji: "☀️", name: "الصيف"),
                                   Picture(emoji: "🍂", name: "الخريف"), snowman],
                           wrong: [hen, moon, fish, rainbow],
                           fact: "الربيع، ثم الصيف، ثم الخريف، ثم الشتاء: هكذا تمضي السنة."),
            GrowthSequence(steps: [Picture(emoji: "❄️", name: "ثلج"), snowman, Picture(emoji: "💧", name: "ماء")],
                           wrong: [hen, apple, tree, butterfly],
                           fact: "عندما تشرق الشمس، يذوب رجل الثلج ويصير ماءً."),
            GrowthSequence(steps: [Picture(emoji: "☁️", name: "غيمة"), Picture(emoji: "🌧️", name: "مطر"), rainbow],
                           wrong: [hen, apple, fish, hedgehog],
                           fact: "بعد المطر تطلع الشمس، فنرى قوس قزح."),
        ]

        return ContentPack(countables: countables, habitats: habitats, animals: animals, foodPairs: foodPairs,
                           babies: babies, seasons: seasons, seasonItems: seasonItems, weathers: weathers,
                           produce: produce, growth: growth)
    }()
}

/// Arabic puzzle content ("Knobeln"). Same pictures and groups as German, so every check runs unchanged.
extension ThinkingPack {
    static let arabic: ThinkingPack = {
        let shapeItems: [ShapeItem] = [
            ShapeItem(thing: Thing("⚽️", "كرة", "الكرة"), shape: .circle),
            ShapeItem(thing: Thing("🍪", "بسكويتة", "البسكويتة"), shape: .circle),
            ShapeItem(thing: Thing("🍊", "برتقالة", "البرتقالة"), shape: .circle),
            ShapeItem(thing: Thing("🕒", "ساعة", "الساعة"), shape: .circle),
            ShapeItem(thing: Thing("🍩", "دونات", "الدونات"), shape: .circle),
            ShapeItem(thing: Thing("🎁", "هدية", "الهدية"), shape: .square),
            ShapeItem(thing: Thing("🎲", "حجر نرد", "حجر النرد"), shape: .square),
            ShapeItem(thing: Thing("🧇", "وافل", "قطعة الوافل"), shape: .square),
            ShapeItem(thing: Thing("🧊", "مكعب ثلج", "مكعب الثلج"), shape: .square),
            ShapeItem(thing: Thing("🍕", "قطعة بيتزا", "قطعة البيتزا"), shape: .triangle),
            ShapeItem(thing: Thing("⛺️", "خيمة", "الخيمة"), shape: .triangle),
            ShapeItem(thing: Thing("🍙", "قطعة أرز", "قطعة الأرز"), shape: .triangle),
            ShapeItem(thing: Thing("🎄", "شجرة صنوبر", "شجرة الصنوبر"), shape: .triangle),
            ShapeItem(thing: Thing("⭐️", "نجمة", "النجمة"), shape: .star),
            ShapeItem(thing: Thing("🌟", "نجمة لامعة", "النجمة اللامعة"), shape: .star),
            ShapeItem(thing: Thing("❤️", "قلب أحمر", "القلب الأحمر"), shape: .heart),
            ShapeItem(thing: Thing("💚", "قلب أخضر", "القلب الأخضر"), shape: .heart),
            ShapeItem(thing: Thing("💜", "قلب بنفسجي", "القلب البنفسجي"), shape: .heart),
        ]

        let patternPieces: [Picture] = [
            Picture(emoji: "🍎", name: "تفاحة"),
            Picture(emoji: "🍌", name: "موزة"),
            Picture(emoji: "🍇", name: "عنب"),
            Picture(emoji: "⭐️", name: "نجمة"),
            Picture(emoji: "🌙", name: "قمر"),
            Picture(emoji: "☀️", name: "شمس"),
            Picture(emoji: "❤️", name: "قلب"),
            Picture(emoji: "🔵", name: "دائرة زرقاء"),
            Picture(emoji: "🟩", name: "مربع أخضر"),
            Picture(emoji: "🐞", name: "دعسوقة"),
            Picture(emoji: "🐟", name: "سمكة"),
            Picture(emoji: "🌸", name: "زهرة"),
            Picture(emoji: "🍄", name: "فطر"),
        ]

        let shadowAnimals: [Thing] = [
            Thing("🦒", "زرافة", "الزرافة"),
            Thing("🐘", "فيل", "الفيل"),
            Thing("🐇", "أرنب", "الأرنب"),
            Thing("🦀", "سلطعون", "السلطعون"),
            Thing("🐌", "حلزون", "الحلزون"),
            Thing("🦋", "فراشة", "الفراشة"),
            Thing("🐢", "سلحفاة", "السلحفاة"),
            Thing("🦆", "بطة", "البطة"),
            Thing("🐿️", "سنجاب", "السنجاب"),
            Thing("🦕", "ديناصور", "الديناصور"),
            Thing("🐓", "ديك", "الديك"),
            Thing("🦘", "كنغر", "الكنغر"),
        ]

        let shadowObjects: [Thing] = [
            Thing("🚲", "دراجة", "الدراجة"),
            Thing("✂️", "مقص", "المقص"),
            Thing("🔑", "مفتاح", "المفتاح"),
            Thing("☂️", "مظلة", "المظلة"),
            Thing("🎸", "غيتار", "الغيتار"),
            Thing("🚁", "هليكوبتر", "الهليكوبتر"),
            Thing("⚓️", "مرساة", "المرساة"),
            Thing("🍐", "إجاصة", "الإجاصة"),
            Thing("🥕", "جزرة", "الجزرة"),
            Thing("🌵", "صبّار", "الصبّار"),
            Thing("✈️", "طائرة", "الطائرة"),
            Thing("🍄", "فطر", "الفطر"),
        ]

        let groups: [ThingGroup] = [
            ThingGroup(id: "fruit", label: "فواكه", members: [
                Thing("🍎", "تفاحة", "التفاحة"), Thing("🍌", "موزة", "الموزة"),
                Thing("🍐", "إجاصة", "الإجاصة"), Thing("🍇", "عنب", "العنب"),
                Thing("🍓", "فراولة", "الفراولة"), Thing("🍒", "كرز", "الكرز"),
            ]),
            ThingGroup(id: "vegetables", label: "خضار", members: [
                Thing("🥕", "جزرة", "الجزرة"), Thing("🥦", "بروكلي", "البروكلي"),
                Thing("🌽", "ذرة", "الذرة"), Thing("🥒", "خيارة", "الخيارة"),
                Thing("🥔", "بطاطا", "البطاطا"), Thing("🫑", "فليفلة", "الفليفلة"),
            ]),
            ThingGroup(id: "vehicles", label: "وسائل نقل", members: [
                Thing("🚗", "سيارة", "السيارة"), Thing("🚌", "باص", "الباص"),
                Thing("🚲", "دراجة", "الدراجة"), Thing("🚂", "قطار", "القطار"),
                Thing("🚜", "تراكتور", "التراكتور"), Thing("✈️", "طائرة", "الطائرة"),
            ]),
            ThingGroup(id: "clothes", label: "ملابس", members: [
                Thing("👕", "قميص", "القميص"), Thing("👖", "بنطال", "البنطال"),
                Thing("🧦", "جوارب", "الجوارب"), Thing("🧢", "طاقية", "الطاقية"),
                Thing("👗", "فستان", "الفستان"), Thing("🧤", "قفازات", "القفازات"),
            ]),
            ThingGroup(id: "music", label: "آلات موسيقية", members: [
                Thing("🎸", "غيتار", "الغيتار"), Thing("🥁", "طبل", "الطبل"),
                Thing("🎺", "بوق", "البوق"), Thing("🎻", "كمان", "الكمان"),
                Thing("🎹", "بيانو", "البيانو"), Thing("🪗", "أكورديون", "الأكورديون"),
            ]),
            ThingGroup(id: "sea", label: "حيوانات بحرية", members: [
                Thing("🐳", "حوت", "الحوت"), Thing("🐬", "دلفين", "الدلفين"),
                Thing("🐙", "أخطبوط", "الأخطبوط"), Thing("🦀", "سلطعون", "السلطعون"),
                Thing("🐠", "سمكة", "السمكة"), Thing("🦈", "قرش", "القرش"),
            ]),
            ThingGroup(id: "toys", label: "ألعاب", members: [
                Thing("🧸", "دبدوب", "الدبدوب"), Thing("🪀", "يويو", "اليويو"),
                Thing("🪁", "طائرة ورقية", "الطائرة الورقية"), Thing("⚽️", "كرة", "الكرة"),
                Thing("🎈", "بالون", "البالون"), Thing("🧩", "أحجية", "الأحجية"),
            ]),
        ]

        return ThinkingPack(shapeItems: shapeItems, patternPieces: patternPieces, shadowAnimals: shadowAnimals,
                            shadowObjects: shadowObjects, groups: groups)
    }()
}
