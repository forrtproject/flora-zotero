# Zotero Replication Checker Locale File - Chinese Simplified (简体中文)
# Modern Fluent format (.ftl)

## Menu Items
replication-checker-tools-menu = 检查当前文献库中的重复研究
replication-checker-context-menu = 检查重复研究
replication-checker-context-menu-ban = 屏蔽重复研究
replication-checker-context-menu-add-original = 添加原始文献
replication-checker-context-menu-add-originals = 添加原始文献

## Progress Messages
replication-checker-progress-checking-library = 正在检查重复研究
replication-checker-progress-checking-collection = 正在检查分类中的重复研究
replication-checker-progress-scanning-library = 正在扫描文献库……
replication-checker-progress-scanning-collection = 正在扫描分类……
replication-checker-progress-found-dois = 找到 { $itemCount } 个含 DOI 的条目（去重后 { $uniqueCount } 个）
replication-checker-progress-checking-database = 正在与重复研究数据库比对……
replication-checker-progress-no-dois = 此分类中没有含 DOI 的条目
replication-checker-progress-complete = 检查完成
replication-checker-progress-failed = 检查失败
replication-checker-progress-match-count =
    { $count ->
        [one] 找到 1 个有重复研究的条目
       *[other] 找到 { $count } 个有重复研究的条目
    }
replication-checker-progress-copying-readonly = 正在将只读文献库中的条目复制到个人文献库……

## Alerts
replication-checker-alert-title = Zotero Replication Checker
replication-checker-alert-no-dois-selected = 所选条目中未找到 DOI。
replication-checker-alert-no-collection = 请在运行此检查前先选择一个分类。
replication-checker-alert-no-originals-available = 此重复研究没有可用的原始研究。
replication-checker-alert-no-doi = 所选条目没有 DOI。
replication-checker-add-original-success = 已将“{ $title }”添加到“{ $folderName }”。
replication-checker-add-original-exists = “{ $title }”已在您的文献库中——已在“{ $folderName }”中更新其标签、笔记和关联。
replication-checker-add-original-add-all-btn = 添加全部原始文献
replication-checker-add-original-confirm =
    { $count ->
        [one] 为此重复研究找到 1 篇原始文献。请选择要添加到文献库的原始文献。
       *[other] 为此重复研究找到 { $count } 篇原始文献。请选择要添加到文献库的原始文献。
    }
replication-checker-add-original-select-btn = 选择要添加的原始文献
replication-checker-add-original-batch-success =
    { $newCount ->
        [one] 已在“{ $folderName }”中新增 1 篇原始文献，并更新了 { $existingCount } 篇已有的原始文献。
       *[other] 已在“{ $folderName }”中新增 { $newCount } 篇原始文献，并更新了 { $existingCount } 篇已有的原始文献。
    }
replication-checker-add-original-batch-new-only =
    { $count ->
        [one] 已将 1 篇原始文献添加到“{ $folderName }”。
       *[other] 已将 { $count } 篇原始文献添加到“{ $folderName }”。
    }
replication-checker-add-original-batch-exists-only =
    { $count ->
        [one] 1 篇原始文献已在您的文献库中——已在“{ $folderName }”中更新其标签、笔记和关联。
       *[other] { $count } 篇原始文献已在您的文献库中——已在“{ $folderName }”中更新其标签、笔记和关联。
    }
replication-checker-error-title = Replication Checker - 错误
replication-checker-error-api = 无法从 API 获取数据。请检查网络连接，或稍后重试。
replication-checker-error-body =
    无法为{ $target }检查重复研究：

    { $details }

    无法从 API 获取数据。请检查网络连接，或稍后重试。
replication-checker-target-library = 当前文献库
replication-checker-target-selected = 所选条目
replication-checker-target-collection = 所选分类

## Ban Feature
replication-checker-ban-title = 屏蔽重复研究
replication-checker-ban-confirm =
    { $count ->
        [one] 确定要屏蔽 1 篇重复研究吗？
       *[other] 确定要屏蔽 { $count } 篇重复研究吗？
    }

    这些条目将被移到回收站，以后检查时也不会再被添加。
