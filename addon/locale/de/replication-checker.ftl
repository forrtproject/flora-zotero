# Zotero Replication Checker Locale File - German
# Modern Fluent format (.ftl)

## Menu Items
replication-checker-tools-menu = Aktuelle Bibliothek auf Replikationen prüfen
replication-checker-context-menu = Auf Replikationen prüfen
replication-checker-context-menu-ban = Replikation sperren
replication-checker-context-menu-add-original = Original hinzufügen
replication-checker-context-menu-add-originals = Originale hinzufügen

## Progress Messages
replication-checker-progress-checking-library = Prüfung auf Replikationen läuft
replication-checker-progress-checking-collection = Sammlung wird auf Replikationen geprüft
replication-checker-progress-scanning-library = Bibliothek wird durchsucht...
replication-checker-progress-scanning-collection = Sammlung wird durchsucht...
replication-checker-progress-found-dois = { $itemCount } Einträge mit DOIs gefunden ({ $uniqueCount } verschiedene DOIs)
replication-checker-progress-checking-database = Abgleich mit der Replikationsdatenbank...
replication-checker-progress-no-dois = Keine Einträge mit DOIs in der Sammlung gefunden
replication-checker-progress-complete = Prüfung abgeschlossen
replication-checker-progress-failed = Prüfung fehlgeschlagen
replication-checker-progress-match-count =
    { $count ->
        [one] 1 Eintrag mit Replikationen gefunden
       *[other] { $count } Einträge mit Replikationen gefunden
    }
replication-checker-progress-copying-readonly = Einträge werden aus der schreibgeschützten Bibliothek in Ihre persönliche Bibliothek kopiert...

## Alerts
replication-checker-alert-title = Zotero Replication Checker
replication-checker-alert-no-dois-selected = Keine DOIs in den ausgewählten Einträgen gefunden.
replication-checker-alert-no-collection = Bitte wählen Sie eine Sammlung aus, bevor Sie diese Prüfung ausführen.
replication-checker-alert-no-originals-available = Keine Originalstudien für diese Replikation verfügbar.
replication-checker-alert-no-doi = Der ausgewählte Eintrag hat keine DOI.
replication-checker-add-original-success = „{ $title }“ wurde zu „{ $folderName }“ hinzugefügt.
replication-checker-add-original-exists = „{ $title }“ ist bereits in Ihrer Bibliothek – Tags, Notizen und Verknüpfungen in „{ $folderName }“ wurden aktualisiert.
replication-checker-add-original-add-all-btn = Alle Originale hinzufügen
replication-checker-add-original-confirm =
    { $count ->
        [one] 1 Originalartikel zu dieser Replikation gefunden. Bitte wählen Sie aus, welche Originale Sie zu Ihrer Bibliothek hinzufügen möchten.
       *[other] { $count } Originalartikel zu dieser Replikation gefunden. Bitte wählen Sie aus, welche Originale Sie zu Ihrer Bibliothek hinzufügen möchten.
    }
replication-checker-add-original-select-btn = Originale auswählen
replication-checker-add-original-batch-success =
    { $newCount ->
        [one] In „{ $folderName }“: 1 neuer Originalartikel hinzugefügt, { $existingCount } vorhandene aktualisiert.
       *[other] In „{ $folderName }“: { $newCount } neue Originalartikel hinzugefügt, { $existingCount } vorhandene aktualisiert.
    }
replication-checker-add-original-batch-new-only =
    { $count ->
        [one] 1 Originalartikel zu „{ $folderName }“ hinzugefügt.
       *[other] { $count } Originalartikel zu „{ $folderName }“ hinzugefügt.
    }
replication-checker-add-original-batch-exists-only =
    { $count ->
        [one] 1 Originalartikel ist bereits in Ihrer Bibliothek – Tags, Notizen und Verknüpfungen in „{ $folderName }“ wurden aktualisiert.
       *[other] { $count } Originalartikel sind bereits in Ihrer Bibliothek – Tags, Notizen und Verknüpfungen in „{ $folderName }“ wurden aktualisiert.
    }
replication-checker-error-title = Replication Checker – Fehler
replication-checker-error-api = Die Daten konnten nicht von der API abgerufen werden. Bitte prüfen Sie Ihre Internetverbindung oder versuchen Sie es später erneut.
replication-checker-error-body =
    Fehler beim Prüfen { $target } auf Replikationen:

    { $details }

    Die Daten konnten nicht von der API abgerufen werden. Bitte prüfen Sie Ihre Internetverbindung oder versuchen Sie es später erneut.
