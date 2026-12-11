# Zotero Replication Checker Locale File - Arabic (العربية)
# Modern Fluent format (.ftl)

## Menu Items
replication-checker-tools-menu = فحص المكتبة الحالية بحثاً عن دراسات التكرار
replication-checker-context-menu = البحث عن دراسات التكرار
replication-checker-context-menu-ban = حظر دراسة التكرار
replication-checker-context-menu-add-original = إضافة المقالة الأصلية
replication-checker-context-menu-add-originals = إضافة المقالات الأصلية

## Progress Messages
replication-checker-progress-checking-library = جارٍ البحث عن دراسات التكرار
replication-checker-progress-checking-collection = جارٍ البحث عن دراسات التكرار في المجموعة
replication-checker-progress-scanning-library = جارٍ فحص المكتبة...
replication-checker-progress-scanning-collection = جارٍ فحص المجموعة...
replication-checker-progress-found-dois = عدد ما له معرّف DOI من العناصر: { $itemCount } (معرّفات فريدة: { $uniqueCount })
replication-checker-progress-checking-database = جارٍ المطابقة مع قاعدة بيانات دراسات التكرار...
replication-checker-progress-no-dois = لم يُعثر في المجموعة على عناصر لها معرّف DOI
replication-checker-progress-complete = اكتمل الفحص
replication-checker-progress-failed = فشل الفحص
replication-checker-progress-match-count =
    { $count ->
        [one] عُثر على عنصر واحد له دراسات تكرار
       *[other] عدد العناصر التي لها دراسات تكرار: { $count }
    }
replication-checker-progress-copying-readonly = جارٍ نسخ العناصر من المكتبة المخصصة للقراءة فقط إلى مكتبتك الشخصية...

## Alerts
replication-checker-alert-title = Zotero Replication Checker
replication-checker-alert-no-dois-selected = لم يُعثر على معرّفات DOI في العناصر المحددة.
replication-checker-alert-no-collection = يُرجى تحديد مجموعة قبل تشغيل هذا الفحص.
replication-checker-alert-no-originals-available = لا تتوفر دراسات أصلية لدراسة التكرار هذه.
replication-checker-alert-no-doi = العنصر المحدد ليس له معرّف DOI.
replication-checker-add-original-success = تمت إضافة «{ $title }» إلى «{ $folderName }».
replication-checker-add-original-exists = العنصر «{ $title }» موجود بالفعل في مكتبتك، وقد حُدّثت وسومه وملاحظاته وعلاقاته في «{ $folderName }».
replication-checker-add-original-add-all-btn = إضافة كل المقالات الأصلية
replication-checker-add-original-confirm =
    { $count ->
        [one] عُثر لدراسة التكرار هذه على مقالة أصلية واحدة. يُرجى تحديد ما تريد إضافته إلى مكتبتك.
       *[other] عُثر لدراسة التكرار هذه على مقالات أصلية عددها { $count }. يُرجى تحديد ما تريد إضافته منها إلى مكتبتك.
    }
replication-checker-add-original-select-btn = اختر المقالات الأصلية التي تريد إضافتها
replication-checker-add-original-batch-success =
    { $newCount ->
        [one] أُضيفت مقالة أصلية جديدة واحدة إلى «{ $folderName }»، وحُدّث فيها ما عدده { $existingCount } من المقالات الأصلية الموجودة.
       *[other] أُضيفت إلى «{ $folderName }» مقالات أصلية جديدة عددها { $newCount }، وحُدّث فيها ما عدده { $existingCount } من المقالات الأصلية الموجودة.
    }
replication-checker-add-original-batch-new-only =
    { $count ->
        [one] أُضيفت مقالة أصلية واحدة إلى «{ $folderName }».
       *[other] أُضيفت إلى «{ $folderName }» مقالات أصلية عددها { $count }.
    }