replication-checker-ban-success =
    { $count ->
        [one] 已屏蔽 1 篇重复研究。
       *[other] 已屏蔽 { $count } 篇重复研究。
    }
replication-checker-alert-no-replications-selected = 未选择任何重复研究条目。

## Dialog
replication-checker-dialog-title = 找到重复研究
replication-checker-dialog-intro =
    为以下文献找到重复研究：
    “{ $title }”
replication-checker-dialog-count =
    { $count ->
        [one] 找到 1 篇重复研究：
       *[other] 找到 { $count } 篇重复研究：
    }
replication-checker-dialog-item =
    { $index }. { $title }
    （{ $year }）
       结果：{ $outcome }
replication-checker-dialog-more =
    { $count ->
        [one] ……另有 1 篇重复研究
       *[other] ……另有 { $count } 篇重复研究
    }
replication-checker-dialog-question = 是否添加重复研究信息？
replication-checker-dialog-progress-title = 已添加重复研究信息
replication-checker-dialog-progress-line = 已向“{ $title }”添加重复研究信息
replication-checker-notif-replication-new =
    { $count ->
        [one] 已将 1 篇新的重复研究添加到“{ $folderName }”。
       *[other] 已将 { $count } 篇新的重复研究添加到“{ $folderName }”。
    }
replication-checker-notif-replication-exists =
    { $count ->
        [one] 1 篇重复研究已在您的文献库中——已在“{ $folderName }”中更新其标签、笔记和关联。
       *[other] { $count } 篇重复研究已在您的文献库中——已在“{ $folderName }”中更新其标签、笔记和关联。
    }
replication-checker-notif-replication-mixed =
    { $newCount ->
        [one] 已在“{ $folderName }”中新增 1 篇重复研究，并更新了 { $existingCount } 篇已有的重复研究。
       *[other] 已在“{ $folderName }”中新增 { $newCount } 篇重复研究，并更新了 { $existingCount } 篇已有的重复研究。
    }
replication-checker-dialog-is-replication-title = 找到原始研究
replication-checker-dialog-is-replication-message =
    { $count ->
        [one] 未找到重复研究，但这篇文献本身似乎是一项重复研究。找到 1 篇原始文献，是否将其添加到您的文献库？
       *[other] 未找到重复研究，但这篇文献本身似乎是一项重复研究。找到 { $count } 篇原始文献，请选择要添加到文献库的原始文献。
    }

## Read-Only Library Handling
replication-checker-readonly-dialog-title = 检测到只读文献库
replication-checker-readonly-dialog-message =
    { $replicationCount ->
        [one] 此文献库为只读。我们找到 { $itemCount } 个有重复研究的条目，共 1 篇重复研究。
       *[other] 此文献库为只读。我们找到 { $itemCount } 个有重复研究的条目，共 { $replicationCount } 篇重复研究。
    }

    是否将原始文献及其重复研究复制到您个人文献库的重复研究分类中？

## Shared Group Library Handling
replication-checker-group-dialog-title = 添加到共享群组文库？
replication-checker-group-dialog-message =
    FLoRA 在群组文库“{ $libraryName }”中为 { $itemCount } 个条目找到了重复研究或复现研究。

    添加后，会创建此群组所有成员都能看到的条目、笔记和标签。您也可以改为将原始文献及其重复研究和复现研究复制到个人文献库。
replication-checker-group-dialog-add-btn = 添加到群组文库
replication-checker-group-dialog-copy-btn = 复制到我的文库

## Results Messages
replication-checker-results-title-library = 文献库扫描完成
replication-checker-results-title-selected = 所选条目扫描完成
replication-checker-results-title-collection = 分类扫描完成
replication-checker-results-total = 已检查条目总数：{ $count }
replication-checker-results-dois = 含 DOI 的条目：{ $count }
replication-checker-results-found =
    { $count ->
        [one] 1 个条目有重复研究，已存入“{ $folderName }”。
       *[other] { $count } 个条目有重复研究，已存入“{ $folderName }”。
    }
