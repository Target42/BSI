# Idee und Vorteile

Dieses Dokument erklärt, wozu das Projekt da ist und welchen Vorteil es bringt.  Einrichtung, Betrieb und Programmierung stehen in der [README](README.md).

## Worum es geht

Organisationen, die ihre Informationssicherheit systematisch aufbauen, orientieren sich in Deutschland häufig am IT-Grundschutz des Bundesamts für Sicherheit in der Informationstechnik (BSI). Die Methode ist konkret. Man beschreibt, was geschützt werden soll, wählt passende Bausteine aus dem offiziellen Kompendium, prüft die zugehörigen Anforderungen und plant Maßnahmen, wo etwas fehlt. Am Ende soll sichtbar sein, wo die Organisation steht und was noch offen ist.

In der Praxis liegt diese Arbeit oft in Tabellen, in einem Programm auf einem einzelnen Rechner und in Dateien, die per E-Mail weitergereicht werden. Dann ist unklar, welche Fassung gilt, wer einen offenen Punkt verantwortet und welche Frist schon verstrichen ist. Leitung und Prüfung sehen den Stand erst, wenn jemand einen Bericht zusammenträgt.

## Die Idee

Ein gemeinsamer Arbeitsplatz für genau diese Aufgabe. Ein Projekt bündelt den Sicherheitsverbund einer Organisation oder eines Bereichs. Mehrere Personen arbeiten gleichzeitig daran, im Browser. Die Daten liegen auf einem Server, den die Organisation selbst betreibt. Wer lieber mit einem Schreibtischprogramm arbeitet, nutzt eines für Windows oder Linux. Für die tägliche Sachbearbeitung reicht der Browser.

## Einblick

Die folgenden Aufnahmen stammen aus einem Demo-Projekt. Sie zeigen den Weg von der Übersicht bis zur einzelnen Anforderung.

![Projektübersicht](doc/screenshots/web-projekt.png)

*Übersicht eines Projekts: Fortschritt, offene Punkte, überfällige Fristen und Maßnahmen.*

![Arbeitsplatz](doc/screenshots/web-arbeitsplatz.png)

*Arbeitsplatz im Browser: Bausteine, Laufzettel und Stand der Anforderungen.*

![Bewertung](doc/screenshots/web-bewertung.png)

*Eine Anforderung bewerten und die fehlende Maßnahme festhalten.*

![Cockpit](doc/screenshots/web-cockpit.png)

*Maßnahmen im Blick: Status, Zuständigkeit und Frist.*

![Bericht](doc/screenshots/web-bericht.png)

*Soll-Ist-Stand für Leitung und Prüfung.*

![Qt-Client](doc/screenshots/qt-arbeitsplatz.png)

*Derselbe Stand im Qt-Client.*

![Delphi-Client](doc/screenshots/delphi-arbeitsplatz.png)

*Derselbe Stand im Delphi-Client.*

## So läuft die Arbeit

Ein Projekt beginnt mit dem, was geschützt werden soll: Geschäftsprozesse, Anwendungen, IT-Systeme, Netze, Räume und andere Infrastruktur. Diese Bereiche hängen in einer Struktur, vom gesamten Verbund bis zum einzelnen System. Für jeden Bereich wird festgehalten, wie schwer es wäre, wenn Informationen an Unbefugte gelangen, verändert werden oder ausfallen. Daraus ergibt sich, wie tief die Prüfung gehen muss.

Der offizielle IT-Grundschutz-Katalog liegt im System. Zu jedem Bereich werden die passenden Bausteine ausgewählt, etwa zu Personal, zu einem Server oder zu einem Rechenzentrum. Das Programm schlägt vor, welche Bausteine zu einer Art von Bereich üblicherweise gehören. Was in einem übergeordneten Bereich schon entschieden ist, gilt für die Bereiche darunter mit, soweit das fachlich passt. Dieselbe Anforderung wird dadurch an vielen Stellen nur einmal bewertet.