replication-checker-add-original-batch-exists-only =
    { $count ->
        [one] توجد في مكتبتك بالفعل مقالة أصلية واحدة، وقد حُدّثت وسومها وملاحظاتها وعلاقاتها في «{ $folderName }».
       *[other] توجد في مكتبتك بالفعل مقالات أصلية عددها { $count }، وقد حُدّثت وسومها وملاحظاتها وعلاقاتها في «{ $folderName }».
    }
replication-checker-error-title = خطأ في Replication Checker
replication-checker-error-api = تعذّر جلب البيانات من واجهة برمجة التطبيقات (API). تحقّق من اتصالك بالإنترنت أو أعد المحاولة لاحقاً.
replication-checker-error-body =
    تعذّر فحص { $target } بحثاً عن دراسات التكرار:

    { $details }

    تعذّر جلب البيانات من واجهة برمجة التطبيقات (API). تحقّق من اتصالك بالإنترنت أو أعد المحاولة لاحقاً.
replication-checker-target-library = المكتبة الحالية
replication-checker-target-selected = العناصر المحددة
replication-checker-target-collection = المجموعة المحددة

## Ban Feature
replication-checker-ban-title = حظر دراسات التكرار
replication-checker-ban-confirm =
    { $count ->
        [one] هل تريد بالتأكيد حظر دراسة تكرار واحدة؟
       *[other] هل تريد بالتأكيد حظر { $count } من دراسات التكرار؟
    }

    ستُنقل هذه العناصر إلى سلة المحذوفات، ولن تُضاف مجدداً في عمليات الفحص القادمة.
replication-checker-ban-success =
    { $count ->
        [one] حُظرت دراسة تكرار واحدة.
       *[other] حُظر { $count } من دراسات التكرار.
    }
replication-checker-alert-no-replications-selected = لم يُحدَّد أي عنصر يمثّل دراسة تكرار.

## Dialog
replication-checker-dialog-title = عُثر على دراسات تكرار
replication-checker-dialog-intro =
    عُثر على دراسات تكرار للبحث التالي:
    «{ $title }»
replication-checker-dialog-count =
    { $count ->
        [one] عُثر على دراسة تكرار واحدة:
       *[other] دراسات التكرار التي عُثر عليها ({ $count }):
    }
replication-checker-dialog-item =
    { $index }. { $title }
    ({ $year })
       النتيجة: { $outcome }
replication-checker-dialog-more =
    { $count ->
        [one] ...ودراسة تكرار أخرى
       *[other] ...ودراسات تكرار أخرى عددها { $count }
    }
replication-checker-dialog-question = هل تريد إضافة دراسات التكرار هذه إلى مكتبتك؟
replication-checker-dialog-progress-title = أُضيفت معلومات دراسات التكرار
replication-checker-dialog-progress-line = أُضيفت معلومات دراسات التكرار إلى «{ $title }»
replication-checker-notif-replication-new =
    { $count ->
        [one] أُضيفت دراسة تكرار جديدة واحدة إلى «{ $folderName }».
       *[other] أُضيفت إلى «{ $folderName }» دراسات تكرار جديدة عددها { $count }.
    }
replication-checker-notif-replication-exists =
    { $count ->
        [one] توجد في مكتبتك بالفعل دراسة تكرار واحدة، وقد حُدّثت وسومها وملاحظاتها وعلاقاتها في «{ $folderName }».
       *[other] توجد في مكتبتك بالفعل دراسات تكرار عددها { $count }، وقد حُدّثت وسومها وملاحظاتها وعلاقاتها في «{ $folderName }».
    }
replication-checker-notif-replication-mixed =
    { $newCount ->
        [one] أُضيفت دراسة تكرار جديدة واحدة إلى «{ $folderName }»، وحُدّث فيها ما عدده { $existingCount } من دراسات التكرار الموجودة.
       *[other] أُضيفت إلى «{ $folderName }» دراسات تكرار جديدة عددها { $newCount }، وحُدّث فيها ما عدده { $existingCount } من دراسات التكرار الموجودة.
    }