replication-checker-results-none = 未找到重复研究。
replication-checker-results-reproductions-found =
    { $count ->
        [one] 1 个条目有复现研究，已存入“{ $folderName }”。
       *[other] { $count } 个条目有复现研究，已存入“{ $folderName }”。
    }
replication-checker-results-reproductions-none = 未找到复现研究。
replication-checker-results-footer = 查看笔记了解详情，或选择条目重新检查。

## Tags
replication-checker-tag = 已被重复
replication-checker-tag-is-replication = 是重复研究
replication-checker-tag-added-by-checker = 由 Replication Checker 添加
replication-checker-tag-success = 重复研究：成功
replication-checker-tag-failure = 重复研究：失败
replication-checker-tag-mixed = 重复研究：混合结果
replication-checker-tag-multiple-originals = 重复研究：多篇原始文献
replication-checker-tag-readonly-origin = 原始文献在只读文献库中
replication-checker-tag-has-been-replicated = 已被重复
replication-checker-tag-has-been-reproduced = 已被复现
replication-checker-tag-in-flora = 收录于 FLoRA

## Note Template
replication-checker-note-title = 找到重复研究
replication-checker-note-warning = 此笔记为自动生成。如果您编辑了它，下次检查时会新建一条笔记，而此版本将原样保留。
replication-checker-note-intro = 本研究已有以下重复研究：
replication-checker-note-feedback = 您觉得此结果有用吗？请在<a href="{ $url }" target="_blank">此处</a>提供反馈！
replication-checker-note-data-issues = 您发现数据中有任何问题吗？请在<a href="{ $url }" target="_blank">此处</a>反馈！
replication-checker-note-footer = 由 Zotero Replication Checker 使用 FLoRA（FORRT Library of Reproduction and Replication Attempts）生成

## Replication Item Details
replication-checker-li-no-title = 无可用标题
replication-checker-li-no-authors = 无作者信息
replication-checker-li-no-journal = 无期刊信息
replication-checker-li-na = 无
replication-checker-li-doi-label = DOI：
replication-checker-li-outcome = 作者报告的结果：
replication-checker-li-link = 本研究有关联报告：

## First Run Prompt
replication-checker-prompt-title = 欢迎使用 Zotero Replication Checker！
replication-checker-prompt-first-run =
    感谢您安装 Zotero Replication Checker！

    此插件将您文献库中的条目与 FLoRA（FORRT Library of Reproduction and Replication Attempts）进行比对，帮助您发现相关的重复研究。

    是否现在扫描您的文献库，查找重复研究？

    • 单击“确定”开始扫描（可能需要几分钟）
    • 单击“取消”跳过——之后随时可以从“工具”菜单进行扫描

reproduction-checker-readonly-dialog-title = 检测到只读文献库
reproduction-checker-readonly-dialog-message =
    此文献库为只读。我们找到 { $itemCount } 个有复现研究的条目，共 { $reproductionCount } 篇复现研究。

    是否将原始文献及其复现研究复制到您个人文献库的复现研究分类中？