replication-checker-target-library = der aktuellen Bibliothek
replication-checker-target-selected = der ausgewählten Einträge
replication-checker-target-collection = der ausgewählten Sammlung

## Ban Feature
replication-checker-ban-title = Replikationen sperren
replication-checker-ban-confirm =
    { $count ->
        [one] Möchten Sie 1 Replikation wirklich sperren?
       *[other] Möchten Sie { $count } Replikationen wirklich sperren?
    }

    Diese Einträge werden in den Papierkorb verschoben und bei künftigen Prüfungen nicht erneut hinzugefügt.
replication-checker-ban-success =
    { $count ->
        [one] 1 Replikation gesperrt.
       *[other] { $count } Replikationen gesperrt.
    }
replication-checker-alert-no-replications-selected = Keine Replikationseinträge ausgewählt.

## Dialog
replication-checker-dialog-title = Replikationsstudien gefunden
replication-checker-dialog-intro =
    Replikationsstudien gefunden für:
    „{ $title }“
replication-checker-dialog-count =
    { $count ->
        [one] 1 Replikation gefunden:
       *[other] { $count } Replikationen gefunden:
    }
replication-checker-dialog-item =
    { $index }. { $title }
    ({ $year })
       Ergebnis: { $outcome }
replication-checker-dialog-more =
    { $count ->
        [one] ...und 1 weitere Replikation
       *[other] ...und { $count } weitere Replikationen
    }
replication-checker-dialog-question = Möchten Sie diese Replikationen hinzufügen?
replication-checker-dialog-progress-title = Replikationen hinzugefügt
replication-checker-dialog-progress-line = Replikationen zu „{ $title }“ hinzugefügt
replication-checker-notif-replication-new =
    { $count ->
        [one] 1 neue Replikation zu „{ $folderName }“ hinzugefügt.
       *[other] { $count } neue Replikationen zu „{ $folderName }“ hinzugefügt.
    }
replication-checker-notif-replication-exists =
    { $count ->
        [one] 1 Replikation ist bereits in Ihrer Bibliothek – Tags, Notizen und Verknüpfungen in „{ $folderName }“ wurden aktualisiert.
       *[other] { $count } Replikationen sind bereits in Ihrer Bibliothek – Tags, Notizen und Verknüpfungen in „{ $folderName }“ wurden aktualisiert.
    }
replication-checker-notif-replication-mixed =
    { $newCount ->
        [one] In „{ $folderName }“: 1 neue Replikation hinzugefügt, { $existingCount } vorhandene aktualisiert.
       *[other] In „{ $folderName }“: { $newCount } neue Replikationen hinzugefügt, { $existingCount } vorhandene aktualisiert.
    }
replication-checker-dialog-is-replication-title = Originalstudie gefunden
replication-checker-dialog-is-replication-message =
    { $count ->
        [one] Keine Replikationen gefunden, aber dieser Eintrag ist offenbar selbst eine Replikationsstudie. 1 Originalartikel gefunden. Möchten Sie ihn zu Ihrer Bibliothek hinzufügen?
       *[other] Keine Replikationen gefunden, aber dieser Eintrag ist offenbar selbst eine Replikationsstudie. { $count } Originalartikel gefunden. Bitte wählen Sie aus, welche Originale Sie zu Ihrer Bibliothek hinzufügen möchten.
    }

## Read-Only Library Handling
replication-checker-readonly-dialog-title = Schreibgeschützte Bibliothek erkannt
replication-checker-readonly-dialog-message =
    { $replicationCount ->
        [one] Diese Bibliothek ist schreibgeschützt. Wir haben { $itemCount } Eintrag/Einträge mit 1 Replikation gefunden.
       *[other] Diese Bibliothek ist schreibgeschützt. Wir haben { $itemCount } Eintrag/Einträge mit { $replicationCount } Replikationen gefunden.
    }

    Möchten Sie die Originalartikel und ihre Replikationen in die Replikationssammlung Ihrer persönlichen Bibliothek kopieren?