replication-checker-dialog-is-replication-title = عُثر على الدراسة الأصلية
replication-checker-dialog-is-replication-message =
    { $count ->
        [one] لم يُعثر على دراسات تكرار، لكن يبدو أن هذا البحث نفسه دراسة تكرار. عُثر على مقالة أصلية واحدة. هل تريد إضافتها إلى مكتبتك؟
       *[other] لم يُعثر على دراسات تكرار، لكن يبدو أن هذا البحث نفسه دراسة تكرار. عُثر على مقالات أصلية عددها { $count }. يُرجى تحديد ما تريد إضافته منها إلى مكتبتك.
    }

## Read-Only Library Handling
replication-checker-readonly-dialog-title = تم اكتشاف مكتبة للقراءة فقط
replication-checker-readonly-dialog-message =
    { $replicationCount ->
        [one] هذه المكتبة للقراءة فقط. عثرنا فيها على دراسة تكرار واحدة (عدد العناصر المعنية: { $itemCount }).
       *[other] هذه المكتبة للقراءة فقط. عثرنا فيها على دراسات تكرار عددها { $replicationCount } (عدد العناصر المعنية: { $itemCount }).
    }

    هل تريد نسخ المقالات الأصلية ودراسات تكرارها إلى مجموعة دراسات التكرار في مكتبتك الشخصية؟

## Shared Group Library Handling
replication-checker-group-dialog-title = هل تريد الإضافة إلى مكتبة المجموعة المشتركة؟
replication-checker-group-dialog-message =
    عثر FLoRA على دراسات تكرار أو استنساخ لما عدده { $itemCount } من العناصر في مكتبة المجموعة «{ $libraryName }».

    ستؤدي إضافتها إلى إنشاء عناصر وملاحظات ووسوم يراها جميع أعضاء هذه المجموعة. ويمكنك بدلاً من ذلك نسخ المقالات الأصلية ودراسات تكرارها واستنساخها إلى مكتبتك الشخصية.
replication-checker-group-dialog-add-btn = إضافة إلى مكتبة المجموعة
replication-checker-group-dialog-copy-btn = نسخ إلى مكتبتي

## Results Messages
replication-checker-results-title-library = اكتمل فحص المكتبة
replication-checker-results-title-selected = اكتمل فحص العناصر المحددة
replication-checker-results-title-collection = اكتمل فحص المجموعة
replication-checker-results-total = عدد العناصر التي فُحصت: { $count }
replication-checker-results-dois = عدد ما له معرّف DOI من العناصر: { $count }
replication-checker-results-found =
    { $count ->
        [one] عنصر واحد له دراسات تكرار، وقد حُفظت هذه الدراسات في «{ $folderName }».
       *[other] عدد العناصر التي لها دراسات تكرار: { $count }، وقد حُفظت هذه الدراسات في «{ $folderName }».
    }
replication-checker-results-none = لم يُعثر على دراسات تكرار.
replication-checker-results-reproductions-found =
    { $count ->
        [one] عنصر واحد له دراسات استنساخ، وقد حُفظت هذه الدراسات في «{ $folderName }».
       *[other] عدد العناصر التي لها دراسات استنساخ: { $count }، وقد حُفظت هذه الدراسات في «{ $folderName }».
    }
replication-checker-results-reproductions-none = لم يُعثر على دراسات استنساخ.
replication-checker-results-footer = التفاصيل في الملاحظات. ولإعادة فحص عناصر بعينها، حدّدها وشغّل الفحص مجدداً.

## Tags
replication-checker-tag = تم تكراره
replication-checker-tag-is-replication = دراسة تكرار
replication-checker-tag-added-by-checker = أضافه Replication Checker
replication-checker-tag-success = تكرار: ناجح
replication-checker-tag-failure = تكرار: فاشل
replication-checker-tag-mixed = تكرار: مختلط
replication-checker-tag-multiple-originals = تكرار: أصول متعددة
replication-checker-tag-readonly-origin = الأصل موجود في مكتبة للقراءة فقط
replication-checker-tag-has-been-replicated = تم تكراره
replication-checker-tag-has-been-reproduced = تم استنساخه
replication-checker-tag-in-flora = في FLoRA