## Onboarding
onboarding-check-library-title = 文献库、分类或条目
onboarding-check-library-body = 使用“工具”菜单检查整个文献库，或右键单击分类或所选条目。
onboarding-check-auto-title = 自动检查
onboarding-check-auto-body = 新条目在添加时即会检查，个人文献库则按计划定期检查。
onboarding-check-original-title = 添加原始文献
onboarding-check-original-body = 保存了重复研究，却没有其原始研究？右键单击它即可添加原始研究。
onboarding-check-ban-title = 屏蔽重复研究
onboarding-check-ban-body = 右键单击不需要的重复研究或复现研究即可将其屏蔽，之后不会再被添加。
onboarding-results-lead = 插件创建的所有内容都放在一个 FLoRA 分类中，每篇论文都附有笔记和标签，说明它为何出现在这里。
onboarding-results-collection-title = 一个 FLoRA 分类
onboarding-results-collection-body = 重复研究、复现研究和关联的原始文献各有一个子分类。
onboarding-results-notes-title = 笔记
onboarding-results-notes-body = “找到重复研究”和“找到复现研究”这两条笔记会列出每项研究及其结果和链接。
onboarding-results-tags-title = 标签
onboarding-results-tags-body = 按论文的类型以及重复或复现的结果进行筛选。
onboarding-results-links-title = 双向关联
onboarding-results-links-body = 原始研究与其重复或复现研究互为相关条目。
onboarding-features-title = 专为研究者的工作方式而设计
onboarding-features-lead = 开始之前，还有几点值得了解。
onboarding-features-privacy-title = 隐私优先
onboarding-features-privacy-body = 您的 DOI 不会被发送。只有 DOI 哈希值的前 3 个字符会离开您的电脑，匹配在本地完成。
onboarding-features-groups-title = 共享群组文库
onboarding-features-new = 新功能
onboarding-features-groups-body = 在“设置”中由您决定：先询问、始终添加，或仅添加标签和笔记。
onboarding-features-autocheck-title = 定期检查
onboarding-features-autocheck-body = 可每天、每周或每月检查个人文献库、群组文库或两者。
onboarding-features-readonly-title = 只读文献库
onboarding-features-readonly-body = 插件会先询问，再将原始文献和相关研究复制到您的个人文献库。
onboarding-features-banned-title = 屏蔽列表
onboarding-features-banned-body = 在“设置”中查看所有已屏蔽的内容，并可随时恢复。
onboarding-features-verdict-title = 阅读报告
onboarding-features-verdict-body = 标签显示的是重复研究作者得出的结论。重复研究可能因偶然、统计检验力低或自身缺陷而失败，也可能因为条件发生了变化，因此在评判原始研究之前，请先查看报告。
onboarding-features-languages-title = { $languageCount } 种语言
onboarding-features-languages-body = 与 Zotero 的界面语言保持一致。
onboarding-welcome-title = 您文献库中的研究被重复过吗？
onboarding-welcome-lead = Replication Checker 将您的文献库与 FLoRA（FORRT Library of Reproduction and Replication Attempts）比对，显示哪些论文已被重复或复现。
onboarding-welcome-tags-title = 标签
onboarding-welcome-tags-body = 查看哪些论文有重复研究及其结果。
onboarding-welcome-notes-title = 笔记
onboarding-welcome-notes-body = 每篇匹配到的论文都会附上一条笔记，列出相关研究、结果和 DOI 链接。
onboarding-welcome-studies-title = 研究
onboarding-welcome-studies-body = 重复研究和复现研究都会添加到同一个 FLoRA 分类中。
onboarding-check-title = 检查范围由您决定
onboarding-check-lead = 可以检查整个文献库、单个分类或几个所选条目。
onboarding-results-title = 所有内容集中在一处
onboarding-atlas-title = 查看全局
onboarding-atlas-lead = 在“编辑 → 设置 → Replication Checker”中可查看每个文献库的实时 FLoRA 统计。
onboarding-atlas-stats-title = 按 DOI 去重计数
onboarding-atlas-stats-body = 同一论文保存两次只计一次。没有可用 DOI 的条目不计入。
onboarding-atlas-open-title = 在 FLoRA Atlas 中打开
onboarding-atlas-open-body = 在 Atlas 中浏览插件已标记的论文。该列表经过加密，链接 30 天后失效。
onboarding-scan-title = 准备好扫描您的文献库了吗？
onboarding-scan-lead = 首次扫描可能需要几分钟，具体取决于文献库的大小。
onboarding-scan-note = 您也可以稍后从“工具”菜单扫描，并从“帮助”菜单重新打开本指南。
onboarding-btn-next = 下一步
onboarding-btn-back = 上一步
onboarding-btn-skip = 跳过导览
onboarding-btn-done = 开始使用
onboarding-btn-scan = 扫描文献库
onboarding-btn-later = 以后再说
onboarding-btn-close = 关闭
onboarding-step = 第 { $current } 步，共 { $total } 步

## Reproduction Feature - Menu Items
reproduction-checker-context-menu-ban = 屏蔽复现研究

## Reproduction Feature - Tags
reproduction-checker-tag = 已被复现
reproduction-checker-tag-is-reproduction = 是复现研究
reproduction-checker-tag-added-by-checker = 由 Replication Checker 添加
reproduction-checker-tag-readonly-origin = 原始文献在只读文献库中