## Shared Group Library Handling
replication-checker-group-dialog-title = Zur geteilten Gruppen-Bibliothek hinzufügen?
replication-checker-group-dialog-message =
    FLoRA hat Replikationen oder Reproduktionen für { $itemCount } Eintrag/Einträge in der Gruppen-Bibliothek „{ $libraryName }“ gefunden.

    Beim Hinzufügen entstehen Einträge, Notizen und Tags, die alle Mitglieder dieser Gruppe sehen. Sie können die Originalartikel mit ihren Replikationen und Reproduktionen stattdessen in Ihre persönliche Bibliothek kopieren.
replication-checker-group-dialog-add-btn = Zur Gruppen-Bibliothek hinzufügen
replication-checker-group-dialog-copy-btn = In meine Bibliothek kopieren

## Results Messages
replication-checker-results-title-library = Prüfung der Bibliothek abgeschlossen
replication-checker-results-title-selected = Prüfung der ausgewählten Einträge abgeschlossen
replication-checker-results-title-collection = Prüfung der Sammlung abgeschlossen
replication-checker-results-total = Geprüfte Einträge insgesamt: { $count }
replication-checker-results-dois = Einträge mit DOIs: { $count }
replication-checker-results-found =
    { $count ->
        [one] 1 Eintrag hat Replikationen (abgelegt in „{ $folderName }“).
       *[other] { $count } Einträge haben Replikationen (abgelegt in „{ $folderName }“).
    }
replication-checker-results-none = Keine Replikationen gefunden.
replication-checker-results-reproductions-found =
    { $count ->
        [one] 1 Eintrag hat Reproduktionen (abgelegt in „{ $folderName }“).
       *[other] { $count } Einträge haben Reproduktionen (abgelegt in „{ $folderName }“).
    }
replication-checker-results-reproductions-none = Keine Reproduktionen gefunden.
replication-checker-results-footer = Details finden Sie in den Notizen. Um Einträge erneut zu prüfen, wählen Sie sie aus.

## Tags
replication-checker-tag = Wurde repliziert
replication-checker-tag-is-replication = Ist Replikation
replication-checker-tag-added-by-checker = Hinzugefügt von Replication Checker
replication-checker-tag-success = Replikation: Erfolgreich
replication-checker-tag-failure = Replikation: Fehlgeschlagen
replication-checker-tag-mixed = Replikation: Gemischt
replication-checker-tag-multiple-originals = Replikation: Mehrere Originale
replication-checker-tag-readonly-origin = Original in schreibgeschützter Bibliothek vorhanden
replication-checker-tag-has-been-replicated = Wurde repliziert
replication-checker-tag-has-been-reproduced = Wurde reproduziert
replication-checker-tag-in-flora = In FLoRA

## Note Template
replication-checker-note-title = Replikationen gefunden
replication-checker-note-warning = Diese Notiz wird automatisch erstellt. Wenn Sie sie bearbeiten, wird bei der nächsten Prüfung eine neue Notiz angelegt, und diese Version bleibt unverändert erhalten.
replication-checker-note-intro = Diese Studie wurde repliziert:
replication-checker-note-feedback = War dieses Ergebnis hilfreich? Geben Sie uns <a href="{ $url }" target="_blank">hier</a> Feedback.
replication-checker-note-data-issues = Fehler in den Daten entdeckt? Bitte melden Sie sie <a href="{ $url }" target="_blank">hier</a>.
replication-checker-note-footer = Erstellt mit dem Zotero Replication Checker auf Grundlage von FLoRA, der FORRT Library of Reproduction and Replication Attempts

## Replication Item Details
replication-checker-li-no-title = Kein Titel angegeben
replication-checker-li-no-authors = Keine Autoren angegeben
replication-checker-li-no-journal = Keine Zeitschrift angegeben
replication-checker-li-na = k. A.
replication-checker-li-doi-label = DOI:
replication-checker-li-outcome = Ergebnis laut den Autoren:
replication-checker-li-link = Bericht zu dieser Studie:

## First Run Prompt
replication-checker-prompt-title = Willkommen beim Zotero Replication Checker!
replication-checker-prompt-first-run =
    Danke, dass Sie den Zotero Replication Checker installiert haben!

    Dieses Plugin hilft Ihnen, Replikationsstudien für Ihre Forschung zu finden, indem es Ihre Bibliothekseinträge mit FLoRA, der FORRT Library of Reproduction and Replication Attempts, abgleicht.

    Möchten Sie Ihre Bibliothek jetzt auf Replikationen prüfen?

    • Klicken Sie auf „OK“, um die Prüfung zu starten (das kann einige Minuten dauern).
    • Klicken Sie auf „Abbrechen“, um diesen Schritt zu überspringen – Sie können jederzeit später über das Menü „Werkzeuge“ prüfen.