## Note Template
replication-checker-note-title = تم العثور على التكرارات
replication-checker-note-warning = أُنشئت هذه الملاحظة تلقائياً. إذا عدّلتها، فستُنشأ ملاحظة جديدة عند الفحص التالي، وستبقى هذه النسخة كما هي.
replication-checker-note-intro = أُجريت دراسات تكرار لهذه الدراسة:
replication-checker-note-feedback = هل وجدت هذه النتيجة مفيدة؟ شاركنا رأيك <a href="{ $url }" target="_blank">هنا</a>.
replication-checker-note-data-issues = هل وجدت أخطاء في البيانات؟ يُرجى الإبلاغ عنها <a href="{ $url }" target="_blank">هنا</a>.
replication-checker-note-footer = أنشأها Zotero Replication Checker باستخدام FLoRA، مكتبة FORRT لمحاولات الاستنساخ والتكرار

## Replication Item Details
replication-checker-li-no-title = العنوان غير متوفر
replication-checker-li-no-authors = أسماء المؤلفين غير متوفرة
replication-checker-li-no-journal = المجلة غير متوفرة
replication-checker-li-na = غ.م.
replication-checker-li-doi-label = DOI:
replication-checker-li-outcome = النتيجة حسب المؤلفين:
replication-checker-li-link = تقرير مرتبط بهذه الدراسة:

## First Run Prompt
replication-checker-prompt-title = مرحباً بك في Zotero Replication Checker!
replication-checker-prompt-first-run =
    شكراً لتثبيتك Zotero Replication Checker!

    تساعدك هذه الإضافة على اكتشاف دراسات التكرار المتعلقة بأبحاثك، بمطابقة عناصر مكتبتك مع FLoRA، مكتبة FORRT لمحاولات الاستنساخ والتكرار.

    هل تريد فحص مكتبتك بحثاً عن دراسات التكرار الآن؟

    • انقر «موافق» لبدء الفحص (قد يستغرق ذلك بضع دقائق)
    • انقر «إلغاء» للتخطي، ويمكنك الفحص لاحقاً في أي وقت من قائمة «أدوات»

reproduction-checker-readonly-dialog-title = تم اكتشاف مكتبة للقراءة فقط
reproduction-checker-readonly-dialog-message =
    هذه المكتبة للقراءة فقط. عدد العناصر التي لها دراسات استنساخ: { $itemCount }، وعدد دراسات الاستنساخ: { $reproductionCount }.

    هل تريد نسخ المقالات الأصلية ودراسات استنساخها إلى مجموعة دراسات الاستنساخ في مكتبتك الشخصية؟