## Reproduction Feature - Outcome Tags
reproduction-checker-tag-outcome-cs-robust = 复现研究：计算成功，结果稳健
reproduction-checker-tag-outcome-cs-challenges = 复现研究：计算成功，稳健性存在挑战
reproduction-checker-tag-outcome-cs-not-checked = 复现研究：计算成功，稳健性未检查
reproduction-checker-tag-outcome-ci-robust = 复现研究：存在计算问题，结果稳健
reproduction-checker-tag-outcome-ci-challenges = 复现研究：存在计算问题，稳健性存在挑战
reproduction-checker-tag-outcome-ci-not-checked = 复现研究：存在计算问题，稳健性未检查
reproduction-checker-tag-multiple-originals = 复现研究：多篇原始文献

## Reproduction Feature - Note Template
reproduction-checker-note-title = 找到复现研究
reproduction-checker-note-warning = 此笔记为自动生成。如果您对其进行编辑，下次检查时将创建新笔记，本版本将保持原样。
reproduction-checker-note-intro = 本研究已有以下复现研究：
reproduction-checker-note-feedback = 您觉得此结果有用吗？请在<a href="{ $url }" target="_blank">此处</a>提供反馈！
reproduction-checker-note-data-issues = 您发现数据中有任何问题吗？请在<a href="{ $url }" target="_blank">此处</a>反馈！
reproduction-checker-note-footer = 由 Zotero Replication Checker 使用 FLoRA（FORRT Library of Reproduction and Replication Attempts）生成

## Reproduction Feature - Item Details
reproduction-checker-li-no-title = 无可用标题
reproduction-checker-li-no-authors = 无作者信息
reproduction-checker-li-no-journal = 无期刊信息
reproduction-checker-li-na = 无
reproduction-checker-li-doi-label = DOI：
reproduction-checker-li-outcome = 复现结果：
reproduction-checker-li-link = 本研究有关联报告：

## Reproduction Feature - Alerts
reproduction-checker-alert-no-reproductions-selected = 未选择任何复现研究条目。
reproduction-checker-ban-title = 屏蔽复现研究
reproduction-checker-ban-confirm =
    { $count ->
        [one] 确定要屏蔽 1 篇复现研究吗？
       *[other] 确定要屏蔽 { $count } 篇复现研究吗？
    }

    这些条目将被移到回收站，以后检查时也不会再被添加。
reproduction-checker-ban-success =
    { $count ->
        [one] 已屏蔽 1 篇复现研究。
       *[other] 已屏蔽 { $count } 篇复现研究。
    }

## Reproduction Feature - Dialog
replication-checker-dialog-title-studies = 找到相关研究
replication-checker-dialog-intro-studies =
    为以下文献找到相关研究：
    “{ $title }”
replication-checker-dialog-question-studies = 是否将这些信息添加到您的文献库？
reproduction-checker-dialog-title = 找到复现研究
reproduction-checker-dialog-intro =
    为以下文献找到复现研究：
    “{ $title }”
reproduction-checker-dialog-count =
    { $count ->
        [one] 找到 1 篇复现研究：
       *[other] 找到 { $count } 篇复现研究：
    }
reproduction-checker-dialog-item =
    { $index }. { $title }
    （{ $year }）
       结果：{ $outcome }
reproduction-checker-dialog-more =
    { $count ->
        [one] ……另有 1 篇复现研究
       *[other] ……另有 { $count } 篇复现研究
    }
reproduction-checker-dialog-question = 是否添加复现研究信息？
reproduction-checker-dialog-progress-title = 已添加复现研究信息
reproduction-checker-dialog-progress-line = 已向“{ $title }”添加复现研究信息

## Reproduction Feature - Progress
reproduction-checker-progress-reproductions-found =
    { $count ->
        [one] 找到 1 个有复现研究的条目
       *[other] 找到 { $count } 个有复现研究的条目
    }