reproduction-checker-readonly-dialog-title = Schreibgeschützte Bibliothek erkannt
reproduction-checker-readonly-dialog-message =
    Diese Bibliothek ist schreibgeschützt. Wir haben { $itemCount } Eintrag/Einträge mit { $reproductionCount } Reproduktion(en) gefunden.

    Möchten Sie die Originalartikel und ihre Reproduktionen in die Reproduktionssammlung Ihrer persönlichen Bibliothek kopieren?

## Onboarding
onboarding-check-library-title = Bibliothek, Sammlung oder Einträge
onboarding-check-library-body = Eine ganze Bibliothek über das Menü „Werkzeuge“, Sammlungen und ausgewählte Einträge per Rechtsklick.
onboarding-check-auto-title = Automatische Prüfungen
onboarding-check-auto-body = Neue Einträge werden beim Hinzufügen geprüft, Ihre persönliche Bibliothek nach Zeitplan.
onboarding-check-original-title = Original hinzufügen
onboarding-check-original-body = Replikation ohne Original gespeichert? Fügen Sie die Originalstudie per Rechtsklick hinzu.
onboarding-check-ban-title = Replikation sperren
onboarding-check-ban-body = Sperren Sie unerwünschte Replikationen oder Reproduktionen per Rechtsklick, damit sie nicht erneut hinzugefügt werden.
onboarding-results-lead = Alles, was das Plugin anlegt, landet in einer FLoRA-Sammlung, und bei jeder Arbeit steht, warum sie dort ist.
onboarding-results-collection-title = Eine FLoRA-Sammlung
onboarding-results-collection-body = Replikationen, Reproduktionen und verknüpfte Originale haben jeweils eine eigene Untersammlung.
onboarding-results-notes-title = Notizen
onboarding-results-notes-body = Die Notizen „Replikationen gefunden“ und „Reproduktionen gefunden“ führen jede Studie mit Ergebnis und Links auf.
onboarding-results-tags-title = Tags
onboarding-results-tags-body = Filtern Sie danach, was eine Arbeit ist und wie ihre Replikationen oder Reproduktionen ausgegangen sind.
onboarding-results-links-title = In beide Richtungen verknüpft
onboarding-results-links-body = Originale und ihre Replikationen oder Reproduktionen erscheinen gegenseitig als zugehörige Einträge.
onboarding-features-title = Für die Arbeitsweise von Forschenden gemacht
onboarding-features-lead = Noch ein paar Dinge, die Sie vor dem Start wissen sollten.
onboarding-features-privacy-title = Datenschutz von Anfang an
onboarding-features-privacy-body = Ihre DOIs werden nicht übertragen. Nur die ersten 3 Zeichen eines unkenntlich gemachten Codes verlassen Ihren Computer, der Abgleich erfolgt lokal.
onboarding-features-groups-title = Geteilte Gruppen-Bibliotheken
onboarding-features-new = Neu
onboarding-features-groups-body = Sie entscheiden in den Einstellungen: zuerst fragen, immer hinzufügen oder nur Tags und Notizen.
onboarding-features-autocheck-title = Geplante Prüfungen
onboarding-features-autocheck-body = Täglich, wöchentlich oder monatlich, für Ihre persönliche Bibliothek, Gruppen-Bibliotheken oder beide.
onboarding-features-readonly-title = Schreibgeschützte Bibliotheken
onboarding-features-readonly-body = Das Plugin fragt nach und kopiert dann Originale und Studien in Ihre persönliche Bibliothek.
onboarding-features-banned-title = Sperrliste
onboarding-features-banned-body = In den Einstellungen sehen Sie alles, was Sie gesperrt haben, und können es jederzeit wiederherstellen.
onboarding-features-verdict-title = Berichte lesen
onboarding-features-verdict-body = Tags zeigen, zu welchem Schluss die Autoren der Replikation kamen. Eine Replikation kann durch Zufall, geringe Teststärke oder eigene Mängel scheitern oder weil sich die Bedingungen geändert haben. Lesen Sie daher den Bericht, bevor Sie das Original beurteilen.
onboarding-features-languages-title = { $languageCount } Sprachen
onboarding-features-languages-body = Richtet sich nach der Spracheinstellung von Zotero.
onboarding-welcome-title = Wurde etwas aus Ihrer Bibliothek repliziert?
onboarding-welcome-lead = Replication Checker gleicht Ihre Bibliothek mit FLoRA, der FORRT Library of Reproduction and Replication Attempts, ab und zeigt, welche Arbeiten repliziert oder reproduziert wurden.
onboarding-welcome-tags-title = Tags
onboarding-welcome-tags-body = Sehen Sie, welche Arbeiten Replikationen haben und wie diese ausgegangen sind.
onboarding-welcome-notes-title = Notizen
onboarding-welcome-notes-body = Jede gefundene Arbeit erhält eine Notiz mit Studien, Ergebnissen und DOI-Links.
onboarding-welcome-studies-title = Studien
onboarding-welcome-studies-body = Replikationen und Reproduktionen landen in einer gemeinsamen FLoRA-Sammlung.
onboarding-check-title = Prüfen Sie so viel oder so wenig, wie Sie möchten
onboarding-check-lead = Starten Sie eine Prüfung für eine ganze Bibliothek, eine Sammlung oder einzelne Einträge.
onboarding-results-title = Alles an einem Ort
onboarding-atlas-title = Das große Ganze sehen
onboarding-atlas-lead = Unter Bearbeiten → Einstellungen → Replication Checker sehen Sie aktuelle FLoRA-Zahlen für jede Ihrer Bibliotheken.
onboarding-atlas-stats-title = Jede DOI zählt einmal
onboarding-atlas-stats-body = Eine doppelt gespeicherte Arbeit zählt nur einmal. Einträge ohne verwendbare DOI werden nicht mitgezählt.
onboarding-atlas-open-title = Im FLoRA Atlas öffnen
onboarding-atlas-open-body = Erkunden Sie Ihre erfassten Arbeiten im Atlas. Die Liste ist verschlüsselt, und der Link läuft nach 30 Tagen ab.
onboarding-scan-title = Bereit, Ihre Bibliothek zu prüfen?
onboarding-scan-lead = Die erste Prüfung kann je nach Größe Ihrer Bibliothek einige Minuten dauern.
onboarding-scan-note = Sie können auch später über das Menü „Werkzeuge“ prüfen und diese Einführung über das Menü „Hilfe“ erneut öffnen.
onboarding-btn-next = Weiter
onboarding-btn-back = Zurück
onboarding-btn-skip = Tour überspringen
onboarding-btn-done = Loslegen
onboarding-btn-scan = Bibliothek prüfen
onboarding-btn-later = Nicht jetzt
onboarding-btn-close = Schließen
onboarding-step = Schritt { $current } von { $total }