## Onboarding
onboarding-check-library-title = مكتبة أو مجموعة أو عناصر
onboarding-check-library-body = استخدم قائمة «أدوات» لفحص مكتبة كاملة، أو انقر بزر الماوس الأيمن على مجموعة أو على عناصر محددة.
onboarding-check-auto-title = الفحوصات التلقائية
onboarding-check-auto-body = تُفحص العناصر الجديدة فور إضافتها، وتُفحص مكتبتك الشخصية وفق جدول زمني.
onboarding-check-original-title = إضافة المقالة الأصلية
onboarding-check-original-body = هل حفظت دراسة تكرار دون الدراسة الأصلية؟ انقر عليها بزر الماوس الأيمن لإضافة الدراسة الأصلية.
onboarding-check-ban-title = حظر دراسة التكرار
onboarding-check-ban-body = انقر بزر الماوس الأيمن على دراسة تكرار أو استنساخ غير مرغوب فيها لحظرها، فلا تُضاف مجدداً.
onboarding-results-lead = كل ما تنشئه الإضافة يُحفظ في مجموعة FLoRA واحدة، ويحمل كل بحث ملاحظات ووسوماً توضّح سبب وجوده فيها.
onboarding-results-collection-title = مجموعة FLoRA واحدة
onboarding-results-collection-body = لكلٍّ من دراسات التكرار ودراسات الاستنساخ والمقالات الأصلية المرتبطة بها مجموعة فرعية خاصة.
onboarding-results-notes-title = الملاحظات
onboarding-results-notes-body = تسرد ملاحظتا «تم العثور على التكرارات» و«تم العثور على الاستنساخات» كل دراسة ونتيجتها وروابطها.
onboarding-results-tags-title = الوسوم
onboarding-results-tags-body = صفِّ الأبحاث حسب نوعها وحسب ما انتهت إليه دراسات تكرارها أو استنساخها.
onboarding-results-links-title = ارتباط في الاتجاهين
onboarding-results-links-body = تظهر المقالات الأصلية ودراسات تكرارها أو استنساخها بوصفها عناصر ذات صلة ببعضها.
onboarding-features-title = مصمَّم لطريقة عمل الباحثين
onboarding-features-lead = بضعة أمور أخرى من المفيد معرفتها قبل البدء.
onboarding-features-privacy-title = الخصوصية في صميم التصميم
onboarding-features-privacy-body = لا تُرسَل معرّفات DOI الخاصة بك. لا يغادر جهازك سوى أول 3 أحرف من رمز مُموَّه (قيمة تجزئة)، وتجري المطابقة على جهازك.
onboarding-features-groups-title = مكتبات المجموعات المشتركة
onboarding-features-new = جديد
onboarding-features-groups-body = أنت تختار في «الإعدادات»: السؤال أولاً، أو الإضافة دائماً، أو إضافة الوسوم والملاحظات فقط.
onboarding-features-autocheck-title = الفحوصات المجدولة
onboarding-features-autocheck-body = يومياً أو أسبوعياً أو شهرياً، لمكتبتك الشخصية أو لمكتبات المجموعات أو لكلتيهما.
onboarding-features-readonly-title = المكتبات للقراءة فقط
onboarding-features-readonly-body = تستأذنك الإضافة أولاً، ثم تنسخ المقالات الأصلية والدراسات إلى مكتبتك الشخصية.
onboarding-features-banned-title = قائمة المحظورات
onboarding-features-banned-body = اطّلع في «الإعدادات» على كل ما حظرته، واستعِده متى شئت.
onboarding-features-verdict-title = اقرأ التقارير
onboarding-features-verdict-body = تبيّن الوسوم ما خلص إليه مؤلفو دراسة التكرار. فقد تفشل دراسة التكرار بالصدفة، أو بسبب ضعف القوة الإحصائية أو عيوب فيها، أو لتغيّر الظروف، لذا اقرأ التقرير قبل الحكم على الدراسة الأصلية.
onboarding-features-languages-title = اللغات المدعومة: { $languageCount }
onboarding-features-languages-body = تعمل بلغة واجهة زوتيرو.
onboarding-welcome-title = هل أُجريت دراسات تكرار لأيٍّ من الأبحاث في مكتبتك؟
onboarding-welcome-lead = يقارن Replication Checker مكتبتك مع FLoRA، مكتبة FORRT لمحاولات الاستنساخ والتكرار، ويُظهر الأبحاث التي أُجريت لها دراسات تكرار أو استنساخ.
onboarding-welcome-tags-title = الوسوم
onboarding-welcome-tags-body = اعرف أيّ الأبحاث لها دراسات تكرار، وما كانت نتائجها.
onboarding-welcome-notes-title = الملاحظات
onboarding-welcome-notes-body = يحصل كل بحث مطابق على ملاحظة تضم دراساته ونتائجها وروابط DOI.
onboarding-welcome-studies-title = الدراسات
onboarding-welcome-studies-body = تُضاف دراسات التكرار والاستنساخ إلى مجموعة FLoRA واحدة.
onboarding-check-title = افحص ما تشاء، قليلاً كان أو كثيراً
onboarding-check-lead = شغّل الفحص على مكتبة كاملة أو مجموعة واحدة أو بضعة عناصر محددة.
onboarding-results-title = كل شيء في مكان واحد
onboarding-atlas-title = اطّلع على الصورة الكاملة
onboarding-atlas-lead = في «حرّر ← الإعدادات ← Replication Checker» تجد أعداد FLoRA المحدّثة لكل مكتبة من مكتباتك.
onboarding-atlas-stats-title = كل DOI يُحتسب مرة واحدة
onboarding-atlas-stats-body = إذا حُفظ البحث نفسه مرتين، فإنه يُحتسب مرة واحدة. ولا تُحتسب العناصر التي ليس لها معرّف DOI صالح.
onboarding-atlas-open-title = فتح في FLoRA Atlas
onboarding-atlas-open-body = استكشف في FLoRA Atlas الأبحاث التي رصدتها الإضافة. القائمة مشفّرة، وتنتهي صلاحية الرابط بعد 30 يوماً.
onboarding-scan-title = هل أنت مستعد لفحص مكتبتك؟
onboarding-scan-lead = قد يستغرق الفحص الأول بضع دقائق حسب حجم مكتبتك.
onboarding-scan-note = يمكنك أيضاً الفحص لاحقاً من قائمة «أدوات»، وإعادة فتح هذا الدليل من قائمة «مساعدة».
onboarding-btn-next = التالي
onboarding-btn-back = السابق
onboarding-btn-skip = تخطّي الجولة
onboarding-btn-done = ابدأ
onboarding-btn-scan = فحص مكتبتي
onboarding-btn-later = ليس الآن
onboarding-btn-close = إغلاق
onboarding-step = الخطوة { $current } من { $total }