## Preference Pane
pref-autocheck-title = 自动检查文献库中的重复研究
pref-autocheck-description = 定期自动检查您的文献库中是否有重复研究
pref-autocheck-disabled = 已禁用（仅手动检查）
pref-autocheck-daily = 每日（每 24 小时检查一次）
pref-autocheck-weekly = 每周（每 7 天检查一次）
pref-autocheck-monthly = 每月（每 30 天检查一次）
pref-autocheck-new-items = 自动检查新添加到文献库的条目（推荐）
pref-autocheck-new-items-hint = 如果您希望手动运行所有重复研究检查，请禁用此选项。
pref-autocheck-note = Zotero 运行时，自动检查会在后台进行。您仍可通过“工具”菜单手动检查。
pref-folder-title = 重复研究分类名称
pref-repro-folder-title = 复现研究分类名称
pref-originals-replication-folder-title = 原始文献分类（关联重复研究）
pref-originals-reproduction-folder-title = 原始文献分类（关联复现研究）

## Collection Names
pref-root-folder-title = FLoRA 主分类
pref-collections-title = FLoRA 分类名称
pref-collections-description = 点击铅笔图标重命名分类，再点击对勾保存。分类会立即重命名，所有条目保持原位。
pref-collections-edit = 重命名
pref-collections-save = 保存
pref-collections-cancel = 取消
pref-collections-error-empty = 请输入名称。
pref-collections-error-duplicate = 另一个 FLoRA 分类已使用此名称。
pref-collections-error-save = 无法重命名分类，请重试。
pref-autocheck-libraries-title = 定期检查包含的文献库
pref-autocheck-libraries-personal = 仅个人文献库（推荐）
pref-autocheck-libraries-groups = 仅群组文库
pref-autocheck-libraries-all = 所有文献库
pref-autocheck-libraries-hint = 只读的群组文库会被跳过，因为无法向其中添加内容。
pref-group-add-title = 向群组文库添加条目
pref-group-add-ask = 每次询问（推荐）
pref-group-add-always = 始终添加条目
pref-group-add-tags = 仅添加标签和笔记，不添加新条目
pref-group-add-hint = 适用于您可以编辑的群组文库。对于只读文献库，插件在复制到个人文献库之前总会先询问。

## Stats Pane
pref-stats-title = 您的 FLoRA 统计
pref-stats-description = 基于您当前 Zotero 文献库的统计数据
pref-stats-has-replication = 有重复研究的文献
pref-stats-has-reproduction = 有复现研究的文献
pref-stats-is-replication = 被识别为重复研究的文献
pref-stats-originals = 已标记的原始文献
pref-stats-refresh = 刷新统计
pref-stats-no-originals = 您的文献库中还没有已标记的原始文献。请先运行一次重复研究检查。
pref-stats-open-atlas = 在 FLoRA Atlas 中打开 ↗
pref-stats-view-flora = 查看 FLoRA 数据库 →
pref-stats-library = 文献库：
pref-stats-no-doi-note =
    { $count ->
        [one] 1 个已标记的条目没有可用的 DOI——它未计入上方统计，也不会发送到 Atlas
       *[other] { $count } 个已标记的条目没有可用的 DOI——它们未计入上方统计，也不会发送到 Atlas
    }
pref-stats-atlas-clipboard =
    { $count ->
        [one] 已复制 1 个 DOI——请将其粘贴到 Atlas 的 DOI 搜索框中
       *[other] 已复制 { $count } 个 DOI——请将它们粘贴到 Atlas 的 DOI 搜索框中
    }

pref-blacklist-title = 已屏蔽的重复研究
pref-blacklist-description = 管理您已屏蔽、不会再出现在文献库中的重复研究
pref-blacklist-col-replication = 重复研究
pref-blacklist-col-original = 原始文献
pref-blacklist-col-type = 类型
pref-blacklist-col-banned = 屏蔽日期
pref-blacklist-empty = 没有已屏蔽的重复研究
pref-blacklist-remove = 取消屏蔽所选项
pref-blacklist-clear = 清空屏蔽列表
pref-blacklist-hint = 已屏蔽的重复研究不会在以后的检查中重新添加。您可以通过右键菜单屏蔽重复研究。