## Reproduction Feature - Menu Items
reproduction-checker-context-menu-ban = Reproduktion sperren

## Reproduction Feature - Tags
reproduction-checker-tag = Wurde reproduziert
reproduction-checker-tag-is-reproduction = Ist Reproduktion
reproduction-checker-tag-added-by-checker = Hinzugefügt von Replication Checker
reproduction-checker-tag-readonly-origin = Original in schreibgeschützter Bibliothek vorhanden

## Reproduction Feature - Outcome Tags
reproduction-checker-tag-outcome-cs-robust = Reproduktion: Rechnerisch erfolgreich, Robust
reproduction-checker-tag-outcome-cs-challenges = Reproduktion: Rechnerisch erfolgreich, Robustheitsprobleme
reproduction-checker-tag-outcome-cs-not-checked = Reproduktion: Rechnerisch erfolgreich, Robustheit nicht geprüft
reproduction-checker-tag-outcome-ci-robust = Reproduktion: Rechnerische Probleme, Robust
reproduction-checker-tag-outcome-ci-challenges = Reproduktion: Rechnerische Probleme, Robustheitsprobleme
reproduction-checker-tag-outcome-ci-not-checked = Reproduktion: Rechnerische Probleme, Robustheit nicht geprüft
reproduction-checker-tag-multiple-originals = Reproduktion: Mehrere Originale