Jede relevante Anforderung bekommt einen Stand: offen, teilweise erfüllt, erfüllt oder entfällt. Dazu gehören eine Notiz, eine zuständige Person und auf Wunsch ein Termin. Wo eine Lücke bleibt, entsteht eine Maßnahme mit dem, was zu tun ist, wer es übernimmt und bis wann.

Ist der Aufbau eines Bereichs stabil, kann die verantwortliche Person ihn festziehen. Bewertungen und Maßnahmen laufen weiter. Struktur und Bausteinauswahl ändert danach nur noch die Person, der das Projekt gehört.

Auf Wunsch gibt es einen Prüfschritt. Die bearbeitende Person gibt einen Baustein zur Prüfung ab. Eine prüfende Person nimmt ihn an oder gibt ihn mit einem Hinweis zurück. Die Beteiligten sehen das in ihrer Aufgabenliste und können dazu benachrichtigt werden.

## Die Vorteile

**Ein gemeinsamer, aktueller Stand.** Alle Beteiligten sehen dieselben Projekte, Bewertungen und Maßnahmen. Arbeiten zwei Personen gleichzeitig an demselben Eintrag, bleibt die Fassung auf dem Server maßgeblich. Die zweite Person sieht den Konflikt und arbeitet mit dem aktuellen Stand weiter.

**Klare Zuständigkeit.** Bereiche, Anforderungen und Maßnahmen lassen sich Personen zuordnen. Jede angemeldete Person sieht ihre offenen Aufgaben über alle Projekte, einschließlich überfälliger Termine.

**Überblick für Leitung und Prüfung.** Zu jedem Projekt ist der Fortschritt sichtbar: wie viel erledigt ist, was offen oder erfüllt ist, wie viele Maßnahmen laufen und was überfällig ist. Denselben Blick gibt es für jeden einzelnen Bereich. Ein Soll-Ist-Vergleich lässt sich drucken und als Tabelle ausgeben, für einen Bericht an die Leitung oder ein Gespräch mit der Prüfung.

**Abgestufte Rollen.** Lesende Personen sehen den Stand. Bearbeitende Personen bewerten und planen Maßnahmen. Prüfende Personen nehmen Ergebnisse ab. Die besitzende Person steuert, wer dabei ist, ob das Projekt öffentlich lesbar ist, und ob der Aufbau festgezogen bleibt.

**Weniger Doppelarbeit.** Vorschläge für passende Bausteine und die Übernahme schon getroffener Entscheidungen aus übergeordneten Bereichen verkürzen die Modellierung. Der Katalog stammt aus dem IT-Grundschutz-Kompendium. Die Arbeit folgt der Methode, die das BSI veröffentlicht.

**Mitarbeit ohne Installation.** Lesen, Bewerten, Maßnahmen und Berichte laufen im Browser. Neue Personen registrieren sich oder werden eingeladen und können sofort mitarbeiten. Öffentliche Projekte sind ohne Konto lesbar. Ändern dürfen nur Mitglieder. Private Projekte sehen nur die Mitglieder.

**Die Daten bleiben in der Organisation.** Den Server betreibt die Organisation selbst. Bewertungen, erkannte Lücken und geplante Maßnahmen liegen dort, wo die Organisation den Zugriff bestimmt.

## Für wen das gedacht ist

Informationssicherheitsbeauftragte, die ein Team am IT-Grundschutz arbeiten lassen. Fachbereiche, die ihre eigenen Systeme bewerten und Maßnahmen abarbeiten. Leitungen, die Fortschritt und überfällige Punkte sehen wollen, ohne die Modellierung selbst zu bedienen. Prüfungen und weitere Lesende, denen ein nachvollziehbarer Soll-Ist-Stand genügt.

## Was das Projekt leistet

Es deckt den praktischen Kern eines Managementsystems für Informationssicherheit nach IT-Grundschutz ab: den Verbund modellieren, Bausteine zuordnen, Anforderungen bewerten, Maßnahmen steuern und den Stand berichten. Die Arbeit im Browser trägt die Sachbearbeitung. Ergänzend gibt es Programme für Windows und Linux, die denselben Server nutzen.

Technische Einrichtung und Updates beschreibt die [README](README.md).
