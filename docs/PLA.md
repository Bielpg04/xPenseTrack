# Pla d'aprenentatge — xPenseTrack

App iOS de despeses personals multimoneda, feta en SwiftUI, pensada per **aprendre Swift** i alhora tenir un projecte de portfolio per a Revolut.

## Com treballarem

Cada lliçó segueix el mateix cicle:

1. **Concepte**: t'explico què aprendrem i per què (curt, amb exemples petits).
2. **Tasca**: et dic què has de construir. Tu escrius el codi.
3. **Revisió**: quan em diguis "fet", miro el codi, et comento què millorar i per què.
4. **Commit**: fem un commit amb un missatge clar i ho pugem a GitHub.

Regles:
- No et donaré el codi complet de cop. Primer intenta-ho; si t'encalles, et dono pistes graduals (pista → esquelet → solució).
- Cada lliçó acaba amb l'app compilant i funcionant (encara que sigui petita).
- L'app és multilingüe des del principi: cap text visible escrit "a mà" sense traducció, i imports i dates sempre formatats amb la configuració regional de l'usuari.
- Marca les caselles d'aquest fitxer a mesura que avancem.

---

## Setmana 1 — Versió mínima

### Lliçó 0 · Preparar l'entorn
**Aprendràs:** Xcode, simuladors, git bàsic.
- [ ] Instal·lar Xcode des de l'App Store i executar `sudo xcode-select -s /Applications/Xcode.app`
- [ ] Obrir un simulador d'iPhone
- [ ] Entendre `git status`, `git add`, `git commit`, `git push`

**Fet quan:** `xcodebuild -version` mostra la versió d'Xcode.

### Lliçó 1 · Swift en un Playground
**Aprendràs:** `let`/`var`, tipus, `struct` vs `class`, `enum` amb valors associats, opcionals (`?`, `if let`, `guard let`), closures, protocols.
- [ ] Exercicis curts en un Playground (no van al repo)
- [ ] Mini-repte: un `enum Currency` i una funció que formati un import

**Fet quan:** saps explicar la diferència entre `struct` i `class` i quan fer servir `guard let`.

### Lliçó 2 · Crear el projecte i l'estructura
**Aprendràs:** com és un projecte SwiftUI, el cicle de vida d'una `App`, organitzar carpetes per MVVM.
- [ ] Crear el projecte a Xcode dins d'aquesta carpeta (iOS App, SwiftUI, Swift Testing/XCTest marcat, **sense** "Create Git repository")
- [ ] Carpetes: `Models/`, `ViewModels/`, `Views/`, `Services/`
- [ ] Una primera vista amb un text i un botó

**Fet quan:** l'app s'obre al simulador i tens el primer commit del projecte.

### Lliçó 3 · El model de dades i el multilingüe
**Aprendràs:** per què els diners van amb `Decimal` i no `Double`, `enum` amb `CaseIterable`, `Identifiable`, `Codable`, String Catalogs, `LocalizedStringResource` i formatar amb la configuració regional (`.formatted`).
- [ ] Afegir anglès (base), català i castellà al projecte i crear `Localizable.xcstrings`
- [ ] `enum Currency` (EUR, USD, GBP, …)
- [ ] `enum Category` (menjar, transport, oci, …) amb icona SF Symbol i nom traduïble
- [ ] `Expense`: import, moneda, categoria, data, nota, import convertit, tipus de canvi usat

**Decisió de disseny a discutir:** desem el canvi del moment en què s'apunta la despesa (així els totals no canvien cada dia).

### Lliçó 4 · Desar dades amb SwiftData
**Aprendràs:** `@Model`, `ModelContainer`, `ModelContext`, `@Query`.
- [ ] Convertir `Expense` en un `@Model`
- [ ] Configurar el `modelContainer` a l'`App`
- [ ] Afegir una despesa de prova i veure que es manté en tancar l'app

### Lliçó 5 · El primer ViewModel i la llista
**Aprendràs:** MVVM de veritat, `@Observable`, `@State`, `List`, `Section`, agrupar amb `Dictionary(grouping:)`, formatar dates i monedes.
- [ ] `ExpenseListViewModel` que agrupa per mes i calcula totals
- [ ] `ExpenseListView` que només mostra el que li dona el ViewModel
- [ ] Capçalera de cada mes amb el total en euros

**Fet quan:** la vista no té cap càlcul dins.

### Lliçó 6 · Afegir, editar i esborrar
**Aprendràs:** `Form`, `TextField`, `Picker`, `DatePicker`, `.sheet`, `NavigationStack`, swipe per esborrar, validació.
- [ ] Formulari reutilitzable per crear i editar
- [ ] Esborrar amb swipe
- [ ] No deixar desar un import buit o negatiu

### Lliçó 7 · Tipus de canvi reals (xarxa)
**Aprendràs:** protocols per injectar dependències, `async/await`, `URLSession`, `Codable` per llegir JSON, errors amb `throws`.
- [ ] `protocol ExchangeRateService`
- [ ] `FrankfurterExchangeRateService` (API gratuïta, sense clau)
- [ ] Convertir la despesa a EUR en desar-la

### Lliçó 8 · Proves (TDD)
**Aprendràs:** XCTest, *mocks*/*fakes*, escriure primer la prova que falla i després el codi.
- [ ] `MockExchangeRateService` amb canvis fixos
- [ ] Proves de conversió (EUR→EUR, USD→EUR, arrodoniment)
- [ ] Proves del ViewModel (totals per mes, mes buit, diverses monedes)
- [ ] Prova d'error de xarxa

**Fet quan:** tens 5–10 proves en verd i les has escrites abans del codi almenys en un cas.

### Lliçó 9 · Funcionar sense connexió
**Aprendràs:** caché, gestió d'errors cap a l'usuari, `UserDefaults` o SwiftData per guardar l'últim canvi.
- [ ] Guardar l'últim canvi conegut per moneda
- [ ] Si no hi ha xarxa: fer servir el guardat i avisar discretament
- [ ] Prova amb el mock simulant que no hi ha xarxa

---

## Setmana 2 — Extres

### Lliçó 10 · Gràfic amb Swift Charts
**Aprendràs:** `Chart`, `BarMark`/`SectorMark`, preparar dades al ViewModel.
- [ ] Gràfic de despesa per categoria del mes seleccionat

### Lliçó 11 · Pressupost mensual
**Aprendràs:** un segon model, relacions, lògica de negoci testejable.
- [ ] Pressupost per categoria
- [ ] Barra de progrés i avís quan te'n passes
- [ ] Proves de la lògica del pressupost

### Lliçó 12 · Polir la UI
**Aprendràs:** mode fosc amb colors semàntics, `ContentUnavailableView`, accessibilitat (Dynamic Type, VoiceOver).
- [ ] Pantalla buida ben dissenyada
- [ ] Revisar mode fosc
- [ ] Previews de SwiftUI amb dades d'exemple

### Lliçó 13 · README i presentació
**Aprendràs:** explicar decisions tècniques per escrit.
- [ ] Captures i un GIF des del simulador
- [ ] README: què fa, arquitectura, per què, com executar les proves
- [ ] Nota per a la recruiter a partir del README

### Bonus · Core Data
Si va bé de temps: refer la capa de persistència amb Core Data darrere d'un protocol, sense tocar vistes ni ViewModels. Demostra que l'arquitectura funciona.