## Reproduction Feature - Note Template
reproduction-checker-note-title = Reproduktionen gefunden
reproduction-checker-note-warning = Diese Notiz wird automatisch erstellt. Wenn Sie sie bearbeiten, wird bei der nächsten Prüfung eine neue Notiz angelegt, und diese Version bleibt unverändert erhalten.
reproduction-checker-note-intro = Diese Studie wurde reproduziert:
reproduction-checker-note-feedback = War dieses Ergebnis hilfreich? Geben Sie uns <a href="{ $url }" target="_blank">hier</a> Feedback.
reproduction-checker-note-data-issues = Fehler in den Daten entdeckt? Bitte melden Sie sie <a href="{ $url }" target="_blank">hier</a>.
reproduction-checker-note-footer = Erstellt mit dem Zotero Replication Checker auf Grundlage von FLoRA, der FORRT Library of Reproduction and Replication Attempts

## Reproduction Feature - Item Details
reproduction-checker-li-no-title = Kein Titel angegeben
reproduction-checker-li-no-authors = Keine Autoren angegeben
reproduction-checker-li-no-journal = Keine Zeitschrift angegeben
reproduction-checker-li-na = k. A.
reproduction-checker-li-doi-label = DOI:
reproduction-checker-li-outcome = Reproduktionsergebnis:
reproduction-checker-li-link = Bericht zu dieser Studie:

## Reproduction Feature - Alerts
reproduction-checker-alert-no-reproductions-selected = Keine Reproduktionseinträge ausgewählt.
reproduction-checker-ban-title = Reproduktionen sperren
reproduction-checker-ban-confirm =
    { $count ->
        [one] Möchten Sie 1 Reproduktion wirklich sperren?
       *[other] Möchten Sie { $count } Reproduktionen wirklich sperren?
    }

    Diese Einträge werden in den Papierkorb verschoben und bei künftigen Prüfungen nicht erneut hinzugefügt.
reproduction-checker-ban-success =
    { $count ->
        [one] 1 Reproduktion gesperrt.
       *[other] { $count } Reproduktionen gesperrt.
    }

## Reproduction Feature - Dialog
replication-checker-dialog-title-studies = Zugehörige Studien gefunden
replication-checker-dialog-intro-studies =
    Studien gefunden für:
    „{ $title }“
replication-checker-dialog-question-studies = Möchten Sie diese Informationen zu Ihrer Bibliothek hinzufügen?
reproduction-checker-dialog-title = Reproduktionsstudien gefunden
reproduction-checker-dialog-intro =
    Reproduktionsstudien gefunden für:
    „{ $title }“
reproduction-checker-dialog-count =
    { $count ->
        [one] 1 Reproduktion gefunden:
       *[other] { $count } Reproduktionen gefunden:
    }
reproduction-checker-dialog-item =
    { $index }. { $title }
    ({ $year })
       Ergebnis: { $outcome }
reproduction-checker-dialog-more =
    { $count ->
        [one] ...und 1 weitere Reproduktion
       *[other] ...und { $count } weitere Reproduktionen
    }
reproduction-checker-dialog-question = Möchten Sie diese Reproduktionen hinzufügen?
reproduction-checker-dialog-progress-title = Reproduktionen hinzugefügt
reproduction-checker-dialog-progress-line = Reproduktionen zu „{ $title }“ hinzugefügt

## Reproduction Feature - Progress
reproduction-checker-progress-reproductions-found =
    { $count ->
        [one] 1 Eintrag mit Reproduktionen gefunden
       *[other] { $count } Einträge mit Reproduktionen gefunden
    }

## Preference Pane
pref-autocheck-title = Bibliothek automatisch auf Replikationen prüfen
pref-autocheck-description = Ihre Bibliothek wird in regelmäßigen Abständen automatisch auf Replikationsstudien geprüft
pref-autocheck-disabled = Deaktiviert (nur manuelle Prüfung)
pref-autocheck-daily = Täglich (alle 24 Stunden)
pref-autocheck-weekly = Wöchentlich (alle 7 Tage)
pref-autocheck-monthly = Monatlich (alle 30 Tage)
pref-autocheck-new-items = Neu hinzugefügte Bibliothekseinträge automatisch prüfen (empfohlen)
pref-autocheck-new-items-hint = Deaktivieren Sie diese Option, wenn Sie alle Replikationsprüfungen manuell durchführen möchten.
pref-autocheck-note = Die automatische Prüfung läuft im Hintergrund, solange Zotero geöffnet ist. Sie können weiterhin jederzeit manuell über das Menü „Werkzeuge“ prüfen.
pref-folder-title = Sammlung für Replikationen
pref-repro-folder-title = Sammlung für Reproduktionen
pref-originals-replication-folder-title = Originale zu Replikationen
pref-originals-reproduction-folder-title = Originale zu Reproduktionen