## Reproduction Feature - Menu Items
reproduction-checker-context-menu-ban = حظر دراسة الاستنساخ

## Reproduction Feature - Tags
reproduction-checker-tag = تم استنساخه
reproduction-checker-tag-is-reproduction = دراسة استنساخ
reproduction-checker-tag-added-by-checker = أضافه Replication Checker
reproduction-checker-tag-readonly-origin = الأصل موجود في مكتبة للقراءة فقط

## Reproduction Feature - Outcome Tags
reproduction-checker-tag-outcome-cs-robust = استنساخ: نجح حسابياً، قوي
reproduction-checker-tag-outcome-cs-challenges = استنساخ: نجح حسابياً، تحديات في المتانة
reproduction-checker-tag-outcome-cs-not-checked = استنساخ: نجح حسابياً، لم تُفحص المتانة
reproduction-checker-tag-outcome-ci-robust = استنساخ: مشاكل حسابية، قوي
reproduction-checker-tag-outcome-ci-challenges = استنساخ: مشاكل حسابية، تحديات في المتانة
reproduction-checker-tag-outcome-ci-not-checked = استنساخ: مشاكل حسابية، لم تُفحص المتانة
reproduction-checker-tag-multiple-originals = استنساخ: أصول متعددة

## Reproduction Feature - Note Template
reproduction-checker-note-title = تم العثور على الاستنساخات
reproduction-checker-note-warning = أُنشئت هذه الملاحظة تلقائياً. إذا عدّلتها، فستُنشأ ملاحظة جديدة عند الفحص التالي، وستبقى هذه النسخة كما هي.
reproduction-checker-note-intro = أُجريت دراسات استنساخ لهذه الدراسة:
reproduction-checker-note-feedback = هل وجدت هذه النتيجة مفيدة؟ شاركنا رأيك <a href="{ $url }" target="_blank">هنا</a>.
reproduction-checker-note-data-issues = هل وجدت أخطاء في البيانات؟ يُرجى الإبلاغ عنها <a href="{ $url }" target="_blank">هنا</a>.
reproduction-checker-note-footer = أنشأها Zotero Replication Checker باستخدام FLoRA، مكتبة FORRT لمحاولات الاستنساخ والتكرار

## Reproduction Feature - Item Details
reproduction-checker-li-no-title = العنوان غير متوفر
reproduction-checker-li-no-authors = أسماء المؤلفين غير متوفرة
reproduction-checker-li-no-journal = المجلة غير متوفرة
reproduction-checker-li-na = غ.م.
reproduction-checker-li-doi-label = DOI:
reproduction-checker-li-outcome = نتيجة الاستنساخ:
reproduction-checker-li-link = تقرير مرتبط بهذه الدراسة:

## Reproduction Feature - Alerts
reproduction-checker-alert-no-reproductions-selected = لم يُحدَّد أي عنصر يمثّل دراسة استنساخ.
reproduction-checker-ban-title = حظر دراسات الاستنساخ
reproduction-checker-ban-confirm =
    { $count ->
        [one] هل تريد بالتأكيد حظر دراسة استنساخ واحدة؟
       *[other] هل تريد بالتأكيد حظر { $count } من دراسات الاستنساخ؟
    }

    ستُنقل هذه العناصر إلى سلة المحذوفات، ولن تُضاف مجدداً في عمليات الفحص القادمة.
reproduction-checker-ban-success =
    { $count ->
        [one] حُظرت دراسة استنساخ واحدة.
       *[other] حُظر { $count } من دراسات الاستنساخ.
    }

## Reproduction Feature - Dialog
replication-checker-dialog-title-studies = عُثر على دراسات ذات صلة
replication-checker-dialog-intro-studies =
    عُثر على دراسات للبحث التالي:
    «{ $title }»
replication-checker-dialog-question-studies = هل تريد إضافة هذه المعلومات إلى مكتبتك؟
reproduction-checker-dialog-title = عُثر على دراسات استنساخ
reproduction-checker-dialog-intro =
    عُثر على دراسات استنساخ للبحث التالي:
    «{ $title }»
reproduction-checker-dialog-count =
    { $count ->
        [one] عُثر على دراسة استنساخ واحدة:
       *[other] دراسات الاستنساخ التي عُثر عليها ({ $count }):
    }
reproduction-checker-dialog-item =
    { $index }. { $title }
    ({ $year })
       النتيجة: { $outcome }
reproduction-checker-dialog-more =
    { $count ->
        [one] ...ودراسة استنساخ أخرى
       *[other] ...ودراسات استنساخ أخرى عددها { $count }
    }
reproduction-checker-dialog-question = هل تريد إضافة دراسات الاستنساخ هذه إلى مكتبتك؟
reproduction-checker-dialog-progress-title = أُضيفت معلومات دراسات الاستنساخ
reproduction-checker-dialog-progress-line = أُضيفت معلومات دراسات الاستنساخ إلى «{ $title }»

## Reproduction Feature - Progress
reproduction-checker-progress-reproductions-found =
    { $count ->
        [one] عُثر على عنصر واحد له دراسات استنساخ
       *[other] عدد العناصر التي لها دراسات استنساخ: { $count }
    }

## Preference Pane
pref-autocheck-title = الفحص التلقائي للمكتبة بحثاً عن دراسات التكرار
pref-autocheck-description = فحص مكتبتك تلقائياً بحثاً عن دراسات التكرار على فترات منتظمة
pref-autocheck-disabled = معطّل (الفحص اليدوي فقط)
pref-autocheck-daily = يومياً (فحص كل 24 ساعة)
pref-autocheck-weekly = أسبوعياً (فحص كل 7 أيام)
pref-autocheck-monthly = شهرياً (فحص كل 30 يوماً)
pref-autocheck-new-items = فحص عناصر المكتبة الجديدة تلقائياً فور إضافتها (موصى به)
pref-autocheck-new-items-hint = عطّل هذا الخيار إذا كنت تفضّل إجراء جميع الفحوصات يدوياً.
pref-autocheck-note = يعمل الفحص التلقائي في الخلفية ما دام زوتيرو مفتوحاً. ويظل بإمكانك الفحص يدوياً من قائمة «أدوات».
pref-folder-title = اسم مجموعة دراسات التكرار
pref-repro-folder-title = اسم مجموعة دراسات الاستنساخ
pref-originals-replication-folder-title = مجموعة المقالات الأصلية (لدراسات التكرار)
pref-originals-reproduction-folder-title = مجموعة المقالات الأصلية (لدراسات الاستنساخ)