## Collection Names
pref-root-folder-title = FLoRA-Hauptsammlung
pref-collections-title = Namen der FLoRA-Sammlungen
pref-collections-description = Klicken Sie auf den Stift, um eine Sammlung umzubenennen, und auf das Häkchen, um zu speichern. Sammlungen werden sofort umbenannt, alle Einträge bleiben, wo sie sind.
pref-collections-edit = Umbenennen
pref-collections-save = Speichern
pref-collections-cancel = Abbrechen
pref-collections-error-empty = Bitte geben Sie einen Namen ein.
pref-collections-error-duplicate = Eine andere FLoRA-Sammlung verwendet diesen Namen bereits.
pref-collections-error-save = Die Sammlung konnte nicht umbenannt werden. Bitte versuchen Sie es erneut.
pref-autocheck-libraries-title = Bibliotheken für geplante Prüfungen
pref-autocheck-libraries-personal = Nur persönliche Bibliothek (empfohlen)
pref-autocheck-libraries-groups = Nur Gruppen-Bibliotheken
pref-autocheck-libraries-all = Alle Bibliotheken
pref-autocheck-libraries-hint = Gruppen-Bibliotheken, die Sie nur lesen können, werden übersprungen, da dort nichts hinzugefügt werden kann.
pref-group-add-title = Einträge zu Gruppen-Bibliotheken hinzufügen
pref-group-add-ask = Jedes Mal fragen (empfohlen)
pref-group-add-always = Einträge immer hinzufügen
pref-group-add-tags = Nur Tags und Notizen hinzufügen, keine neuen Einträge
pref-group-add-hint = Gilt für Gruppen-Bibliotheken, die Sie bearbeiten können. Bei schreibgeschützten Bibliotheken fragt das Plugin immer, bevor es in Ihre persönliche Bibliothek kopiert.

## Stats Pane
pref-stats-title = Ihre FLoRA-Statistiken
pref-stats-description = Statistiken auf Grundlage Ihrer aktuellen Zotero-Bibliothek
pref-stats-has-replication = Artikel mit Replikationen
pref-stats-has-reproduction = Artikel mit Reproduktionen
pref-stats-is-replication = Als Replikation erkannte Artikel
pref-stats-originals = Erfasste Originalartikel
pref-stats-refresh = Statistiken aktualisieren
pref-stats-no-originals = In Ihrer Bibliothek wurden noch keine Originalartikel erfasst. Führen Sie zuerst eine Replikationsprüfung durch.
pref-stats-open-atlas = Im FLoRA Atlas öffnen ↗
pref-stats-view-flora = FLoRA-Datenbank anzeigen →
pref-stats-library = Bibliothek:
pref-stats-no-doi-note =
    { $count ->
        [one] 1 erfasster Eintrag hat keine verwendbare DOI – er wird oben nicht mitgezählt und nicht an den Atlas gesendet
       *[other] { $count } erfasste Einträge haben keine verwendbare DOI – sie werden oben nicht mitgezählt und nicht an den Atlas gesendet
    }
pref-stats-atlas-clipboard =
    { $count ->
        [one] 1 DOI kopiert – fügen Sie sie in das DOI-Suchfeld des Atlas ein
       *[other] { $count } DOIs kopiert – fügen Sie sie in das DOI-Suchfeld des Atlas ein
    }

pref-blacklist-title = Gesperrte Replikationen
pref-blacklist-description = Verwalten Sie Replikationen, die Sie aus Ihrer Bibliothek ausgeschlossen haben.
pref-blacklist-col-replication = Replikationsartikel
pref-blacklist-col-original = Originalartikel
pref-blacklist-col-type = Typ
pref-blacklist-col-banned = Gesperrt am
pref-blacklist-empty = Keine gesperrten Replikationen
pref-blacklist-remove = Ausgewählte entfernen
pref-blacklist-clear = Sperrliste leeren
pref-blacklist-hint = Gesperrte Replikationen werden bei künftigen Prüfungen nicht erneut hinzugefügt. Sie können Replikationen über das Kontextmenü sperren.