## Collection Names
pref-root-folder-title = مجموعة FLoRA الرئيسية
pref-collections-title = أسماء مجموعات FLoRA
pref-collections-description = انقر على القلم لإعادة تسمية مجموعة، ثم على علامة الصح للحفظ. تُعاد تسمية المجموعات فوراً، وتبقى كل العناصر في مكانها.
pref-collections-edit = إعادة تسمية
pref-collections-save = حفظ
pref-collections-cancel = إلغاء
pref-collections-error-empty = أدخل اسماً.
pref-collections-error-duplicate = هناك مجموعة FLoRA أخرى تستخدم هذا الاسم.
pref-collections-error-save = تعذّرت إعادة تسمية المجموعة. يُرجى المحاولة مرة أخرى.
pref-autocheck-libraries-title = المكتبات المشمولة في الفحوصات المجدولة
pref-autocheck-libraries-personal = المكتبة الشخصية فقط (موصى به)
pref-autocheck-libraries-groups = مكتبات المجموعات فقط
pref-autocheck-libraries-all = كل المكتبات
pref-autocheck-libraries-hint = تُتخطّى مكتبات المجموعات التي لا تملك فيها سوى صلاحية القراءة، إذ لا يمكن إضافة شيء إليها.
pref-group-add-title = إضافة عناصر إلى مكتبات المجموعات
pref-group-add-ask = السؤال في كل مرة (موصى به)
pref-group-add-always = إضافة العناصر دائماً
pref-group-add-tags = إضافة الوسوم والملاحظات فقط، دون عناصر جديدة
pref-group-add-hint = ينطبق على مكتبات المجموعات التي يمكنك تعديلها. أما المكتبات المخصصة للقراءة فقط، فتستأذنك الإضافة دائماً قبل النسخ إلى مكتبتك الشخصية.

## Stats Pane
pref-stats-title = إحصاءات FLoRA الخاصة بك
pref-stats-description = إحصاءات مبنية على مكتبة زوتيرو الحالية
pref-stats-has-replication = مقالات لها دراسات تكرار
pref-stats-has-reproduction = مقالات لها دراسات استنساخ
pref-stats-is-replication = مقالات تبيّن أنها دراسات تكرار
pref-stats-originals = المقالات الأصلية التي رصدتها الإضافة
pref-stats-refresh = تحديث الإحصاءات
pref-stats-no-originals = لم يُعثر في مكتبتك على مقالات أصلية رصدتها الإضافة. شغّل البحث عن دراسات التكرار أولاً.
pref-stats-open-atlas = فتح في FLoRA Atlas ↗
pref-stats-view-flora = عرض قاعدة بيانات FLoRA ←
pref-stats-library = المكتبة:
pref-stats-no-doi-note =
    { $count ->
        [one] عنصر واحد رصدته الإضافة ليس له معرّف DOI صالح — لذلك لا يُحتسب أعلاه ولا يُرسَل إلى Atlas
       *[other] { $count } من العناصر التي رصدتها الإضافة ليس لها معرّف DOI صالح — لذلك لا تُحتسب أعلاه ولا تُرسَل إلى Atlas
    }
pref-stats-atlas-clipboard =
    { $count ->
        [one] نُسخ معرّف DOI واحد — الصقه في حقل البحث عن DOI في Atlas
       *[other] نُسخت معرّفات DOI عددها { $count } — الصقها في حقل البحث عن DOI في Atlas
    }

pref-blacklist-title = دراسات التكرار المحظورة
pref-blacklist-description = إدارة دراسات التكرار التي حظرت ظهورها في مكتبتك
pref-blacklist-col-replication = دراسة التكرار
pref-blacklist-col-original = المقالة الأصلية
pref-blacklist-col-type = النوع
pref-blacklist-col-banned = تاريخ الحظر
pref-blacklist-empty = لا توجد دراسات تكرار محظورة
pref-blacklist-remove = رفع الحظر عن المحدد
pref-blacklist-clear = إفراغ قائمة المحظورات
pref-blacklist-hint = لن تُضاف دراسات التكرار المحظورة مجدداً في عمليات الفحص القادمة. ويمكنك حظر دراسة تكرار من قائمة السياق.
