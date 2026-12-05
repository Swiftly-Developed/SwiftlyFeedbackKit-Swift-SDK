# Translation review, 5 December 2026 (SDK 2.3.3)

This review covers every string in `Sources/SwiftlyFeedbackKit/Resources/Localizable.xcstrings` that was marked `needs_review`. It took 5,212 string units (plural forms count separately) to `translated`. No key, developer comment or English value was changed.

## Method

- **Two independent reviewers per language.** Each of the 39 reviewed languages was read by two models, Claude Opus and Claude Fable, working apart. Each saw every key with its English text, developer comment, current value, state and the language's CLDR plural categories, and could change only `needs_review` entries.
- **What they checked.** Meaning against the English and the comment; Apple's own platform terms (Cancel, Share, Copy, Try Again, VoiceOver's "double tap"); one term per concept across the catalog, anchored on entries that were already `translated`; format specifiers in the English order; the CLDR plural categories with `%lld` in every form; register (formal or informal address, matching Apple's UI in that language); and length on buttons and labels.
- **Settling.** A change both reviewers made identically was accepted. A change only one reviewer made was accepted unless it broke consistency (listed below). Where both changed the same string differently, the choice was made by hand (listed below).
- **`es-419`** was not reviewed on its own. It is a copy of `es-US` by design (2.3.2), and it was copied again after `es-US` was settled, state included. `CatalogLocaleCoverageTests.latinAmericanSpanishMatchesUSSpanish` enforces this.
- **Irish, Maltese, Basque and Galician** were marked `translated` on the strength of this review, by the owner's decision. They have the least native-speaker coverage of the 40 and are the first to send to a human reviewer.

## Counts

| Language | needs_review before | after | strings changed |
|---|--:|--:|--:|
| German (`de`) | 56 | 0 | 3 |
| Spanish (Spain) (`es`) | 56 | 0 | 6 |
| French (`fr`) | 56 | 0 | 5 |
| Italian (`it`) | 56 | 0 | 7 |
| Japanese (`ja`) | 51 | 0 | 5 |
| Korean (`ko`) | 53 | 0 | 9 |
| Portuguese (Brazil) (`pt-BR`) | 56 | 0 | 3 |
| Russian (`ru`) | 62 | 0 | 10 |
| Chinese (Simplified) (`zh-Hans`) | 52 | 0 | 12 |
| Arabic (`ar`) | 67 | 0 | 9 |
| Bulgarian (`bg`) | 153 | 0 | 15 |
| Catalan (`ca`) | 153 | 0 | 32 |
| Czech (`cs`) | 159 | 0 | 12 |
| Danish (`da`) | 153 | 0 | 16 |
| Greek (`el`) | 153 | 0 | 14 |
| Spanish (US) (`es-US`) | 153 | 0 | 5 |
| Estonian (`et`) | 153 | 0 | 6 |
| Basque (`eu`) | 153 | 0 | 6 |
| Finnish (`fi`) | 153 | 0 | 4 |
| French (Canada) (`fr-CA`) | 153 | 0 | 3 |
| Irish (`ga`) | 162 | 0 | 11 |
| Galician (`gl`) | 153 | 0 | 1 |
| Croatian (`hr`) | 156 | 0 | 11 |
| Hungarian (`hu`) | 153 | 0 | 8 |
| Lithuanian (`lt`) | 159 | 0 | 13 |
| Latvian (`lv`) | 156 | 0 | 7 |
| Maltese (`mt`) | 162 | 0 | 10 |
| Norwegian Bokmål (`nb`) | 153 | 0 | 7 |
| Dutch (`nl`) | 153 | 0 | 8 |
| Polish (`pl`) | 159 | 0 | 5 |
| Portuguese (Portugal) (`pt-PT`) | 153 | 0 | 0 |
| Romanian (`ro`) | 156 | 0 | 12 |
| Slovak (`sk`) | 159 | 0 | 12 |
| Slovenian (`sl`) | 159 | 0 | 6 |
| Swedish (`sv`) | 153 | 0 | 7 |
| Turkish (`tr`) | 153 | 0 | 26 |
| Ukrainian (`uk`) | 159 | 0 | 6 |
| Vietnamese (`vi`) | 150 | 0 | 7 |
| Chinese (Traditional) (`zh-Hant`) | 150 | 0 | 3 |
| Spanish (Latin America) (`es-419`) | 153 | 0 | 5 |
| **Total** | **5212** | **0** | **347** |

"Strings changed" counts keys whose wording changed; a key whose plural forms changed counts once. `pt-PT` was approved by both reviewers as drafted.

## Disagreements settled by hand

**Rejected one-sided changes**

- **`es-US` (and so `es-419`):** Opus moved 21 strings from *comentarios* to *sugerencias*. Rejected: the approved `es` catalog and Apple's Spanish UI use *comentarios* for feedback. Both reviewers' *Reportar*/*reporte* for Report, and Fable's *Reporte de error*, were accepted.
- **`ca`:** Opus moved 17 strings from *comentaris* to *opinió*, and changed `feedback.detail.submitted` to the feminine *Enviada* to agree with it. Rejected for the same reason. Fable's imperatives (*Envia*, *Cerca*, *Vota*) and *S’estan …* progressives were taken instead.
- **`nl`:** Fable's *In behandeling* for In Progress. Rejected: *Bezig* is shorter in a status chip and was already consistent.
- **`hr`:** Opus's *Nijedan prijedlog…* for `search.empty.description`. Rejected: it breaks the *povratna informacija* term Fable aligned across the catalog.

**Same string, different fixes**

| Language | Key | Chosen | Why |
|---|---|---|---|
| ar | mailing-list hints (2) | Fable | *يُسجّل … لتلقي* makes the toggle the subject and matches "email address" elsewhere |
| ar | `moderation.reason.spam` | Opus *محتوى غير مرغوب فيه* | the established term for unwanted content; *مزعج* means "annoying" |
| bg | `vote.dialog.email.placeholder` | Opus | a neutral `name@example.com` |
| ca | 6 progressive and imperative strings | Fable | keeps *comentaris*; see above |
| da | `moderation.contactPrompt` | Fable *Rapporter* | matches the Report action, no accent |
| el | `button.vote`, `vote.dialog.submit`, `error.loadFailed.title` | Opus | |
| el | `feedback.submission.disabled.message`, `search.empty.description` | Fable | |
| et | `accessibility.translation.translatedFromTo` | Fable | case-correct for both language names |
| et | `moderation.reason.spam` | Opus *Rämpspost* | the standard Estonian term |
| ga | both empty-state descriptions | Opus | |
| ga | `feedback.submission.disabled.message`, `moderation.blockThanks` | Fable | |
| ja | `feedback.detail.comments.empty.description`, `moderation.contactPrompt` | Opus | |
| ko | `moderation.blockThanks` | Fable | states that posts are hidden *for me*, not for everyone |
| lt | request categories, filter empty state, `translatedFromTo` | Fable | *prašymas* for a feature request throughout, case-correct language names |
| mt | both empty-state descriptions | Opus | |
| pl | `accessibility.translation.translatedFromTo` | Fable | avoids declining language names |
| ro | `error.rateLimited.message` | both combined | *cereri* (an HTTP request, not a feedback request) and *peste puțin timp* |
| ru | `translation.translatedFrom`, `translatedFromTo` | Fable | case-neutral colon form, consistent pair |
| ru | `moderation.objectionable` | both combined | Fable's *контент* term with Opus's *оскорбительные выражения* |
| tr | four VoiceOver hints | Opus *iki kez dokunun* | both reviewers moved to formal address; Fable's *çift dokunun* was from memory and unverified |
| tr | `moderation.blockThanks`, `vote.dialog.email.placeholder` | Fable | *sizin için gizlendi* says "hidden for you"; *adresiniz@* keeps "your" |
| zh-Hans | `accessibility.mailingList.operational.hint` | Fable | parallel with the marketing hint |
| zh-Hans | `accessibility.voteDialog.notify.hint` | Opus | *邮箱地址* and *状态变更*, as in the approved vote dialog |

**Register calls**

- **Turkish** moves from informal *sen* to formal *siz*, as Apple's Turkish UI addresses the user. Both reviewers did this independently. This accounts for most of the 26 Turkish changes.
- **Simplified Chinese** drafts move from 你 to 您, because four of the five approved entries that address the user use 您. The approved `accessibility.vote.lockedHint` still says 你; see the open questions below.

## Fixes outside the review's scope

Three entries that were already `translated` had plain typos, and they are fixed in a separate commit:

- `zh-Hans` `feedback.list.title`: 反馦 → **反馈**. This is the list screen's title.
- `ko` `feedback.list.empty.description`: 첨 번째로 → **첫 번째로**.
- `ko` `rejection.reason.title`: 거b 사유 → **거부 사유**.

## Open questions for a human reviewer

These are about entries that were already `translated`, which this review did not change, apart from the three typos above.

- **German mixes *Sie* and *du*.** The drafts and Apple's German UI use *du*, but about eight approved entries use *Sie* (for example `feedback.form.title.placeholder`, `vote.dialog.email.footer`, and `vote.dialog.email.placeholder` *ihre@email.de*). Pick one and align the rest.
- **Simplified Chinese mixes 您 and 你** (`accessibility.vote.lockedHint`). The submit form also says 分类 for Category while the filter says 类别.
- **Spanish (`es`) leans Latin American** in places, and *comentarios* means both feedback and comments in `es`, `es-US`, `es-419` and `ca`. That collision is inherited from the approved `es` wording and was kept for consistency.
- **Japanese `filter.summary.join`** has no no-break space, where every other language has one.
- **Arabic `error.ok`** is *حسناً*; Apple's Arabic UI uses *موافق*.
- **Irish, Maltese, Basque and Galician** should be the first to go to a native speaker.

Each language's own doubts, from both reviewers, are listed in its section below.

## Per language

The tables show every string whose wording changed, with plural forms joined by "·". "⍽" marks a no-break space.

### German (`de`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → Feedback; vote → Stimme (verb: abstimmen); comment → Kommentar; pending → Ausstehend; approved → Genehmigt; in progress → In Bearbeitung; completed → Abgeschlossen; rejected → Abgelehnt; feature request → Funktionsanfrage; bug report → Fehlerbericht; improvement → Verbesserung; other → Sonstiges.
- **Strings changed:** 3.

| Key | Before | After |
|---|---|---|
| `feedback.detail.comments.empty.description` | Sei der Erste, der seine Meinung teilt. | Sei der Erste, der seine Gedanken teilt. |
| `moderation.blockUser` | Nutzer blockieren | Benutzer blockieren |
| `moderation.objectionable` | Dieser Inhalt ist nicht erlaubt. Entferne die anstößige Sprache und versuche es erneut. | Dieser Inhalt ist nicht erlaubt. Entferne die anstößigen Ausdrücke und versuche es erneut. |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Register: all needs_review drafts use informal 'du', which matches Apple's German UI. But most translated entries are formal 'Sie' (feedback.form.title.placeholder 'Ihres', feedback.submission.disabled.message, error.invalidApiKey.message, error.feedbackLimit.message, vote.dialog.email.placeholder 'ihre@email.de', vote.dialog.email.footer, vote.dialog.notify.description, accessibility.form.description.hint), while feedback.list.empty.description and accessibility.vote.lockedHint are informal. The language is mixed; the formal translated entries should be moved to 'du' (e.g. 'Kurze Zusammenfassung deines Feedbacks', 'Du kannst weiterhin ...', 'Bitte kontaktiere ...', 'deine@email.de', 'Gib deine E-Mail-Adresse an ...', 'Erhalte eine E-Mail ...', 'Beschreibe dein Feedback im Detail').
- *Opus:* 'Anfrage' is used both for the feedback item (translated filter.empty.* 'Keine passenden Anfragen', 'Funktionsanfrage') and for HTTP requests in drafts (error.badRequest 'Ungültige Anfrage', error.rateLimited 'Zu viele Anfragen'). Natural German for both; left as is, but worth knowing.
- *Opus:* Translated feedback.submission.disabled.* use 'Einreichung' while Submit is 'Senden' (button.submit, feedback.submit.title); 'Senden deaktiviert' / 'Feedback kann nicht gesendet werden' would be more consistent. Not an error.
- *Opus:* error.tierUpgradeRequired.message 'kostenpflichtigen Plan' is acceptable; 'Tarif' would be more idiomatic German, kept as not clearly wrong.
- *Opus:* filter.summary.join keeps U+00A0 before '·' (verified).
- *Fable:* Register is mixed in the already-translated entries. Informal du (Apple's German UI register): feedback.list.empty.description, accessibility.vote.lockedHint and all drafts. Formal Sie: feedback.form.title.placeholder, feedback.submission.disabled.message, error.invalidApiKey.message, error.feedbackLimit.message, vote.dialog.email.footer, vote.dialog.notify.description, accessibility.form.description.hint, and vote.dialog.email.placeholder ('ihre@email.de' -> 'deine@email.de'). These should be moved to du; drafts were kept informal.
- *Fable:* Translated entries mix 'senden' and 'einreichen' for submit: button.submit / feedback.submit.title use 'senden', but feedback.detail.submitted ('Eingereicht %@'), feedback.submission.disabled.title/message use 'Einreichung'. Drafts follow 'senden'.
- *Fable:* feedback.list.empty.description / comments.empty.description 'Sei der Erste, der seine Gedanken teilt' is masculine-only; a neutral option would be 'Teile als Erstes deine Gedanken!'. Left as is because the translated entry fixes it.
- *Fable:* translation.translatedFrom 'Übersetzt aus %@' yields 'Übersetzt aus Englisch' (idiomatic would be 'aus dem Englischen', impossible with a bare placeholder). Acceptable; alternative 'Übersetzt aus: %@'. The VoiceOver sibling uses 'von %1$@ nach %2$@', which reads naturally with bare language names, so the preposition differs between the two (aus vs. von) — tolerable, not changed.
- *Fable:* feedback.form.email.footer (translated) uses a hyphen 'Optional - für Rückfragen'; German typography wants an en dash 'Optional – für Rückfragen'.
- *Fable:* moderation.contactPrompt 'Um anstößige Inhalte zu melden, kontaktiere' only works if the email address follows directly on the same line/sentence, as the comment says.
- *Fable:* moderation.actions 'Inhaltsaktionen' is a little stiff but accurate for a VoiceOver-only label; moderation.reason.hate 'Hass' could be 'Hassrede' (Apple/App Store wording) — unsure, left.
- *Fable:* toolbar.sortAndFilter 'Sortieren & Filtern': Apple would typically write 'Sortieren und filtern'; kept since it is a VoiceOver name and matches menu.filter 'Filtern'.
- *Fable:* error.tierUpgradeRequired.message uses 'Plan'; Apple's German uses 'Abo' for subscriptions, but 'kostenpflichtiger Plan' is common SaaS wording — left.

### Spanish (Spain) (`es`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → comentario; vote → voto / votar; comment → comentario; pending → Pendiente; approved → Aprobado; in progress → En progreso; completed → Completado; rejected → Rechazado; feature request → Solicitud de función; bug report → Reporte de error; improvement → Mejora; other → Otro.
- **Strings changed:** 6.

| Key | Before | After |
|---|---|---|
| `accessibility.mailingList.marketing.hint` | Suscribe este correo electrónico a novedades del producto y correos promocionales. | Suscribe esta dirección de correo a novedades del producto y correos promocionales. |
| `accessibility.mailingList.operational.hint` | Suscribe este correo electrónico a correos de servicio y de la cuenta. | Suscribe esta dirección de correo a correos de servicio y de la cuenta. |
| `accessibility.translation.translatedFromTo` | Traducido de %1$@ a %2$@ | Traducido del %1$@ al %2$@ |
| `feedback.form.validation.descriptionRequired` | Agrega una descripción para enviar tu comentario. | Añade una descripción para enviar tu comentario. |
| `feedback.form.validation.titleRequired` | Agrega un título para enviar tu comentario. | Añade un título para enviar tu comentario. |
| `translation.translatedFrom` | Traducido de %@ | Traducido del %@ |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Translated entry accessibility.submit.disabled.hint uses formal 'Complete los campos obligatorios' while the whole catalog is informal (tú); should be 'Completa los campos obligatorios para enviar'.
- *Opus:* Translated entries disagree on add: feedback.detail.comments.add 'Añadir un comentario...' vs accessibility.addComment 'Agregar un comentario'. For es (Spain, now that es-US/es-419 exist) 'Añadir' is Apple's term.
- *Opus:* Several translated entries use Latin American forms although 'es' is the base/Spain locale: 'Reporte de error'/'Reportes de error' (Spain/Apple: 'Informe de error'), 'Ocurrió un error' ('Se ha producido un error'), 'Contacta a' ('Contacta con'), 'Ya votaste' ('Ya has votado'). Not changed (out of scope); worth a decision on whether 'es' targets Spain.
- *Opus:* Term collision fixed by translated entries: feedback item and comment are both 'comentario', so feedback.list.empty and feedback.detail.comments.empty both read 'Aún no hay comentarios', and accessibility.loading.feedback / .comments are identical. Drafts follow the established term; a distinct feedback term (e.g. 'sugerencia') would need a catalog-wide decision.
- *Opus:* moderation.report 'Denunciar' / reportThanks 'denuncia' kept: standard for reporting content in es-ES; 'Reportar' would be the LatAm choice.
- *Opus:* accessibility.voteDialog.notify.hint 'Requiere un correo electrónico' is acceptable but 'una dirección de correo electrónico' would be more precise; left as is.
- *Fable:* Glossary conflict fixed by approved entries: «comentario(s)» is used for BOTH feedback and comment (feedback.list.title = sort.comments = «Comentarios»; feedback.list.empty = feedback.detail.comments.empty; accessibility.loading.feedback = accessibility.loading.comments). Drafts were aligned to it, but the two concepts are indistinguishable in es; consider «sugerencias» or «opiniones» for feedback in a later pass.
- *Fable:* Translated accessibility.submit.disabled.hint «Complete los campos obligatorios…» is formal (usted); the rest of the catalog is informal (tú) — should be «Completa» / «Rellena».
- *Fable:* Translated entries mix Add verbs: feedback.detail.comments.add «Añadir un comentario...» vs accessibility.addComment «Agregar un comentario». Apple es uses «Añadir»; the two drafts were aligned to that.
- *Fable:* Translated entries lean Latin American now that es-419 exists separately: «Contacta a» (error.invalidApiKey.message, error.feedbackLimit.message; es-ES «Contacta con», which the draft moderation.contactPrompt already uses), «Reporte de error» (es-ES «Informe de error»), «Ocurrió un error» (es-ES «Se ha producido un error»), «Ya votaste».
- *Fable:* Translated vote.dialog.email.placeholder «tu@email.com»: «tu@correo.com» would be more natural; minor.
- *Fable:* Left as is but borderline: «inválida» in error.invalidResponse.message / error.unauthorized.message (Apple es prefers «no válida»); moderation.report «Denunciar» (Apple also uses «Informar»; «Denunciar» is the usual word for reporting content and matches reportThanks «denuncia»).
- *Fable:* error.loadFailed.title «No se pudieron cargar los comentarios» is noticeably longer than the English title (38 vs 22 chars); acceptable for an inline error state that wraps, shorter option: «Error al cargar comentarios».
- *Fable:* translation.translatedFrom «Traducido del %@» assumes the language name arrives lowercase without article, as Foundation's Spanish localized language names do.

### French (`fr`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → retour; vote → vote; comment → commentaire; pending → En attente; approved → Approuvé; in progress → En cours; completed → Terminé; rejected → Rejeté; feature request → Demande de fonctionnalité; bug report → Rapport de bug; improvement → Amélioration; other → Autre.
- **Strings changed:** 5.

| Key | Before | After |
|---|---|---|
| `accessibility.translation.translatedFromTo` | Traduit de %1$@ vers %2$@ | Traduction : %1$@ vers %2$@ |
| `error.forbidden.message` | Vous n'avez pas la permission de faire cela | Vous n'avez pas l'autorisation d'effectuer cette action |
| `error.rateLimited.message` | Trop de requêtes. Veuillez réessayer sous peu | Trop de requêtes. Veuillez réessayer dans quelques instants |
| `error.tierUpgradeRequired.message` | Ces données ne sont disponibles que dans un forfait payant | Ces données ne sont disponibles qu'avec un forfait payant |
| `translation.translatedFrom` | Traduit de %@ | Traduit depuis : %@ |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* All 53 needs_review drafts are approved as is: meaning, vous-register, terms (retour/vote/commentaire), Apple wording (Partager, Signaler, Bloquer, Copier, Réessayer, Annuler) and placeholders all check out; filter.summary.join keeps its U+00A0.
- *Opus:* Typography: the whole catalog (translated and drafts) uses an ordinary space before ':' and '!' rather than the French non-breaking/narrow no-break space; consistent, so not changed, but a wrapped line could start with ':' or '!'.
- *Opus:* Translated inconsistency: rejection.reason.title says 'Motif du rejet' while accessibility.rejectionReason says 'Raison du rejet : %@'; one term would be better (suggest 'Motif du rejet').
- *Opus:* Translated inconsistency: Submit is 'Envoyer' (button.submit, feedback.submit.title, validation drafts) but 'soumettre/Soumission/Soumis' in accessibility.submit.hint, feedback.submission.disabled.*, feedback.detail.submitted. Acceptable but mixed.
- *Opus:* Translated entries that drop meaning: accessibility.submit.hint 'Touchez deux fois pour soumettre' omits 'feedback'; accessibility.submit.disabled.hint 'Remplissez les champs obligatoires' omits 'to submit'.
- *Opus:* Borderline drafts left for taste: error.forbidden.message could read 'Vous n'êtes pas autorisé à effectuer cette action'; error.rateLimited.message 'sous peu' could be 'dans quelques instants'; moderation.objectionable 'Retirez le langage inapproprié' could be 'Supprimez les propos inappropriés'.
- *Fable:* Register: formal vous throughout (Soyez, Veuillez, Ajoutez) — drafts are consistent with the translated entries.
- *Fable:* translated, inconsistency: 'submit' is rendered both « Envoyer » (button.submit, feedback.submit.title, accessibility.submitting) and « Soumettre/Soumis/Soumission » (feedback.detail.submitted, feedback.submission.disabled.*, accessibility.submit.hint). The needs_review drafts use « envoyer », matching the button; left as is.
- *Fable:* translated, inconsistency: rejection.reason.title = « Motif du rejet » but accessibility.rejectionReason = « Raison du rejet : %@ »; should both be « Motif du rejet ».
- *Fable:* translated: accessibility.submit.disabled.hint « Remplissez les champs obligatoires » drops 'to submit'; feedback.detail.comments.empty « Aucun commentaire » drops 'yet' (feedback.list.empty keeps « pour le moment »).
- *Fable:* translated: vote.dialog.email.footer « Fournissez votre e-mail » — Apple French says « adresse e-mail » for the address (the drafts' hints correctly use « adresse e-mail »); it also drops 'status' (« mises à jour de statut »).
- *Fable:* translated: feedback.list.empty.description « Soyez le premier » is masculine-only; the draft feedback.detail.comments.empty.description follows the same pattern, kept for consistency. The two near-identical English strings differ (« vos idées » vs « votre avis »); acceptable since one is about feedback and one about comments.
- *Fable:* translation.translatedFrom fix assumes %@ is a bare language name from Locale (lowercase in French, e.g. « allemand »). If the code can supply the name with article this could instead be « Traduit de l'%@ »-style, but that cannot be done safely with a placeholder.
- *Fable:* translation.targetPickerLabel « Traduire en » reads slightly oddly next to the value « Langue de l'appareil » (Traduire en · Langue de l'appareil); « Langue de traduction » would be a neutral alternative. Not changed.
- *Fable:* moderation.objectionable: « Retirez le langage inapproprié » is acceptable; « Supprimez les propos inappropriés » would be more idiomatic. Not changed (taste).
- *Fable:* error.measureNotAvailable: « métrique » kept (developer-facing message); « mesure » / « statistique » would be the non-jargon alternative.
- *Fable:* moderation.blockThanks: 'posts' rendered « publications » while the item is otherwise « retour »; fine as generic wording, flagging only for glossary awareness.
- *Fable:* Punctuation: translated feedback.detail.comments.add uses three dots « ... » whereas the draft accessibility.refreshingFeedback uses the ellipsis character « … » (matches the English source in each case).

### Italian (`it`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → feedback; vote → voto; comment → commento; pending → In attesa; approved → Approvato; in progress → In corso; completed → Completato; rejected → Rifiutato; feature request → Richiesta funzionalità; bug report → Segnalazione bug; improvement → Miglioramento; other → Altro.
- **Strings changed:** 7.

| Key | Before | After |
|---|---|---|
| `accessibility.translation.toggleHint` | Passa dal testo tradotto a quello originale. | Alterna tra il testo tradotto e quello originale. |
| `accessibility.translation.translatedFromTo` | Tradotto da %1$@ a %2$@ | Lingua originale: %1$@, tradotto in %2$@ |
| `error.invalidResponse.message` | Risposta non valida dal server | Risposta del server non valida |
| `error.loadFailed.title` | Impossibile caricare il feedback | Impossibile caricare i feedback |
| `feedback.detail.comments.empty.description` | Sii il primo a condividere la tua opinione. | Sii il primo a condividere le tue idee. |
| `moderation.reason.hate` | Odio | Incitamento all'odio |
| `translation.translatedFrom` | Tradotto da %@ | Tradotto da: %@ |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* translated feedback.list.empty / feedback.detail.comments.empty: 'Nessun feedback ancora' / 'Nessun commento ancora' are unidiomatic word order; 'Ancora nessun feedback' / 'Ancora nessun commento' is natural Italian.
- *Opus:* translated mailingList.operational/marketing use 'E-mail' while every other entry (approved and draft) uses 'Email'/'email'; pick one spelling. Also 'Email (facoltativo)' — email is feminine, 'facoltativa' would agree (masculine only works if read as 'campo').
- *Opus:* translated feedback.list.empty.description and the draft feedback.detail.comments.empty.description use masculine 'Sii il primo'; accepted as conventional, but a gender-neutral form would need a rewrite.
- *Opus:* translated accessibility.submit.hint 'Tocca due volte per inviare' drops 'feedback' (EN: 'to submit feedback'); acceptable but less specific.
- *Opus:* translated vote.dialog.notify.toggle 'Notificami i cambiamenti di stato' is understandable but 'Avvisami delle modifiche di stato' is more natural.
- *Opus:* Doubt: the translatedFrom fixes assume Locale names come back lowercase ('tedesco'), which they do in Italian; colon form also reads fine capitalized.
- *Fable:* translated entries mix "Email" (feedback.form.email, vote.dialog.*) and "E-mail" (mailingList.operational, mailingList.marketing); the drafts use "email", matching the majority and current Apple usage. Unify the two mailingList entries to "Email".
- *Fable:* translated feedback.form.email / vote.dialog.email.header: "Email (facoltativo)" — email is feminine in Italian, "facoltativa" would agree; same in feedback.form.email.footer ("Facoltativo - …" is acceptable as a standalone label).
- *Fable:* translated feedback.list.empty / feedback.detail.comments.empty: "Nessun feedback ancora" / "Nessun commento ancora" are word-order calques; natural Italian is "Ancora nessun feedback" / "Ancora nessun commento".
- *Fable:* translated error.feedbackLimit.message: "per l'upgrade" is an anglicism; "per passare a un piano superiore" would be clearer.
- *Fable:* translation.translatedFrom / accessibility.translation.translatedFromTo: "Tradotto da %@" / "Tradotto da %1$@ a %2$@" approved — idiomatic Italian would contract the article (dal tedesco all'italiano), which a bare placeholder cannot carry; the article-less form is the accepted compromise.
- *Fable:* "Sii il primo" (approved and draft) is masculine-only; a gender-neutral alternative would be "Condividi per primo le tue idee" — left as is for consistency with the approved entry.
- *Fable:* moderation.*: "objectionable" rendered as "inappropriato/i" consistently in both drafts (Apple's own guidelines text uses "contenuti discutibili"); kept as the more natural user-facing word.
- *Fable:* moderation.blockThanks: "post" kept as loanword for feedback posts; no approved entry fixes a term for it.

### Japanese (`ja`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → フィードバック; vote → 投票; comment → コメント; pending → 保留中; approved → 承認済み; in progress → 進行中; completed → 完了; rejected → 却下; feature request → 機能リクエスト; bug report → バグ報告; improvement → 改善; other → その他.
- **Strings changed:** 5.

| Key | Before | After |
|---|---|---|
| `comments.count` | other: %lldコメント | other: %lld件のコメント |
| `feedback.detail.comments.empty.description` | 最初に感想をシェアしましょう。 | 最初に意見を共有しましょう。 |
| `moderation.blockThanks` | このユーザーをブロックしました。投稿とコメントは表示されません。 | このユーザーをブロックしました。このユーザーの投稿とコメントは、あなたには表示されません。 |
| `moderation.contactPrompt` | 不適切なコンテンツを報告するには、次へ連絡してください | 不適切なコンテンツの報告先 |
| `toolbar.sortAndFilter` | 並べ替えとフィルター | 並べ替えとフィルタ |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* filter.summary.join (translated) is '%1$@・%2$@': it drops the U+00A0 and spaces around '·' that the brief requires to be kept exactly; should be '%1$@⍽· %2$@' or a deliberate JA exception confirmed.
- *Opus:* menu.filter / filter.clearFilters use 'フィルタ' while recent iOS Japanese UI mostly writes 'フィルター'; kept drafts aligned to the translated 'フィルタ' — consider switching the whole catalog to 'フィルター' in one pass.
- *Opus:* accessibility.submit.hint (translated) 'ダブルタップで送信' omits 'feedback'; acceptable but slightly less specific than the English.
- *Opus:* error.retryButton '再試行' kept; iOS also uses 'もう一度試す' in some apps, either is acceptable.
- *Opus:* moderation.blockThanks drops 'for you' (あなたには); acceptable since the first sentence makes the scope clear, but could read 'このユーザーの投稿とコメントはあなたには表示されなくなります。'
- *Fable:* moderation.contactPrompt: assumes the email address is appended right after the string. If the code inserts it mid-sentence or adds its own colon, use 不適切なコンテンツを報告するには、次の宛先にご連絡ください instead.
- *Fable:* error.retryButton 再試行 approved; Apple's iOS also uses やり直す for Try Again in some alerts. 再試行 is shorter and common in Apple UI, so left as is.
- *Fable:* search.empty.title 検索結果なし approved; Apple's own search empty state says 結果なし. Either is fine.
- *Fable:* moderation.reason.hate ヘイト approved; ヘイト表現 or 差別的な内容 would be clearer to some readers but is longer.
- *Fable:* translated entry filter.summary.join uses the Japanese middle dot ・ with no U+00A0 instead of the English ' ·' (nbsp + middle dot). Natural in Japanese, but it deviates from the brief's rule to keep the nbsp exactly; out of scope, flagging only.
- *Fable:* translated entries menu.sortBy and toolbar.sort are both 並べ替え (Sort By / Sort); acceptable, no distinction needed in Japanese.
- *Fable:* translated entry accessibility.submit.disabled.hint 必須項目を入力してください drops 'to submit'; minor, meaning is still clear.
- *Fable:* Register: polite です/ます with ください throughout, matching Apple's Japanese UI; drafts are consistent with it.

### Korean (`ko`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → 피드백; vote → 투표; comment → 댓글; pending → 대기 중; approved → 승인됨; in progress → 진행 중; completed → 완료됨; rejected → 거부됨; feature request → 기능 요청; bug report → 버그 신고; improvement → 개선; other → 기타.
- **Strings changed:** 9.

| Key | Before | After |
|---|---|---|
| `accessibility.mailingList.marketing.hint` | 이 이메일 주소를 제품 소식 및 프로모션 이메일에 구독합니다. | 이 이메일 주소로 제품 소식 및 프로모션 이메일을 구독합니다. |
| `accessibility.mailingList.operational.hint` | 이 이메일 주소를 서비스 및 계정 이메일에 구독합니다. | 이 이메일 주소로 서비스 및 계정 이메일을 구독합니다. |
| `accessibility.translation.translatedFromTo` | %1$@에서 %2$@(으)로 번역됨 | %1$@에서 %2$@로 번역됨 |
| `comments.count` | other: %lld개 댓글 | other: 댓글 %lld개 |
| `error.unauthorized.message` | 잘못된 API 키 또는 권한이 없는 액세스입니다 | API 키가 잘못되었거나 접근 권한이 없습니다 |
| `feedback.list.empty.description` | 첨 번째로 의견을 나눠보세요! | 첫 번째로 의견을 나눠보세요! |
| `moderation.blockThanks` | 이 사용자를 차단했습니다. 게시물과 댓글이 숨겨집니다. | 이 사용자를 차단했습니다. 이 사용자의 게시물과 댓글은 나에게 표시되지 않습니다. |
| `rejection.reason.title` | 거b 사유 | 거부 사유 |
| `search.empty.description` | 검색과 일치하는 피드백이 없습니다. | 검색어와 일치하는 피드백이 없습니다. |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* translated entry feedback.list.empty.description has a typo: '첨 번째로' should be '첫 번째로' (e.g. '첫 번째로 의견을 나눠 보세요!').
- *Opus:* translated entry rejection.reason.title is corrupted: '거b 사유' should be '거부 사유' (matches accessibility.rejectionReason).
- *Opus:* translation.targetPickerLabel '번역 언어' approved; slightly loose for 'Translate to' but short as the comment asks. '번역 대상 언어' would be more exact but longer.
- *Opus:* accessibility.vote.count '%lld표' approved as natural Korean for vote counts; the visible sort label uses '투표수'.
- *Opus:* Category plurals are identical to singulars (Korean has no plural marking) — fine.
- *Opus:* filter.summary.join keeps U+00A0 before '·' — verified.
- *Fable:* translated entry feedback.list.empty.description has a typo: '첨 번째로' should be '첫 번째로' ('첫 번째로 의견을 나눠보세요!').
- *Fable:* translated entry rejection.reason.title is corrupted: '거b 사유' contains a Latin 'b'; should be '거부 사유' (matches accessibility.rejectionReason '거부 사유: %@').
- *Fable:* translated entries are inconsistent on 'optional': '선택사항' (feedback.form.email, vote.dialog.email.header, feedback.form.email.footer) vs '선택 사항' (accessibility.form.optional). Apple and standard spacing use '선택 사항'.
- *Fable:* 'Load' is rendered two ways: translated accessibility.loading.* use '로드 중', draft error.loadFailed.title uses '불러올 수 없습니다'. Both are used by Apple; left as is. The title is a full sentence, consistent with the translated '아직 피드백이 없습니다' style.
- *Fable:* moderation.contactPrompt ('…다음으로 연락하세요') relies on the email address being rendered right after it; it reads fine on the same or next line, but if the email is ever placed BEFORE the text the sentence breaks. A trailing colon would help but the English has none, so left unchanged.
- *Fable:* accessibility.vote.count '%lld표' approved: '표' is the natural counter for votes, though the catalog's noun is '투표' / '투표수'.
- *Fable:* translation.translatedFrom '%@에서 번역됨' approved; the visible-arrow and join strings are unchanged from English, with the U+00A0 in filter.summary.join intact.
- *Fable:* translation.targetPickerLabel '번역 언어' approved as the short form; '번역 대상 언어' would be more explicit but longer than its sibling rows.

### Portuguese (Brazil) (`pt-BR`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → feedback; vote → voto / votar; comment → comentário; pending → Pendente; approved → Aprovado; in progress → Em andamento; completed → Concluído; rejected → Rejeitado; feature request → Solicitação de recurso; bug report → Relatório de bug; improvement → Melhoria; other → Outro.
- **Strings changed:** 3.

| Key | Before | After |
|---|---|---|
| `accessibility.translation.translatedFromTo` | Traduzido de %1$@ para %2$@ | Traduzido do %1$@ para o %2$@ |
| `moderation.contactPrompt` | Para denunciar conteúdo impróprio, contate | Para denunciar conteúdo impróprio, entre em contato com |
| `translation.translatedFrom` | Traduzido de %@ | Traduzido do %@ |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Register: 'você' + imperative, as Apple's pt-BR UI does; labeled 'informal' but it is the neutral standard register in Brazil.
- *Opus:* translated feedback.submission.disabled.message uses the plural 'feedbacks existentes' while the rest of the catalog treats 'feedback' as invariable; consider 'votar em feedback existente' / 'nos feedbacks existentes' for consistency (minor).
- *Opus:* translated feedback.detail.submitted 'Enviado %@': fine if %@ is a relative date ('há 2 dias'); if it is an absolute date, 'Enviado em %@' would be needed.
- *Opus:* Masculine generics ('Seja o primeiro', 'Obrigado') match the translated entries and are standard in Apple pt-BR UI; left as is.
- *Opus:* error.loadFailed.title 'Não foi possível carregar o feedback' is ~2x the English length but it is an inline error-state title that wraps; acceptable.
- *Fable:* Register: neutral 'você' with imperatives (Adicione, Tente, Remova), matching Apple's pt-BR UI and the translated entries.
- *Fable:* translation.translatedFrom / accessibility.translation.translatedFromTo: 'do' / 'para o' assume the placeholder is a lowercase masculine language name, which holds for every language name Foundation returns in pt-BR (alemão, inglês, chinês simplificado…).
- *Fable:* moderation.reportThanks 'Obrigado.' is the masculine speaker form; Apple's pt-BR uses it too, so left as is. 'Agradecemos. Vamos analisar esta denúncia.' would be gender-neutral if preferred.
- *Fable:* moderation.contactPrompt 'contate' is correct and short; translated entries use 'Entre em contato com' for the same verb. Left as is (footer precedes an email address, shorter is better); switch to 'entre em contato com' if strict phrasing consistency is wanted.
- *Fable:* error.loadFailed.title 'Não foi possível carregar o feedback' is ~1.6x the English but is the standard Apple pt-BR pattern; no natural shorter form.
- *Fable:* Search uses 'Buscar/busca' (Apple's iOS pt-BR term), report uses 'Denunciar', block 'Bloquear', share 'Compartilhar', retry 'Tentar novamente' — all match iOS.
- *Fable:* Translated entry (out of scope): error.feedbackLimit.message 'fazer upgrade' is an anglicism Apple avoids, but it is common in pt-BR SaaS copy; not an error.
- *Fable:* Translated entry (out of scope): feedback.list.empty.description says 'suas ideias' while the new comments-empty draft says 'sua opinião' for the same English 'your thoughts' — contexts differ (feedback vs comment), both acceptable.

### Russian (`ru`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → отзыв; vote → голос / голосовать; comment → комментарий; pending → На рассмотрении; approved → Одобрено; in progress → В работе; completed → Завершено; rejected → Отклонено; feature request → Запрос функции; bug report → Отчёт об ошибке; improvement → Улучшение; other → Другое.
- **Strings changed:** 10.

| Key | Before | After |
|---|---|---|
| `accessibility.mailingList.operational.hint` | Подписывает этот адрес электронной почты на служебные и учётные уведомления. | Подписывает этот адрес электронной почты на служебные письма и письма об аккаунте. |
| `accessibility.translation.translatedFromTo` | Переведено с %1$@ на %2$@ | Язык оригинала: %1$@, язык перевода: %2$@ |
| `moderation.actions` | Действия с содержимым | Действия с контентом |
| `moderation.contactPrompt` | Чтобы сообщить о недопустимом содержимом, напишите | Чтобы сообщить о недопустимом контенте, напишите на |
| `moderation.objectionable` | Это содержимое недопустимо. Уберите недопустимые выражения и попробуйте снова. | Этот контент запрещён. Уберите оскорбительные выражения и повторите попытку. |
| `moderation.reason.harassment` | Домогательство | Травля |
| `moderation.reason.hate` | Ненависть | Разжигание ненависти |
| `search.empty.description` | Отзывы, соответствующие вашему запросу, не найдены. | По вашему запросу отзывов не найдено. |
| `translation.targetPickerLabel` | Перевести на | Язык перевода |
| `translation.translatedFrom` | Переведено с %@ | Переведено с языка: %@ |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* translated accessibility.notVoted 'Не голосовал' is masculine-gendered; 'Голос не отдан' would mirror accessibility.voted 'Голос отдан'.
- *Opus:* translated error.feedbackLimit.message 'для обновления' is ambiguous (reads as software update); 'для перехода на платный тариф' is clearer.
- *Opus:* translated accessibility.submit.hint drops 'feedback' ('Нажмите дважды, чтобы отправить') — acceptable but less specific.
- *Opus:* translated feedback.form.email.footer uses a hyphen '-' where Russian uses an em dash '—'.
- *Opus:* Drafts use 'адрес электронной почты' in VoiceOver hints while translated UI uses 'email'; acceptable for spoken hints, left as is.
- *Opus:* error.retryButton 'Повторить' kept (short, used in iOS); 'Повторить попытку' is the fuller Apple wording if space allows.
- *Fable:* Register: formal «вы» throughout (matches Apple's Russian UI); no informal forms found.
- *Fable:* moderation.blockThanks: 'posts' is rendered «записи» while the item is «отзыв» everywhere else; kept as a generic word, but «Его отзывы и комментарии скрыты для вас» would be more consistent — owner's call.
- *Fable:* Term clash (translated entries): filter.empty.title/description use «запрос» for 'request' (the feedback item), while search.empty.description uses «запрос» for the search query, and errors use «запрос» for HTTP request. Consider «отзыв» in the filter empty state.
- *Fable:* translated button.voted «Проголосовано» is clumsy as a button state; accessibility.voted already uses the better «Голос отдан».
- *Fable:* translated accessibility.notVoted «Не голосовал» and feedback.list.empty.description «Будьте первым» are masculine-gendered; neutral options: «Голос не отдан», «Поделитесь своими мыслями первыми».
- *Fable:* translated feedback.form.email.footer uses a hyphen « - » where Russian typography needs an em dash « — ».
- *Fable:* translated vote.dialog.email.placeholder «ваш@email.com» puts Cyrillic in an email local part; «name@example.com» style Latin placeholder is the norm.
- *Fable:* translated accessibility.submit.hint drops 'feedback' («чтобы отправить») — acceptable, minor.
- *Fable:* translation.translatedFromTo / filter joins: placeholders and U+00A0 before «·» verified unchanged.
- *Fable:* Plurals (comments.count, accessibility.comment.count, accessibility.vote.count) verified: one/few/many/other all correct, 'other' = genitive singular for fractions.
- *Fable:* moderation.reason.hate: «Разжигание ненависти» is longer than «Hate»; if the menu is tight, «Вражда» is the short alternative.

### Chinese (Simplified) (`zh-Hans`)

- **Register:** informal (second review: formal).
- **Terms:** feedback → 反馈; vote → 投票; comment → 评论; pending → 待处理; approved → 已批准; in progress → 进行中; completed → 已完成; rejected → 已拒绝; feature request → 功能请求; bug report → 错误报告; improvement → 改进; other → 其他.
- **Strings changed:** 12.

| Key | Before | After |
|---|---|---|
| `accessibility.comment.count` | other: %lld条评论 | other: %lld 条评论 |
| `accessibility.mailingList.marketing.hint` | 将此电子邮件地址订阅产品资讯和促销邮件。 | 为此邮箱订阅产品资讯和促销邮件。 |
| `accessibility.mailingList.operational.hint` | 将此电子邮件地址订阅服务及账户邮件。 | 为此邮箱订阅服务及账户邮件。 |
| `accessibility.vote.count` | other: %lld票 | other: %lld 票 |
| `accessibility.voteDialog.notify.hint` | 需要电子邮件地址。此反馈的状态发生变化时会发送邮件。 | 需要邮箱地址。此反馈的状态变更时会发送邮件。 |
| `comments.count` | other: %lld条评论 | other: %lld 条评论 |
| `error.forbidden.message` | 你没有权限执行此操作 | 您没有权限执行此操作 |
| `feedback.detail.comments.empty.description` | 抢先分享你的想法。 | 抢先分享您的想法。 |
| `feedback.list.title` | 反馦 | 反馈 |
| `moderation.blockThanks` | 已屏蔽此人。其帖子和评论将对你隐藏。 | 已屏蔽此人。其帖子和评论将对您隐藏。 |
| `search.empty.description` | 没有与你的搜索匹配的反馈。 | 没有与您的搜索匹配的反馈。 |
| `toolbar.share` | 分享 | 共享 |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* TRANSLATED ENTRY CORRUPTED: feedback.list.title is '反馦' (U+99A6) instead of '反馈' (U+9988). This is the main list title; must be fixed to 反馈.
- *Opus:* Register is mixed in translated entries: 您 in feedback.form.title.placeholder, feedback.submission.disabled.message, vote.dialog.email.footer, accessibility.form.description.hint; 你 in accessibility.vote.lockedHint. Apple's zh-Hans UI uses 你, and all drafts use 你, so drafts were kept; the four 您 translated entries should be moved to 你 (or the pronoun dropped).
- *Opus:* Translated inconsistency: Category is 分类 in feedback.form.category but 类别 in toolbar.category and accessibility.category. Pick one (类别 is the majority).
- *Opus:* Translated: error.ok is 好的; Apple's zh-Hans OK button is 好.
- *Opus:* Translated: feedback.detail.comments.add uses three ASCII dots '...'; zh-Hans normally uses '…'.
- *Opus:* moderation.blockUser kept as 屏蔽用户: Apple uses 阻止 for blocking callers/contacts, but for hiding a person's posts and comments 屏蔽 is the natural Chinese wording. Change to 阻止用户 only if strict Apple-term parity is wanted.
- *Opus:* Email is written both as 邮箱 (form, vote dialog) and 电子邮件 elsewhere; 邮件 is used for the emails themselves, which is fine.
- *Fable:* TRANSLATED ERROR: feedback.list.title is '反馦' (U+99A6) — a typo for '反馈' (U+9988). This is the list screen's title; must be fixed.
- *Fable:* Register: approved entries use 您 in four strings (feedback.form.title.placeholder, feedback.submission.disabled.message, vote.dialog.email.footer, accessibility.form.description.hint) but accessibility.vote.lockedHint (translated) uses 你. I aligned the drafts to 您 as the majority; lockedHint should become '您已投票。投票无法取消'. Note that Apple's current zh-Hans UI itself mostly uses 你 — if the owner prefers Apple's register, flip all entries to 你 instead; either way it must be one form.
- *Fable:* Translated inconsistency: 'Category' is 分类 in feedback.form.category but 类别 in toolbar.category, accessibility.category, filter.allCategories. Pick one (类别 suggested).
- *Fable:* Translated: error.ok is '好的'; Apple's zh-Hans alert button is '好'.
- *Fable:* Translated: sort.comments 'Comments' is rendered '评论最多' (most comments) while sibling sort.votes is '投票数' — not parallel; '评论数' would match.
- *Fable:* Translated: email is 邮箱 throughout the approved entries (Apple uses 电子邮件); drafts were aligned to 邮箱.
- *Fable:* toolbar.share kept as '分享' (current iOS zh-Hans wording; older systems and macOS menus say '共享').
- *Fable:* moderation.blockUser/blockThanks use 屏蔽, matching recent iOS (Messages/Phone '屏蔽联系人'); older iOS used '阻止'.
- *Fable:* moderation.objectionable '不允许此内容。' is slightly stiff; '此内容不允许发布。' would read more naturally — left as is, meaning is correct.
- *Fable:* translation.translatedFrom '翻译自%@' has no space before the placeholder, which is right for a Chinese language name (翻译自德语); left as is.

### Arabic (`ar`)

- **Register:** n/a (second review: n/a).
- **Terms:** feedback → ملاحظة / الملاحظات; vote → تصويت / صوت (أصوات); comment → تعليق; pending → قيد الانتظار; approved → موافق عليه; in progress → قيد التنفيذ; completed → مكتمل; rejected → مرفوض; feature request → طلب ميزة; bug report → تقرير خطأ; improvement → تحسين; other → أخرى.
- **Strings changed:** 9.

| Key | Before | After |
|---|---|---|
| `accessibility.comment.count` | few: %lld تعليقات · many: %lld تعليقًا · one: تعليق واحد · other: %lld تعليق · two: تعليقان · zero: %lld تعليق | few: %lld تعليقات · many: %lld تعليقًا · one: %lld تعليق · other: %lld تعليق · two: %lld تعليقان · zero: %lld تعليق |
| `accessibility.mailingList.marketing.hint` | يشترك هذا البريد الإلكتروني في أخبار المنتج والرسائل الترويجية. | يُسجّل عنوان البريد الإلكتروني هذا لتلقي أخبار المنتج والرسائل الترويجية. |
| `accessibility.mailingList.operational.hint` | يشترك هذا البريد الإلكتروني في رسائل الخدمة والحساب. | يُسجّل عنوان البريد الإلكتروني هذا لتلقي رسائل الخدمة والحساب. |
| `accessibility.vote.count` | few: %lld أصوات · many: %lld صوتًا · one: صوت واحد · other: %lld صوت · two: صوتان · zero: %lld صوت | few: %lld أصوات · many: %lld صوتًا · one: %lld صوت · other: %lld صوت · two: %lld صوتان · zero: %lld صوت |
| `comments.count` | few: %lld تعليقات · many: %lld تعليقًا · one: تعليق واحد · other: %lld تعليق · two: تعليقان · zero: %lld تعليق | few: %lld تعليقات · many: %lld تعليقًا · one: %lld تعليق · other: %lld تعليق · two: %lld تعليقان · zero: %lld تعليق |
| `feedback.form.validation.descriptionRequired` | أضف وصفًا لإرسال ملاحظاتك. | أضف وصفًا لإرسال ملاحظتك. |
| `feedback.form.validation.titleRequired` | أضف عنوانًا لإرسال ملاحظاتك. | أضف عنوانًا لإرسال ملاحظتك. |
| `moderation.reason.harassment` | تحرش | مضايقة |
| `moderation.reason.spam` | بريد عشوائي | محتوى غير مرغوب فيه |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Plurals: CLDR/Arabic naturally drops the numeral for one/two (تعليق واحد / تعليقان); kept %lld in every form per the brief, so '2 تعليقان' is slightly redundant but standard in app UI.
- *Opus:* Translated error.ok uses 'حسناً'; Apple's Arabic UI uses 'موافق' for OK.
- *Opus:* Translated accessibility.form.description.hint uses plural 'ملاحظاتك' while the submit form elsewhere uses singular 'ملاحظتك'.
- *Opus:* Register: Arabic has no formal/informal split here; catalog consistently uses masculine-singular imperatives (أضف، كن، صف), as Apple does.
- *Opus:* feedback.detail.comments.empty.description ('يشارك رأيه') differs slightly from feedback.list.empty.description ('يشارك أفكاره'); both fine, left as is.
- *Opus:* error.retryButton 'إعادة المحاولة' kept; 'حاول مرة أخرى' is also used by Apple in places.
- *Fable:* Arabic has no formal/informal pronoun split; catalog uses masculine singular imperative (أضف، كن، أزل), standard for Apple's Arabic UI — consistent throughout.
- *Fable:* Plurals: original 'one'/'two' used the natural numeral-free forms (تعليق واحد / تعليقان, صوت واحد / صوتان), which are better Arabic and legal in a String Catalog. Changed only because the brief requires %lld in every form; '%lld تعليقان' is redundant but common in software. If the %lld rule can be relaxed for one/two, keep the originals.
- *Fable:* Translated entries mix singular and plural for 'your feedback': feedback.form.title.placeholder uses ملاحظتك, while accessibility.form.description.hint / accessibility.submit.hint / accessibility.submitting use ملاحظاتك / الملاحظات for a single submission. The drafts feedback.form.validation.* follow the plural (ملاحظاتك); singular ملاحظتك would be more exact but I left them since translated entries are split.
- *Fable:* Tanween spelling is inconsistent in translated entries: feedback.detail.comments.add 'تعليقاً', vote.dialog.notify.description 'بريداً إلكترونياً', error.ok 'حسناً' vs accessibility.addComment 'تعليقًا' and all drafts (ًا). Cosmetic; ًا is the modern/Apple spelling.
- *Fable:* error.ok (translated) 'حسناً': Apple's iOS Arabic uses 'موافق' for OK.
- *Fable:* accessibility.vote.hint / unvote.hint / viewDetails / submit.hint (translated) use 'انقر مرتين'; iOS VoiceOver Arabic says 'اضغط مرتين' for double tap.
- *Fable:* comment.author.user (translated) 'المستخدم' has the definite article while sibling bylines 'مسؤول' does not ('الفريق' does) — minor inconsistency.
- *Fable:* moderation.objectionable: 'اللغة غير اللائقة' is a calque of 'language'; 'العبارات غير اللائقة' would be more idiomatic. Left as is (understandable, not wrong).
- *Fable:* moderation.reason.other 'أخرى' kept for consistency with category.other; 'سبب آخر' would agree better with masculine 'سبب' in a reasons list.
- *Fable:* translation.translatedFromTo: U+2190 arrow kept as the developer comment prescribes; correct for an RTL run provided both language names are Arabic-script.
- *Fable:* error.retryButton 'إعادة المحاولة' is fine; iOS also uses 'حاول مجدداً' — no change.

### Bulgarian (`bg`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → обратна връзка (mass noun / screen name); предложение (a single countable item); vote → глас / гласуване; comment → коментар; pending → Чакащо; approved → Одобрено; in progress → В процес; completed → Завършено; rejected → Отхвърлено; feature request → Заявка за функция; bug report → Доклад за грешка; improvement → Подобрение; other → Друго.
- **Strings changed:** 15.

| Key | Before | After |
|---|---|---|
| `accessibility.voteDialog.notify.hint` | Изисква имейл адрес. Изпраща имейл, когато статусът на това предложение се промени. | Изисква имейл адрес. Изпраща имейл, когато статусът на тази обратна връзка се промени. |
| `button.submit` | Изпрати | Изпращане |
| `button.vote` | Гласувай | Гласуване |
| `error.retryButton` | Опитай отново | Опитайте отново |
| `feedback.detail.comments.empty.description` | Бъдете първите, които коментират. | Бъдете първият, който ще коментира. |
| `feedback.list.empty.description` | Бъдете първите, които споделят мнението си! | Бъдете първият, който ще сподели мнението си! |
| `feedback.submission.disabled.message` | Изпращането на обратна връзка не е налично. Все още можете да гласувате за съществуващите предложения. | Изпращането на обратна връзка не е налично. Все още можете да гласувате за съществуващата обратна връзка. |
| `filter.summary.clear` | Изчисти | Изчистване |
| `moderation.report` | Докладвай | Докладване |
| `vote.dialog.email.footer` | Въведете имейла си, за да получавате известия за статуса на това предложение. | Въведете имейла си, за да получавате известия за статуса на тази обратна връзка. |
| `vote.dialog.email.placeholder` | vashiyat@email.com | name@example.com |
| `vote.dialog.notify.description` | Получавайте имейл, когато това предложение бъде одобрено, в процес или завършено. | Получавайте имейл, когато тази обратна връзка бъде одобрена, в процес или завършена. |
| `vote.dialog.skip` | Пропусни | Пропускане |
| `vote.dialog.submit` | Гласувай | Гласуване |
| `vote.dialog.title` | Гласувайте за това предложение | Гласувайте за тази обратна връзка |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* All entries are needs_review; no translated entries to anchor terms. The draft uses 'обратна връзка' as the mass noun and 'предложение/предложения' for a single feedback item and for 'requests' (vote dialog, submission-disabled message, filter empty state). Kept as is because 'обратна връзка' is not countable, but a native reviewer may prefer one countable term throughout.
- *Opus:* Register is formal (Вие): Добавете, Бъдете, Нямате, Свържете се. Remaining informal imperatives on buttons were changed to verbal nouns; 'Уведомявай ме…' toggle kept (first-person request to the app, not address to the user).
- *Opus:* Plural 'other' forms use the Bulgarian count form (коментара, гласа), which is right for 2+; '0 коментара' is the usual colloquial form and acceptable.
- *Opus:* translation.translatedFrom uses 'Преведено от: %@' with a colon while the VoiceOver sibling has none; both read fine, left unchanged.
- *Opus:* toolbar.status uses 'Статус'; Apple bg sometimes uses 'Състояние', but 'статус' is used consistently across the catalog, so left as is.
- *Opus:* vote.dialog.email.placeholder: 'name@example.com' is a suggestion; leaving the English 'your@email.com' would also be acceptable.
- *Fable:* No entry in bg is in state 'translated'; all 150 are needs_review, so there was no approved term base to align to.
- *Fable:* 'обратна връзка' is uncountable in Bulgarian, so 'тази обратна връзка' for a single item is slightly stiff. I aligned the five vote-dialog/disabled strings to it for one-term consistency (a bug report is not a 'предложение'); if a countable item noun is preferred, pick one (e.g. 'публикация') and apply it everywhere instead.
- *Fable:* 'Requests' in filter.empty.title/description is kept as 'предложения' (request/suggestion concept), distinct from 'заявка' used for 'Feature Request' and for HTTP 'Bad request'. Acceptable, but 'заявки' would tie it to the category name.
- *Fable:* Status names are neuter (Чакащо, Одобрено…) while 'обратна връзка' is feminine; neuter reads as a generic chip label and is left as is.
- *Fable:* toolbar.status / accessibility.status use 'Статус'; Apple's Bulgarian more often says 'Състояние' (and error.serverError already says 'код на състоянието' for the HTTP code). Left as 'Статус' — common and shorter.
- *Fable:* vote.dialog.notify.toggle 'Уведомявай ме…' keeps the singular imperative: Apple's Bulgarian uses that form for toggles addressed to the device ('Извести ме').
- *Fable:* feedback.list.empty.description 'Бъдете първите, които…' addresses a plural audience; 'Бъдете първи и споделете мнението си!' would be more neutral for one reader. Not changed (taste).
- *Fable:* error.loadFailed.title 'Обратната връзка не може да се зареди' is ~1.6x the English; fits a multi-line empty state but 'Неуспешно зареждане' is a shorter fallback if it truncates.
- *Fable:* moderation.reportThanks uses 'сигнал' for the report noun while the action is 'Докладване' and the category is 'Доклад за грешка'; understandable, left as is.

### Catalan (`ca`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → opinió / opinions; vote → vot / votar; comment → comentari; pending → Pendent; approved → Aprovat; in progress → En curs; completed → Completat; rejected → Rebutjat; feature request → Sol·licitud de funció; bug report → Informe d’error; improvement → Millora; other → Altres.
- **Strings changed:** 32.

| Key | Before | After |
|---|---|---|
| `accessibility.addComment` | Afegir un comentari | Afegeix un comentari |
| `accessibility.filter.clearAction` | Esborrar els filtres | Esborra els filtres |
| `accessibility.loading.comments` | Carregant els comentaris | S’estan carregant els comentaris |
| `accessibility.loading.feedback` | Carregant els comentaris | S’estan carregant els comentaris |
| `accessibility.postComment` | Publicar el comentari | Publica el comentari |
| `accessibility.refreshingFeedback` | Actualitzant els comentaris… | S’estan actualitzant els comentaris… |
| `accessibility.submitting` | Enviant els comentaris | S’estan enviant els comentaris |
| `button.cancel` | Cancel·lar | Cancel·la |
| `button.submit` | Enviar | Envia |
| `button.vote` | Votar | Vota |
| `comment.copy` | Copiar | Copia |
| `error.retryButton` | Tornar-ho a provar | Torna-ho a provar |
| `feedback.submit.title` | Enviar comentaris | Envia comentaris |
| `filter.clearFilters` | Esborrar els filtres | Esborra els filtres |
| `filter.summary.clear` | Esborrar | Esborra |
| `mailingList.optIn` | Subscriure’s a la llista de correu | Subscriu-me a la llista de correu |
| `menu.filter` | Filtrar | Filtra |
| `menu.sortBy` | Ordenar per | Ordena per |
| `moderation.blockUser` | Bloquejar l’usuari | Bloqueja l’usuari |
| `moderation.report` | Denunciar | Denuncia |
| `search.clearButton` | Esborrar la cerca | Esborra la cerca |
| `search.prompt` | Cercar comentaris | Cerca comentaris |
| `toolbar.refresh` | Actualitzar | Actualitza |
| `toolbar.share` | Compartir | Comparteix |
| `toolbar.sort` | Ordenar | Ordena |
| `toolbar.sortAndFilter` | Ordenar i filtrar | Ordena i filtra |
| `translation.showOriginal` | Mostrar l’original | Mostra l’original |
| `translation.showTranslation` | Mostrar la traducció | Mostra la traducció |
| `translation.targetPickerLabel` | Traduir a | Tradueix a |
| `vote.dialog.skip` | Ometre | Omet |
| `vote.dialog.submit` | Votar | Vota |
| `vote.dialog.title` | Votar aquest comentari | Vota aquest comentari |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Main fix: the draft used 'comentaris' for both Feedback and Comments, so 'Encara no hi ha comentaris', 'Carregant els comentaris' and the sort/list titles were indistinguishable and 'Votar aquest comentari' meant voting on a comment. Chose 'opinió/opinions' for feedback (already used in 'compartir la teva opinió'); alternative would be 'suggeriment', which fits bug reports worse.
- *Opus:* Status names (Aprovat, Completat, Rebutjat) stay masculine as neutral standalone chips; if Ben prefers agreement with 'opinió' they would become Aprovada/Completada/Rebutjada.
- *Opus:* accessibility.translation.translatedFromTo uses 'Original: %1$@. Traducció: %2$@' rather than a sentence: Catalan 'de l’/del' contraction depends on the language name and a placeholder cannot carry it. Same reason for the colon in translation.translatedFrom ('Traduït de: %@'). Acceptable.
- *Opus:* moderation.report 'Denunciar' / reportThanks 'denúncia': common in Catalan social apps; Apple's Catalan tends to use 'Informar de…' for Report. Left as is; could be 'Informar' if Apple parity is preferred.
- *Opus:* 'Sigues el primer…' is masculine generic; acceptable but a gender-neutral phrasing could be considered.
- *Opus:* filter.all 'Tot' is neutral 'everything'; fine as a filter option though 'Totes' would agree with 'opinions'.
- *Fable:* TERM COLLISION (not changed, owner decision): 'feedback' and 'comment' are both 'comentari(s)'. Result: feedback.list.empty == feedback.detail.comments.empty, accessibility.loading.feedback == accessibility.loading.comments, sort option sort.comments 'Comentaris' sits under list title 'Comentaris', and 'Vota aquest comentari' / 'actualitzacions de l’estat d’aquest comentari' read as if about a comment. Kept because Apple's Catalan renders feedback as 'comentaris' and the shipped es locale has the same overlap ('Comentarios'). If disambiguation is wanted, the natural Catalan option is 'Suggeriments' / 'suggeriment' for the feedback item (masculine, so status agreement Aprovat/Rebutjat still holds); it would touch ~25 keys.
- *Fable:* Register: informal 'tu' throughout (Sigues, Afegeix, Contacta, pots), consistent and matching Apple's Catalan UI.
- *Fable:* All action labels were drafted in the infinitive (Cancel·lar, Compartir, Copiar…); Apple's Catalan localisation uses the 2nd-person imperative (Cancel·la, Comparteix, Copia, Esborra, Cerca, Torna-ho a provar). 28 entries changed for this alone.
- *Fable:* mailingList.optIn: English 'Subscribe' is ambiguous; chose 'Subscriu-me a la llista de correu' to match the sibling toggle 'Avisa’m dels canvis d’estat'. 'Subscriu-te…' is the alternative.
- *Fable:* moderation.report 'Denuncia' / moderation.reportThanks 'denúncia': kept (matches es 'Denunciar'); Apple's Catalan often uses 'Informa' for Report, but that needs an object and reads poorly as a bare menu item.
- *Fable:* moderation.reason.spam left as 'Spam'; Apple's Catalan term is 'brossa' ('Contingut brossa') if a native term is preferred.
- *Fable:* filter.all 'Tot': fine as a generic 'All'; if it only ever sits in a status/category list, 'Tots' would agree better.
- *Fable:* translation.translatedFrom 'Traduït de: %@' and accessibility.translation.translatedFromTo 'Original: %1$@. Traducció: %2$@' deviate from the English shape on purpose to avoid de/de l’/del elision with language names; approved.
- *Fable:* Length: error.loadFailed.title 'No s’han pogut carregar els comentaris' (38 chars vs 22) and error.invalidApiKey.message are noticeably longer than English; acceptable for a title/body but check on a small iPhone.
- *Fable:* vote.dialog.email.placeholder 'el.teu@correu.cat' localises the sample domain to .cat; harmless, but 'nom@exemple.com' is the more neutral convention.
- *Fable:* No entries are in state 'translated' for ca, so there were no approved terms to align to.

### Czech (`cs`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → zpětná vazba; vote → hlas / hlasovat; comment → komentář; pending → Čeká; approved → Schváleno; in progress → Probíhá; completed → Dokončeno; rejected → Zamítnuto; feature request → Požadavek na funkci; bug report → Hlášení chyby; improvement → Vylepšení; other → Jiné (plural set: Ostatní).
- **Strings changed:** 12.

| Key | Before | After |
|---|---|---|
| `accessibility.submit.hint` | Dvojitým klepnutím odešlete zpětnou vazbu | Poklepáním odešlete zpětnou vazbu |
| `accessibility.unvote.hint` | Dvojitým klepnutím odeberte svůj hlas | Poklepáním odeberete svůj hlas |
| `accessibility.viewDetails` | Dvojitým klepnutím zobrazíte podrobnosti | Poklepáním zobrazíte podrobnosti |
| `accessibility.vote.hint` | Dvojitým klepnutím hlasujte | Poklepáním zahlasujete |
| `accessibility.voteDialog.notify.hint` | Vyžaduje e-mailovou adresu. Pošle e-mail, když se změní stav tohoto návrhu. | Vyžaduje e-mailovou adresu. Pošle e-mail, když se změní stav této zpětné vazby. |
| `error.conflict.message` | Konflikt - prostředek již existuje | Konflikt – prostředek již existuje |
| `feedback.form.email.footer` | Nepovinné - pro doplňující dotazy | Nepovinné – pro doplňující dotazy |
| `feedback.submission.disabled.message` | Odesílání zpětné vazby není k dispozici. Stále můžete hlasovat pro existující návrhy. | Odesílání zpětné vazby není k dispozici. Stále můžete hlasovat pro existující zpětnou vazbu. |
| `translation.targetPickerLabel` | Přeložit do | Jazyk překladu |
| `vote.dialog.email.footer` | Zadejte svůj e-mail a budete dostávat informace o změnách stavu tohoto návrhu. | Zadejte svůj e-mail a budete dostávat informace o změnách stavu této zpětné vazby. |
| `vote.dialog.notify.description` | Dostanete e-mail, když bude tento návrh schválen, začne se na něm pracovat nebo bude dokončen. | Dostanete e-mail, když bude tato zpětná vazba schválena, začne se na ní pracovat nebo bude dokončena. |
| `vote.dialog.title` | Hlasovat pro tento návrh | Hlasovat pro tuto zpětnou vazbu |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* 'request' (filter.empty.*) is rendered 'návrh', while the category 'Feature Request' is 'Požadavek na funkci'; acceptable since they are different concepts, but a native reviewer may prefer one word.
- *Opus:* Plural 'many' forms (komentáře, hlasu) are the genitive-singular forms for fractional numbers; never hit by integer %lld but correct.
- *Opus:* translation.translatedFrom / accessibility.translation.translatedFromTo use 'z jazyka: %@' / 'z jazyka %1$@' to avoid declining language names; fine but slightly stiff.
- *Opus:* comment.author.admin 'Administrátor' is long for a byline; 'Správce' (Apple's Czech term) or 'Admin' would be shorter. Not changed.
- *Fable:* No entries are in state 'translated'; all 150 were reviewed as drafts.
- *Fable:* Feedback as a single item is rendered 'návrh' in vote.dialog.* / accessibility.voteDialog.notify.hint / feedback.submission.disabled.message, while everything else uses 'zpětná vazba'. 'requests' in filter.empty.* is also 'návrhy', whereas the category is 'Požadavek na funkci'. Left as is: 'zpětná vazba' is uncountable in Czech and 'Hlasovat pro tuto zpětnou vazbu' reads badly, but 'návrh' fits a bug report poorly; 'příspěvek' (already used in moderation.blockThanks) would be a neutral single term if strict one-term consistency is wanted.
- *Fable:* VoiceOver hints changed from 'Dvojitým klepnutím' to 'Poklepáním', which is the term Apple's Czech VoiceOver uses as far as I recall; not verified against a device. The originals were understandable, so reject these four changes if a native check disagrees.
- *Fable:* status.pending 'Čeká' is short and fits a chip, but is a bare verb; 'Čeká na schválení' is clearer if the chip has room.
- *Fable:* 'Clear' is 'Vymazat' in search.clearButton but 'Zrušit' in filter.clearFilters / filter.summary.clear / accessibility.filter.clearAction; filter.summary.clear 'Zrušit' equals button.cancel. Natural Czech in both places, left unchanged.
- *Fable:* comment.author.admin 'Administrátor' is long for a byline; Apple's own term is 'Správce'. Left unchanged.
- *Fable:* plural 'many' forms (%lld komentáře, %lld hlasu) are the genitive singular used for fractions, which is correct for Czech CLDR 'many'.
- *Fable:* error.feedbackLimit.message uses the anglicism 'upgrade'; acceptable in Czech software UI ('přechod na vyšší tarif' is the purist alternative, longer).

### Danish (`da`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → feedback; vote → stemme / Stem; comment → kommentar; pending → Afventer; approved → Godkendt; in progress → I gang; completed → Fuldført; rejected → Afvist; feature request → Funktionsønske; bug report → Fejlrapport; improvement → Forbedring; other → Andet.
- **Strings changed:** 16.

| Key | Before | After |
|---|---|---|
| `accessibility.mailingList.marketing.hint` | Tilmelder denne e-mailadresse produktnyheder og markedsføringsmails. | Tilmelder denne e-mailadresse til produktnyheder og marketingmails. |
| `accessibility.mailingList.operational.hint` | Tilmelder denne e-mailadresse service- og kontomails. | Tilmelder denne e-mailadresse til service- og kontomails. |
| `accessibility.submit.hint` | Tryk to gange for at sende feedback | Dobbelttryk for at sende feedback |
| `accessibility.unvote.hint` | Tryk to gange for at fjerne din stemme | Dobbelttryk for at fjerne din stemme |
| `accessibility.viewDetails` | Tryk to gange for at se detaljer | Dobbelttryk for at se detaljer |
| `accessibility.vote.hint` | Tryk to gange for at stemme | Dobbelttryk for at stemme |
| `comment.copy` | Kopiér | Kopier |
| `filter.empty.description` | Ingen forespørgsler matcher de valgte filtre. | Ingen feedback matcher de valgte filtre. |
| `filter.empty.title` | Ingen matchende forespørgsler | Ingen matchende feedback |
| `mailingList.operational` | Driftsmails (statusopdateringer, konto) | Servicemails (statusopdateringer, konto) |
| `menu.sortBy` | Sortér efter | Sorter efter |
| `moderation.contactPrompt` | Anmeld anstødeligt indhold ved at kontakte | Rapporter anstødeligt indhold ved at kontakte |
| `moderation.report` | Rapportér | Rapporter |
| `moderation.reportThanks` | Tak. Vi gennemgår denne anmeldelse. | Tak. Vi gennemgår denne rapport. |
| `toolbar.sort` | Sortér | Sorter |
| `toolbar.sortAndFilter` | Sortér og filtrer | Sorter og filtrer |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* All 150 entries are needs_review; no translated entries to audit.
- *Opus:* Imperative accent use is mixed (Sortér, Kopiér, Rapportér vs Opdater, Annuller, Filtrer, Bloker); both spellings are valid Danish, left as is.
- *Opus:* moderation.objectionable uses 'anstødelige sprog' — acceptable ('grimt sprog' idiom), 'sprogbrug' would be an alternative.
- *Opus:* error.measureNotAvailable 'måling' for metric is acceptable; 'metrik' would be more technical.
- *Opus:* Requests are rendered as 'feedback' rather than a separate request/suggestion noun; 'anmodning' is reserved for HTTP requests in errors.
- *Fable:* All 150 entries are needs_review; no previously approved terms to align to.
- *Fable:* filter.empty.*: English says 'requests'; Danish has no good short generic noun ('forespørgsler' = inquiries, 'anmodninger' is already used for HTTP requests in error.rateLimited/badRequest, 'ønsker' excludes bug reports), so I used the catalog's item term 'feedback'. If a distinct word is wanted, 'ønsker' is the closest to 'Funktionsønske'.
- *Fable:* Report term: chose 'Rapporter/rapport' (Apple's own verb in Messages/App Store). 'Anmeld/anmeldelse' is equally idiomatic Danish for content reports; the point is to use one of them throughout.
- *Fable:* accessibility.mailingList.marketing.hint uses 'markedsføringsmails' while the visible toggle says 'Marketingmails ... kampagner'; minor inconsistency left as is (meaning correct). 'Tilmelder denne e-mailadresse produktnyheder ...' is grammatical but slightly stiff.
- *Fable:* Submit is rendered 'Send' (button, title, hints) but 'Indsendt %@' / 'Indsendelse deaktiveret' for the noun/participle forms; acceptable and natural, left unchanged.
- *Fable:* feedback.form.email.footer and error.conflict.message keep the English spaced hyphen ' - '; Danish typography would prefer ' – ', not changed.
- *Fable:* status.completed 'Fuldført' kept; 'Færdig' would be shorter on a status chip if space is tight.
- *Fable:* filter.summary.join verified identical to English including U+00A0.

### Greek (`el`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → σχόλια χρηστών (one feedback item: αίτημα; own feedback in submit form: τα σχόλιά σας); vote → ψήφος / Ψηφίστε; comment → σχόλιο; pending → Σε αναμονή; approved → Εγκρίθηκε; in progress → Σε εξέλιξη; completed → Ολοκληρώθηκε; rejected → Απορρίφθηκε; feature request → Αίτημα λειτουργίας; bug report → Αναφορά σφάλματος; improvement → Βελτίωση; other → Άλλο / Άλλα.
- **Strings changed:** 14.

| Key | Before | After |
|---|---|---|
| `accessibility.filter.clearAction` | Καθαρισμός φίλτρων | Απαλοιφή φίλτρων |
| `accessibility.voteDialog.notify.hint` | Απαιτεί διεύθυνση email. Στέλνει email όταν αλλάζει η κατάσταση αυτού του σχολίου. | Απαιτεί διεύθυνση email. Στέλνει email όταν αλλάζει η κατάσταση αυτού του αιτήματος. |
| `button.vote` | Ψηφοφορία | Ψηφίστε |
| `error.loadFailed.title` | Δεν ήταν δυνατή η φόρτωση των σχολίων | Δεν ήταν δυνατή η φόρτωση των σχολίων χρηστών |
| `feedback.submission.disabled.message` | Η υποβολή σχολίων δεν είναι διαθέσιμη. Μπορείτε ακόμη να ψηφίσετε υπάρχοντα σχόλια χρηστών. | Η υποβολή σχολίων δεν είναι διαθέσιμη. Μπορείτε ακόμη να ψηφίσετε υπάρχοντα αιτήματα. |
| `filter.clearFilters` | Καθαρισμός φίλτρων | Απαλοιφή φίλτρων |
| `filter.summary.clear` | Καθαρισμός | Απαλοιφή |
| `search.clearButton` | Καθαρισμός αναζήτησης | Απαλοιφή αναζήτησης |
| `search.empty.description` | Κανένα σχόλιο χρήστη δεν ταιριάζει με την αναζήτησή σας. | Κανένα αίτημα δεν ταιριάζει με την αναζήτησή σας. |
| `toolbar.share` | Κοινή χρήση | Κοινοποίηση |
| `vote.dialog.email.footer` | Δώστε το email σας για να λαμβάνετε ενημερώσεις κατάστασης για αυτό το σχόλιο. | Δώστε το email σας για να λαμβάνετε ενημερώσεις κατάστασης για αυτό το αίτημα. |
| `vote.dialog.notify.description` | Λάβετε email όταν αυτό το σχόλιο εγκριθεί, τεθεί σε εξέλιξη ή ολοκληρωθεί. | Λάβετε email όταν αυτό το αίτημα εγκριθεί, τεθεί σε εξέλιξη ή ολοκληρωθεί. |
| `vote.dialog.submit` | Ψηφοφορία | Ψηφίστε |
| `vote.dialog.title` | Ψηφίστε αυτό το σχόλιο | Ψηφίστε αυτό το αίτημα |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Core collision: 'feedback' and 'comment' both use σχόλιο/σχόλια. Kept 'σχόλια χρηστών' for feedback as a mass noun (list title, empty, search, loading) and 'σχόλια' only where possessive ('τα σχόλιά σας', 'Υποβολή σχολίων', matching Apple's 'Αποστολή σχολίων'); a single feedback item is now 'αίτημα', consistent with filter.empty ('No Matching Requests'). A native reviewer may prefer a dedicated noun (e.g. 'καταχώριση') for the item.
- *Opus:* moderation.blockUser 'Αποκλεισμός χρήστη' / blockThanks 'έχει αποκλειστεί': iOS Greek Phone uses 'Φραγή' ('Φραγή αυτού του καλούντος') for Block, but also 'Αποκλεισμένες επαφές'; left as is, verify against current iOS Greek.
- *Opus:* accessibility.notVoted 'Δεν ψηφίσατε' is past tense ('you did not vote'); 'Δεν έχετε ψηφίσει' would describe the state better. Not changed (minor).
- *Opus:* accessibility.form.required 'Απαιτείται' vs submit.disabled.hint 'υποχρεωτικά πεδία': 'Υποχρεωτικό' would pair better with 'Προαιρετικό'. Not changed.
- *Opus:* No entries were in 'translated' state; all 150 were needs_review.
- *Fable:* Structural problem: Greek platform usage (Apple «Βοηθός σχολίων», Google «Αποστολή σχολίων») renders 'feedback' as «σχόλια», the same word as 'comments'. The draft disambiguates the board as «Σχόλια χρηστών» vs comments «Σχόλια»; I kept that and moved the countable item to «αίτημα» (already used in filter.empty.*). The only fully unambiguous single term would be «ανατροφοδότηση», which is long and stiff for buttons/titles — a product decision if strict one-term-per-concept is wanted.
- *Fable:* Left as is but still ambiguous with comments: feedback.submit.title / accessibility.submitting «Υποβολή σχολίων», accessibility.submit.hint, feedback.form.* «τα σχόλιά σας», error.invalidApiKey.message «σύστημα σχολίων». Acceptable in context (the submit form), and comment posting uses «Δημοσίευση/Προσθήκη σχολίου».
- *Fable:* feedback.list.empty.description / feedback.detail.comments.empty.description use generic masculine «Γίνετε ο πρώτος που θα μοιραστεί τις σκέψεις του». Grammatical and conventional; a gender-neutral option is «Μοιραστείτε πρώτοι τις σκέψεις σας». Not changed (taste).
- *Fable:* button.voted / accessibility.voted «Ψηφίσατε» (you voted) kept; pairs acceptably with «Ψήφος». If a verb pair is preferred: «Ψηφίστε» / «Ψηφίσατε».
- *Fable:* error.tierUpgradeRequired.message uses «συνδρομητικό πρόγραμμα» (subscription plan) for 'paid plan'; literal would be «πρόγραμμα επί πληρωμή». Kept as natural equivalent.
- *Fable:* error.retryButton «Δοκιμάστε ξανά» kept; Apple's Greek UI uses both this and the noun form «Δοκιμή ξανά» — not verified against a specific iOS build.
- *Fable:* toolbar.share «Κοινή χρήση» matches the iOS Greek share-sheet term. No `translated` entries exist in this locale (all 150 are needs_review), so nothing to report there.

### Spanish (US) (`es-US`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → sugerencia / sugerencias; vote → voto / votar; comment → comentario; pending → Pendiente; approved → Aprobado; in progress → En curso; completed → Completado; rejected → Rechazado; feature request → Solicitud de función; bug report → Informe de error; improvement → Mejora; other → Otro.
- **Strings changed:** 5.

| Key | Before | After |
|---|---|---|
| `category.bugReport` | Informe de error | Reporte de error |
| `category.plural.bugReport` | Informes de errores | Reportes de errores |
| `moderation.contactPrompt` | Para denunciar contenido inapropiado, comunícate con | Para reportar contenido inapropiado, comunícate con |
| `moderation.report` | Denunciar | Reportar |
| `moderation.reportThanks` | Gracias. Revisaremos esta denuncia. | Gracias. Revisaremos este reporte. |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Largest issue: the draft used 'comentarios' for both feedback items and comments, so 'No feedback yet'/'No comments yet' and 'Loading feedback'/'Loading comments' were identical, 'Votar por este comentario' read as voting on a comment, and the list title equalled the 'Comments' sort option. Feedback is now 'sugerencia(s)'. 'Sugerencia' fits bug reports less well. 'Opinión' was considered and rejected because 'votar por esta opinión' is unnatural. The same collision exists in the es and es-419 catalog columns and should get the same decision.
- *Opus:* 'Enviar comentarios' is Apple's own wording for a generic 'Send Feedback' menu item. It was dropped here only because this product also has comments; if a different feedback term is chosen, apply it to all 21 keys listed in changes.
- *Opus:* category.bugReport 'Informe de error' was left as is. With 'Reportar' chosen for moderation, 'Reporte de error' / 'Reportes de errores' would be the more Latin American form. This is an open product choice.
- *Opus:* filter.empty.* uses 'solicitudes' for EN 'requests'. This is correct against the English, but it is a second noun for the same items. Consider 'sugerencias' there too if the English is meant to be the same concept.
- *Opus:* error.retryButton 'Reintentar' is acceptable; Apple's es-MX UI often uses 'Reintentar' or 'Volver a intentar'. Left unchanged.
- *Opus:* No entry is in the translated state, so the input contains no approved terms to align to.
- *Fable:* No entry in es-US is in state `translated`; all 150 are needs_review, so there was no approved term base inside this locale. Placeholders, plural categories (one/other), TestFlight and the U+00A0 in filter.summary.join were all checked and are correct.
- *Fable:* Term collision left as is: «comentarios» is used for both feedback and comments (Apple's own term for Feedback, and the approved es catalog does the same). Consequence: feedback.list.empty == feedback.detail.comments.empty («Aún no hay comentarios»), accessibility.loading.feedback == accessibility.loading.comments («Cargando comentarios»), and sort.comments «Comentarios» equals the list title, so the sort option reads ambiguously on a screen titled Comentarios. If the owner wants to separate them, the clean option is feedback → «sugerencias» catalog-wide (about 25 keys); I did not do it because it is a product-term decision, not an error.
- *Fable:* status.inProgress «En curso» is correct and consistent with vote.dialog.notify.description, but the approved es catalog uses «En progreso»; pick one if the Spanish variants should match.
- *Fable:* filter.empty.title «No hay solicitudes que coincidan» is about 50% longer than the English; fits an empty-state title, but «Sin solicitudes coincidentes» is a shorter option if it truncates.
- *Fable:* error.feedbackLimit.message: «mejorar el plan» for upgrade is understandable; «actualizar el plan» is the more common wording. Left unchanged.
- *Fable:* moderation.reason.hate «Odio» is a literal single word; «Incitación al odio» is the usual report-reason wording but longer. Left unchanged.
- *Fable:* translation.translatedFrom «Traducido del %@» assumes a masculine, lowercase language name (alemán, chino simplificado), which is what Locale.localizedString returns in Spanish; correct under that assumption.

### Estonian (`et`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → tagasiside; vote → hääl / hääleta; comment → kommentaar; pending → Ootel; approved → Kinnitatud; in progress → Töös; completed → Valmis; rejected → Tagasi lükatud; feature request → Funktsioonisoov; bug report → Veateade; improvement → Täiustus; other → Muu.
- **Strings changed:** 6.

| Key | Before | After |
|---|---|---|
| `accessibility.translation.translatedFromTo` | Tõlgitud keelest %1$@ keelde %2$@ | Tõlgitud %1$@ keelest %2$@ keelde |
| `error.feedbackLimit.message` | See projekt on jõudnud tagasiside limiidini. Täiendamiseks võta ühendust projekti omanikuga. | See projekt on jõudnud tagasiside limiidini. Paketi uuendamiseks võta ühendust projekti omanikuga. |
| `filter.empty.description` | Valitud filtritele ei vasta ükski taotlus. | Valitud filtritele ei vasta ükski soov. |
| `filter.empty.title` | Sobivaid taotlusi pole | Sobivaid soove pole |
| `moderation.reason.hate` | Vihkamine | Vaenukõne |
| `moderation.reason.spam` | Spam | Rämpspost |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* filter.empty.title / filter.empty.description use 'taotlus' for 'request'; it is bureaucratic (application/petition) and odd for bug reports, but it is consistent between the two keys so left as is. 'soov' or 'tagasiside' would be alternatives if the team prefers.
- *Opus:* Register is informal (sina/imperative 'Proovi uuesti', 'Lisa', 'Sul pole'), consistent throughout; iOS has no Estonian system UI to align to.
- *Opus:* comment.author.admin 'Administraator' is much longer than 'Admin' as a byline; acceptable, but 'Admin' is also common Estonian usage if space is tight.
- *Opus:* No translated-state entries in this locale; all 150 were needs_review.
- *Fable:* All 150 entries are needs_review; no translated entries to anchor terms, so the draft's own terms were taken as the baseline.
- *Fable:* Register: informal singular (sina) throughout, which matches Apple's Estonian UI (Tühista, Proovi uuesti, Sisesta).
- *Fable:* status.approved "Kinnitatud" literally means 'confirmed'; "Heaks kiidetud" is the exact 'approved' but is longer for a status chip. Kept; it is consistent with "kinnitatakse" in vote.dialog.notify.description.
- *Fable:* status.completed "Valmis" equals Apple's Done button label in Estonian; fine as a status chip, no conflict in this catalog.
- *Fable:* filter.empty.*: alternative to "soov" is reusing "tagasiside" ("Valitud filtritele ei vasta ükski tagasiside"), which would mirror search.empty.description; "soov" keeps the English 'request' distinction.
- *Fable:* accessibility.translation.translatedFromTo assumes %1$@/%2$@ are Estonian language display names (saksa, eesti); names with parentheses such as "hiina (lihtsustatud)" will read slightly awkwardly. translation.translatedFrom keeps the robust colon form "Tõlgitud keelest: %@".
- *Fable:* comment.author.admin "Administraator" is long for a byline next to Mina/Meeskond/Kasutaja; "Admin" is common colloquially if space is tight.
- *Fable:* moderation.reason.hate "Vihkamine" is acceptable; "Vihakõne" (hate speech) is the more usual moderation term in Estonian if the meaning may be narrowed.
- *Fable:* feedback.form.email.footer and error.conflict.message use a spaced hyphen like the English; Estonian typography prefers an en dash (–). Not changed.
- *Fable:* vote.dialog.email.placeholder "sinu@email.ee" uses a real-looking domain; "nimi@näide.ee" style is an option. Not changed.

### Basque (`eu`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → iritzia (pl. iritziak); vote → botoa / bozkatu; comment → iruzkina; pending → Zain; approved → Onartua; in progress → Abian; completed → Osatua; rejected → Baztertua; feature request → Eginbide-eskaera; bug report → Akats-txostena; improvement → Hobekuntza; other → Bestelakoa.
- **Strings changed:** 6.

| Key | Before | After |
|---|---|---|
| `accessibility.mailingList.marketing.hint` | Helbide elektroniko hau produktu-berrietara eta mezu promozionaletara harpidetzen du. | Helbide elektroniko hau produktuaren albisteetara eta promozio-mezuetara harpidetzen du. |
| `feedback.detail.comments.empty.description` | Izan zure iritzia partekatzen lehena. | Izan zaitez lehena zure iritzia partekatzen. |
| `feedback.form.title.placeholder` | Zure iritziaren laburpen laburra | Zure iritziaren laburpena |
| `feedback.list.empty.description` | Izan zure iritzia partekatzen lehena! | Izan zaitez lehena zure iritzia partekatzen! |
| `moderation.blockThanks` | Pertsona hau blokeatuta dago. Bere argitalpenak eta iruzkinak ezkutatuta daude zuretzat. | Pertsona hau blokeatuta dago. Haren argitalpenak eta iruzkinak ezkutatuta daude zuretzat. |
| `translation.targetPickerLabel` | Itzuli hona | Itzulpen-hizkuntza |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Register: Basque UI uses 'zu' (standard/polite) with infinitive-form imperatives (Gehitu, Bidali); no hika anywhere, consistent.
- *Opus:* 'iritzia' (opinion) is used for 'feedback' throughout; it fits a board of requests and bug reports acceptably, and is consistent. 'eskaera' is used for 'request' (filter.empty.*, Eginbide-eskaera), also consistent.
- *Opus:* translation.translatedFrom / accessibility.translation.translatedFromTo use 'Jatorrizko hizkuntza: %@' instead of a sentence: Basque would need an ablative suffix (-tik) on the placeholder, which cannot be attached, so the label form is the right workaround even though the VoiceOver key invites inflection.
- *Opus:* error.ok 'Ados': unsure whether Apple's Basque UI uses 'Ados' or keeps 'OK'; left as is.
- *Opus:* comment.author.admin 'Administratzailea' is much longer than 'Admin' for a comment byline; standard term, but check it fits. 'Admin' is sometimes used colloquially.
- *Opus:* feedback.form.title.placeholder 'laburpen laburra' is slightly tautological (mirrors English 'brief summary'); 'Zure iritziaren laburpena' would be tighter. Left as is.
- *Opus:* Plurals: Basque numeral + bare noun ('%lld iruzkin', '%lld boto') is correct for both one and other.
- *Opus:* filter.summary.join keeps the U+00A0 before '·'.
- *Fable:* Apple ships no Basque system UI, so platform terms follow the established Basque localisation conventions (Microsoft/GNOME/Librezale): Utzi = Cancel, Ados = OK, Partekatu, Kopiatu, Saiatu berriro, Salatu, Blokeatu. Register is the standard 'zu' address throughout (reported as formal; Basque has no separate polite form in UI).
- *Fable:* No entry in this locale is in state 'translated'; all 150 are needs_review, so there was no approved term base to align to.
- *Fable:* Plurals: both forms are '%lld iruzkin' / '%lld boto'. This matches CLDR's eu patterns and common software practice, but strict Euskaltzaindia style writes the singular with the numeral after the noun ('iruzkin 1', 'boto 1'). Left as is; a native reviewer may prefer one = 'iruzkin %lld'.
- *Fable:* translation.targetPickerLabel 'Itzuli hona' is understandable but slightly odd as a picker label; 'Xede-hizkuntza' (target language) is a safer noun-phrase alternative. Not changed.
- *Fable:* translation.translatedFrom / accessibility.translation.translatedFromTo are rephrased as 'Jatorrizko hizkuntza: %@' (source language: X) rather than a literal 'translated from'. Approved deliberately: it avoids having to decline the inserted language name (-tik / -ra).
- *Fable:* vote.dialog.email.placeholder is localised as 'zure@posta.eus' (English 'your@email.com'). Fine as an example address; revert to the English if placeholders must be identical across locales.
- *Fable:* status.completed 'Osatua' is acceptable; 'Amaituta' / 'Eginda' are common alternatives for a done status. Status chips consistently use the -a participle (Onartua, Osatua, Baztertua) while button.voted uses -ta (Bozkatuta); both are correct, different contexts.
- *Fable:* error.feedbackLimit.message renders 'to upgrade' as 'plana hobetzeko' (to improve the plan) — adds the word 'plan' but is the natural Basque wording.
- *Fable:* feedback.form.email / vote.dialog.email.header 'Helbide elektronikoa (aukerakoa)' is about twice the English length; 'Posta elektronikoa (aukerakoa)' is no shorter, 'E-posta (aukerakoa)' is the short option if the form header truncates.

### Finnish (`fi`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → palaute; vote → ääni / äänestää; comment → kommentti; pending → Odottaa; approved → Hyväksytty; in progress → Työn alla; completed → Valmis; rejected → Hylätty; feature request → Ominaisuuspyyntö; bug report → Virheraportti; improvement → Parannus; other → Muu.
- **Strings changed:** 4.

| Key | Before | After |
|---|---|---|
| `accessibility.filter.filteredBy` | Suodatin: %@ | Suodatettu: %@ |
| `filter.summary.filteredBy` | Suodatin: %@ | Suodatettu: %@ |
| `moderation.reason.hate` | Viha | Vihapuhe |
| `vote.dialog.notify.toggle` | Ilmoita tilan muutoksista | Ilmoita minulle tilan muutoksista |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* accessibility.translation.translatedFromTo 'Käännetty kielestä %1$@ kielelle %2$@' puts nominative language names after case-marked 'kielestä/kielelle' (e.g. 'kielestä saksa'). This is the usual Finnish placeholder workaround and is understandable when spoken, but not strictly grammatical; a fully inflected form is impossible with uninflected placeholders. Left as is.
- *Opus:* translation.translatedFrom uses 'Käännetty kielestä: %@' with a colon, the accepted workaround for the nominative language name. Fine.
- *Opus:* button.cancel 'Kumoa' matches Apple's Finnish Cancel; error.ok 'OK' and error.retryButton 'Yritä uudelleen' match iOS.
- *Opus:* Register is informal (sinä), consistent with Apple's Finnish UI; all drafts use it consistently.
- *Opus:* accessibility.voting.closed 'Äänestys on päättynyt' (ended) vs 'suljettu' (closed): both acceptable; kept.
- *Opus:* No 'translated' entries exist for fi; all 150 were needs_review.
- *Fable:* No entries are in state 'translated'; all 150 were reviewed as drafts.
- *Fable:* button.cancel = "Kumoa" is correct: Apple's Finnish UI uses Kumoa for Cancel (Peru is Undo). Do not change it to Peruuta.
- *Fable:* moderation.reason.spam = "Spam" left as is (understood in Finnish); "Roskaposti" is Apple's term but means junk mail specifically, which fits a feedback post poorly. "Roskasisältö" would be an alternative.
- *Fable:* search.prompt "Hae palautetta" / search.clearButton "Tyhjennä haku": Apple's system search uses Etsi/Haku; "Hae" is equally natural and consistent within the catalog, kept.
- *Fable:* Category = "Luokka" used consistently (form, toolbar, filter, accessibility). "Kategoria" is what the App Store uses; either is fine, kept for consistency.
- *Fable:* mailingList.optIn "Tilaa postituslista" is acceptable; "Liity postituslistalle" is slightly more idiomatic. Not changed.
- *Fable:* feedback.form.email.footer and error.conflict.message use a spaced hyphen " - " mirroring the English; Finnish typography prefers an en dash " – ". Cosmetic, not changed.
- *Fable:* translation.translatedFrom / accessibility.translation.translatedFromTo use the "kielestä: %@" / "kielestä %1$@ kielelle %2$@" construction to avoid inflecting the inserted language name; grammatical as long as the language name arrives in nominative.
- *Fable:* filter.summary.filteredBy "Suodatin: %@" is a deliberate, good rephrase that avoids case inflection of the inserted names. filter.summary.join keeps the U+00A0 before the middle dot.
- *Fable:* vote.dialog.email.placeholder "sinun@sahkoposti.fi" is a localized sample address (not a real domain owner check); fine as a placeholder, but "nimi@esimerkki.fi" would be the more conventional sample.
- *Fable:* feedback.submission.disabled.title "Lähettäminen poistettu käytöstä" is ~1.6x the English; it is an alert title so it should fit, flagging for length only.

### French (Canada) (`fr-CA`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → rétroaction; vote → vote; comment → commentaire; pending → En attente; approved → Approuvé; in progress → En cours; completed → Terminé; rejected → Refusé; feature request → Demande de fonctionnalité; bug report → Signalement de bogue; improvement → Amélioration; other → Autre.
- **Strings changed:** 3.

| Key | Before | After |
|---|---|---|
| `accessibility.notVoted` | Aucun vote | Non voté |
| `button.voted` | Vote enregistré | Voté |
| `moderation.blockThanks` | Cette personne est bloquée. Ses publications et commentaires sont masquées pour vous. | Cette personne est bloquée. Ses publications et commentaires sont masqués pour vous. |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* feedback.detail.submitted 'Envoyé %@' is only correct if %@ is a relative date (e.g. 'il y a 2 jours'); if it is an absolute date it needs 'Envoyé le %@'. Comment is empty; verify the call site.
- *Opus:* accessibility.voted keeps 'Vote enregistré' (VoiceOver, length irrelevant); button.voted shortened to 'Voté'. Both are acceptable, but they now differ by design.
- *Opus:* accessibility.translation.translatedFromTo uses a 'Langue d’origine : X, traduit en : Y' construction to avoid the de/de l’ elision problem with a bare placeholder; acceptable, left as is.
- *Opus:* Lists of items use 'demande' (filter.empty.*) while the item is 'rétroaction' elsewhere; this mirrors the English ('requests' vs 'feedback'), so left unchanged.
- *Opus:* sort.newest/oldest 'Plus récents/Plus anciens' are masculine while the items (rétroaction, demande) are feminine; neutral enough for a sort label, left unchanged.
- *Opus:* No 'translated' entries exist in this locale; all 150 were needs_review.
- *Fable:* All 150 entries are needs_review; no translated entries to align to or report on.
- *Fable:* « rétroaction » is used as a mass noun throughout (la rétroaction, Chargement de la rétroaction, voter pour la rétroaction existante) but also as a countable item (Envoyer une rétroaction, cette rétroaction). Acceptable in Québec usage and internally coherent, so left as is; if a native reviewer prefers the countable plural, change together: feedback.submission.disabled.message, search.prompt, error.loadFailed.title, accessibility.loading.feedback, accessibility.refreshingFeedback.
- *Fable:* search.prompt « Rechercher dans la rétroaction » (30 chars) is long for a search field and may truncate on small iPhones; « Rechercher » alone would be the safe short form but drops 'Feedback'. Not changed.
- *Fable:* Status chips are masculine (Approuvé, Terminé, Refusé) and feedback.detail.submitted is « Envoyé %@ », while « rétroaction » is feminine (vote.dialog.notify.description correctly says approuvée/terminée). Masculine as neutral label form is standard for chips, so left; « Envoyée %@ » would be the strictly agreeing form.
- *Fable:* accessibility.voted keeps « Vote enregistré » (fine when spoken) while button.voted becomes « Voté »; align both to « Voté » if one wording is wanted.
- *Fable:* vote.dialog.email.placeholder « votre@courriel.com »: courriel.com may be a real domain; Apple's own placeholder style is « nom@exemple.com ». Left as it mirrors the English.
- *Fable:* Québec typography is respected (no space before ! and ?, space before colon, « courriel », « bogue », « pourriel », « infolettres », « communiquer avec »). filter.summary.join keeps U+00A0 before « · ».

### Irish (`ga`)

- **Register:** n/a (second review: n/a).
- **Terms:** feedback → aiseolas; vote → vóta / vótáil; comment → trácht (pl. tráchtanna); pending → Ar Feitheamh; approved → Ceadaithe; in progress → Ar Siúl; completed → Críochnaithe; rejected → Diúltaithe; feature request → Iarratas ar Ghné; bug report → Tuairisc ar Fhabht; improvement → Feabhsúchán; other → Eile.
- **Strings changed:** 11.

| Key | Before | After |
|---|---|---|
| `accessibility.translation.toggleHint` | Aistríonn sé idir an téacs aistrithe agus an bunleagan. | Athraíonn sé idir an téacs aistrithe agus an bunleagan. |
| `error.measureNotAvailable.message` | Níl an méadracht sin ar fáil le heochair API | Níl an mhéadracht sin ar fáil le heochair API |
| `error.rateLimited.message` | An iomarca iarratas. Bain triail eile as gan mhoill | An iomarca iarratas. Bain triail eile as i gceann tamaillín |
| `feedback.detail.comments.empty` | Níl aon tráchtanna ann fós | Níl aon trácht ann fós |
| `feedback.detail.comments.empty.description` | Bí ar an gcéad duine a roinnfidh do thuairim. | Bí ar an gcéad duine le do smaointe a roinnt. |
| `feedback.list.empty.description` | Bí ar an gcéad duine a roinnfidh do smaointe! | Bí ar an gcéad duine le do smaointe a roinnt! |
| `feedback.submission.disabled.message` | Níl seoladh aiseolais ar fáil. Is féidir leat vótáil ar aiseolas atá ann cheana fós. | Ní féidir aiseolas a sheoladh. Is féidir leat vótáil fós ar aiseolas atá ann cheana. |
| `feedback.submission.disabled.title` | Seoladh Díchumasaithe | Seoladh Aiseolais Díchumasaithe |
| `filter.all` | Gach Rud | Uile |
| `mailingList.marketing` | Ríomhphoist mhargaíochta (nuachtlitreacha, ardú céime) | Ríomhphoist mhargaíochta (nuachtlitreacha, cur chun cinn) |
| `moderation.blockThanks` | Tá an duine seo blocáilte. Tá a postálacha agus a tráchtanna i bhfolach ort. | Tá an duine seo blocáilte. Tá a bpostálacha agus a dtráchtanna i bhfolach ort. |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* No register distinction in Irish; all strings consistently address the user with singular 'tú' / singular imperatives. iOS/macOS ship no Irish UI, so platform terms follow Microsoft/téarma.ie usage (Cealaigh, Comhroinn, Athnuaigh, Cóipeáil, Bain triail eile as).
- *Opus:* Plural forms for 'trácht' follow number-mutation rules (2 & 3–6 lenited 'thrácht', 7–10 eclipsed 'dtrácht', other unmutated); 'vóta' has no mutable initial so all forms are identical — correct.
- *Opus:* filter.empty.title 'Gan Iarratais Mheaitseála' is a calque ('requests of matching'); left as is but a native reviewer may prefer a rephrase.
- *Opus:* error.measureNotAvailable uses 'méadracht' for 'metric'; téarma.ie may prefer 'méadrach' — unsure.
- *Opus:* accessibility.translation.translatedFromTo 'Aistrithe ó %1$@ go %2$@' cannot carry the lenition after 'ó' or the h-prefix after 'go' before vowel-initial language names (e.g. 'go hAraibis'); unavoidable with placeholders. translation.translatedFrom sidesteps this with a colon ('Aistrithe ó: %@'), which is acceptable.
- *Opus:* vote.dialog.title / submission message use 'vótáil ar' (vote on) rather than 'vótáil ar son' (vote for); acceptable, left as is.
- *Opus:* button.submit uses 'Seol' (Send) consistently; Microsoft Irish uses 'Cuir isteach' for Submit — consistent here, so left.
- *Fable:* Register: Irish has no formal/informal distinction; the catalog consistently uses the singular 'tú' imperative. Apple does not localise iOS/macOS into Irish, so platform terms follow tearma.ie / common Irish software usage (Cealaigh, Comhroinn, Cóipeáil, Athnuaigh, Scag, Sórtáil).
- *Fable:* 'Seol' / 'a sheoladh' is used for Submit throughout (short, fits buttons). 'Cuir isteach' is the other common choice; kept 'Seol' for consistency and length, but the noun 'seoladh' collides with 'address' (seoladh ríomhphoist) - fixed only where it was actually ambiguous.
- *Fable:* vote.dialog.title and related: 'vótáil ar' (vote on) is used for 'vote for'; 'vótáil ar son' is more literal but longer. Left as is, consistent across the catalog.
- *Fable:* vote.dialog.notify.toggle 'Cuir in iúl dom faoi athruithe stádais' is a common but anglicised pattern; 'Cuir athruithe stádais in iúl dom' is the more standard construction. Not changed (understandable, not wrong enough).
- *Fable:* filter.empty.title 'Gan Iarratais Mheaitseála' and the 'a mheaitseálann' descriptions use the loan 'meaitseáil'; acceptable in software Irish, though 'ag teacht le' (e.g. 'Níl aon aiseolas ag teacht le do chuardach') would be more native. Left as is.
- *Fable:* Plurals: comment counts use correct mutations (2-6 thrácht, 7-10 dtrácht, other trácht); 'vóta' takes no mutation, so all five forms are identical by design.
- *Fable:* translation.translatedFrom uses a colon ('Aistrithe ó: %@') to avoid the lenition 'ó' would trigger on the language name; the VoiceOver form 'Aistrithe ó %1$@ go %2$@' cannot avoid it and will read unmutated names (minor).
- *Fable:* 'objectionable' is rendered 'maslach' (offensive) in both moderation strings - consistent; 'míchuí' (inappropriate) would be a slightly broader alternative.
- *Fable:* vote.dialog.email.placeholder is localised to 'tusa@riomhphost.ie' - fine as a sample address, flagging only in case the project wants the placeholder left untranslated.
- *Fable:* No entries are in state 'translated' for this locale, so there were no approved terms to align to.

### Galician (`gl`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → opinión / opinións; vote → voto / votar; comment → comentario; pending → Pendente; approved → Aprobada; in progress → En curso; completed → Completada; rejected → Rexeitada; feature request → Solicitude de función; bug report → Informe de erro; improvement → Mellora; other → Outra.
- **Strings changed:** 1.

| Key | Before | After |
|---|---|---|
| `feedback.detail.submitted` | Enviado %@ | Enviada %@ |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Every entry is needs_review; no translated entry fixes terms, so the glossary above is set by the drafts, which are already consistent (opinión for feedback, solicitude for request, informal ti throughout).
- *Opus:* Apple ships no Galician iOS/macOS UI, so register follows common Galician software practice (informal ti, 'Toca dúas veces').
- *Opus:* filter.all 'Todo' is fine as a generic 'All'; if it is only ever used for the status list, 'Todos' would agree with 'estados'. Left as is.
- *Opus:* error.feedbackLimit.message 'para mellorar o plan' is understandable for 'upgrade'; 'para cambiar a un plan superior' would be more precise. Left as is.
- *Opus:* accessibility.mailingList.marketing.hint 'novidades de produtos' could be 'novidades do produto' (one product); minor, left as is.
- *Opus:* translation.translatedFrom 'Traducido do %@' assumes a masculine language name, which holds in Galician (o alemán, o francés).
- *Fable:* Apple ships no Galician localization of iOS/macOS, so there is no first-party term list to match; platform terms (Cancelar, Compartir, Copiar, Buscar, Borrar, Tentar de novo, Denunciar, Bloquear) follow standard Galician software usage (and mirror Apple's es/pt choices). «OK» kept as is; «Aceptar» is the common alternative.
- *Fable:* Register is informal «ti» throughout (Engade, Contacta, Téntao, Toca), consistent.
- *Fable:* feedback = «opinión/opinións» consistently; request = «solicitude» in the filter empty states. Acceptable; «suxestións» would be an alternative for the board title but no change needed.
- *Fable:* filter.all «Todo»: no developer comment. If it labels a filter chip over feedback items or categories, «Todas» would agree better; left as is for lack of context.
- *Fable:* button.voted / accessibility.voted «Votado»: read as a neutral state («[xa] votado»); «Votada» would agree with «opinión» but is not clearly better.
- *Fable:* vote.dialog.title «Votar esta opinión» and «votar as opinións existentes»: «votar por …» is slightly more idiomatic; not changed (taste).
- *Fable:* category.plural.* «Solicitudes de funcións» / «Informes de erros»: «Solicitudes de función» / «Informes de erro» would be equally valid and a little shorter; not changed.
- *Fable:* filter.empty.title «Non hai solicitudes coincidentes» (32 chars vs 20) and error.loadFailed.title «Non se puideron cargar as opinións» are the longest titles; fine for empty-state titles, which wrap.
- *Fable:* vote.dialog.email.placeholder localized as «o.teu@correo.gal» — fine as a sample address, flagging only that it differs from the English literal.
- *Fable:* comment.author.admin «Administrador» is masculine-generic and longer than «Admin»; «Admin» is an acceptable short byline if space is tight.

### Croatian (`hr`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → povratne informacije (countable item: prijedlog); vote → glas / glasati; comment → komentar; pending → Na čekanju; approved → Odobreno; in progress → U tijeku; completed → Dovršeno; rejected → Odbijeno; feature request → Zahtjev za značajku; bug report → Prijava pogreške; improvement → Poboljšanje; other → Ostalo.
- **Strings changed:** 11.

| Key | Before | After |
|---|---|---|
| `accessibility.voteDialog.notify.hint` | Zahtijeva e-adresu. Šalje e-poruku kada se status ovog prijedloga promijeni. | Zahtijeva e-adresu. Šalje e-poruku kada se status ove povratne informacije promijeni. |
| `error.rateLimited.message` | Previše zahtjeva. Pokušajte ponovno uskoro | Previše zahtjeva. Pokušajte ponovno za nekoliko trenutaka |
| `feedback.submission.disabled.message` | Slanje povratnih informacija nije dostupno. I dalje možete glasati za postojeće prijedloge. | Slanje povratnih informacija nije dostupno. I dalje možete glasati za postojeće povratne informacije. |
| `filter.empty.description` | Nijedan prijedlog ne odgovara odabranim filtrima. | Nijedan zahtjev ne odgovara odabranim filtrima. |
| `filter.empty.title` | Nema odgovarajućih prijedloga | Nema odgovarajućih zahtjeva |
| `menu.sortBy` | Sortiraj po | Razvrstaj po |
| `toolbar.sort` | Sortiraj | Razvrstaj |
| `toolbar.sortAndFilter` | Sortiranje i filtri | Razvrstavanje i filtri |
| `vote.dialog.email.footer` | Unesite e-adresu kako biste primali obavijesti o statusu ovog prijedloga. | Unesite e-adresu kako biste primali obavijesti o statusu ove povratne informacije. |
| `vote.dialog.notify.description` | Primite e-poruku kada je ovaj prijedlog odobren, u tijeku ili dovršen. | Primite e-poruku kada ova povratna informacija bude odobrena, u tijeku ili dovršena. |
| `vote.dialog.title` | Glasajte za ovaj prijedlog | Glasajte za ovu povratnu informaciju |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Feedback concept is split by design: mass noun 'povratne informacije' for the feature/list (title, submit, loading), countable 'prijedlog' for a single item (vote dialog, filters, search). 'Prijedlog' (suggestion) fits bug reports less well; 'stavka'/'unos' would be neutral alternatives if Ben prefers.
- *Opus:* accessibility.translation.translatedFromTo 'Prevedeno s jezika %1$@ na jezik %2$@': language names arrive in nominative (e.g. 'njemački'), so 's jezika njemački' is not fully grammatical; no placeholder-only form can inflect them. Accepted as the least-bad sentence.
- *Opus:* Visible filter.summary.filteredBy is 'Filtar: %@' while the spoken accessibility.filter.filteredBy is 'Filtrirano: %@'; both correct, could be unified to 'Filtrirano: %@'.
- *Opus:* Long but wrapping strings: error.loadFailed.title ('Učitavanje povratnih informacija nije uspjelo', 2x English) and mailingList.optIn ('Pretplati se na popis za slanje e-pošte'); left as is, 'Učitavanje nije uspjelo' would be a shorter option for the title.
- *Opus:* Email terminology: field labels use 'E-pošta', body text 'e-adresa'/'e-poruka' — standard Croatian; Apple hr UI uses 'e-mail' in places, unverified.
- *Fable:* Register: formal 'vi' in sentences and hints (Budite, Dodirnite, Pokušajte), 2nd-person singular imperative on buttons/menu actions (Odustani, Pošalji, Dijeli, Prijavi) - this is Apple's own Croatian convention, so the mix is intended.
- *Fable:* All 150 entries are needs_review; there were no translated entries to anchor terms on.
- *Fable:* Feedback item: the drafts mixed 'povratna informacija' (search.empty.description, list, form) with 'prijedlog' (vote dialog, submission-disabled message). Aligned to 'povratna informacija' because a bug report is not a 'prijedlog'. Cost: vote.dialog.title grows to 36 chars. If the owner prefers 'prijedlog' as the item noun everywhere, the opposite alignment is also defensible, but then search.empty.description must change too.
- *Fable:* Sort: changed Sortiraj -> Razvrstaj on my recollection of Apple's hr localisation (Finder 'Razvrstaj po'); medium confidence, worth verifying against a device set to Croatian. 'Sortiraj' is correct Croatian and understood.
- *Fable:* Email family: catalog consistently uses e-pošta / e-adresa / e-poruka (standard Croatian). Apple's hr UI tends to say 'e-mail' / 'e-mail adresa'. Left as is; consistent and correct.
- *Fable:* Length: error.loadFailed.title 'Učitavanje povratnih informacija nije uspjelo' (45 chars vs 23) and feedback.submit.title 'Pošalji povratne informacije' (28 chars, inline nav title between Odustani and Pošalji buttons) may wrap/truncate on iPhone; shorter options would be 'Učitavanje nije uspjelo' and 'Nova povratna informacija'/'Slanje', but each drops or shifts meaning, so not changed.
- *Fable:* Length: mailingList.optIn 'Pretplati se na popis za slanje e-pošte' (39 vs 25 chars); 'Pretplati se na mailing listu' is shorter but colloquial. Left.
- *Fable:* vote.dialog.email.placeholder 'vas@email.hr' localises the domain to .hr; harmless, but 'vas@email.com' would mirror the source more closely.
- *Fable:* translation.translatedFrom / accessibility.translation.translatedFromTo use 's jezika: %@' / 's jezika %1$@ na jezik %2$@' to keep the language name in the nominative - slightly stiff but grammatically safe; approved.
- *Fable:* moderation.reason.spam 'Neželjeni sadržaj' is fine; plain 'Spam' is equally common and shorter.
- *Fable:* error.rateLimited.message 'Pokušajte ponovno uskoro' is acceptable; 'malo kasnije' would be a touch more idiomatic.

### Hungarian (`hu`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → visszajelzés; vote → szavazat / szavazás; comment → megjegyzés; pending → Függőben; approved → Jóváhagyva; in progress → Folyamatban; completed → Befejezve; rejected → Elutasítva; feature request → Funkciókérés; bug report → Hibajelentés; improvement → Fejlesztési javaslat; other → Egyéb.
- **Strings changed:** 8.

| Key | Before | After |
|---|---|---|
| `button.submit` | Küldés | Beküldés |
| `error.retryButton` | Újrapróbálás | Újrapróbálkozás |
| `feedback.submit.title` | Visszajelzés küldése | Visszajelzés beküldése |
| `filter.empty.title` | Nincs megfelelő kérés | Nincs egyező kérés |
| `mailingList.marketing` | Marketing e-mailek (hírlevelek, promóciók) | Marketingcélú e-mailek (hírlevelek, promóciók) |
| `mailingList.operational` | Működési e-mailek (állapotfrissítések, fiók) | Szolgáltatási e-mailek (állapotfrissítések, fiók) |
| `translation.targetPickerLabel` | Fordítás nyelve | Célnyelv |
| `translation.translatedFrom` | Fordítás, forrásnyelv: %@ | Lefordítva – forrásnyelv: %@ |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* All 150 entries were needs_review; no translated entries to audit.
- *Opus:* Register is formal (Ön / 'Koppintson', 'Próbálja újra'), consistent throughout and matching Apple's Hungarian UI.
- *Opus:* comment.author.admin 'Adminisztrátor' is ~3x the English byline; 'Admin' is common in Hungarian UIs and would fit better if bylines truncate — left as is.
- *Opus:* category.improvement 'Fejlesztési javaslat' (20 chars) is long for a category chip; 'Továbbfejlesztés' is an option, but current wording is clearer. Left as is.
- *Opus:* error.retryButton 'Újrapróbálás' is fine; Apple hu often uses 'Újra' or 'Próbálja újra' — taste only.
- *Opus:* Plurals correctly use the singular noun after a number in both forms (Hungarian grammar); filter.summary.join keeps U+00A0.
- *Fable:* All 150 entries are needs_review; no translated entries exist to anchor terms, so the glossary is the draft's own (it is internally consistent).
- *Fable:* comment = 'megjegyzés' (Apple's term in Pages/Notes etc.). 'hozzászólás' is the more common word for comments in a public discussion thread; consistent as is, left unchanged, but worth a native decision.
- *Fable:* moderation.report 'Jelentés' / reportThanks 'jelentést': matches Apple's 'jelentése' usage, but bare 'Jelentés' also means 'meaning'/'report document'; 'Bejelentés' / 'Megvizsgáljuk a bejelentést' would be less ambiguous. Left unchanged.
- *Fable:* comment.author.admin 'Adminisztrátor' (14 chars vs 5) is long for a comment byline; 'Admin' is common in Hungarian UI if space is tight.
- *Fable:* error.loadFailed.title 'Nem sikerült betölteni a visszajelzéseket' (41 chars vs 22) will wrap to two lines on iPhone; shorter option: 'A visszajelzések nem tölthetők be'.
- *Fable:* category.improvement 'Fejlesztési javaslat(ok)' is longer than English but bare 'Fejlesztés' would read as 'development'; kept.
- *Fable:* mailingList.operational 'Működési e-mailek' is a literal rendering; 'Szolgáltatási e-mailek' may read more naturally. Left unchanged.
- *Fable:* ' - ' separators (feedback.form.email.footer, error.conflict.message) mirror the English hyphen; Hungarian typography prefers an en dash ' – '. Not changed.
- *Fable:* vote.dialog.email.placeholder is localized to 'nev@email.hu' (email.hu is a real domain); 'nev@example.com' would be safer.
- *Fable:* filter.summary.join verified identical to English including U+00A0.

### Lithuanian (`lt`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → atsiliepimas; vote → balsas / balsuoti; comment → komentaras; pending → Laukiama; approved → Patvirtinta; in progress → Vykdoma; completed → Užbaigta; rejected → Atmesta; feature request → Funkcijos pasiūlymas; bug report → Pranešimas apie klaidą; improvement → Patobulinimas; other → Kita.
- **Strings changed:** 13.

| Key | Before | After |
|---|---|---|
| `accessibility.translation.translatedFromTo` | Išversta iš: %1$@, į: %2$@ | Išversta iš %1$@ kalbos į %2$@ kalbą |
| `accessibility.voting.closed` | Balsavimas uždarytas | Balsavimas baigtas |
| `category.featureRequest` | Funkcijos užklausa | Funkcijos prašymas |
| `category.plural.featureRequest` | Funkcijų užklausos | Funkcijų prašymai |
| `error.conflict.message` | Konfliktas - išteklius jau yra | Konfliktas – išteklius jau yra |
| `feedback.detail.comments.empty.description` | Būkite pirmas, pasidalijęs savo mintimis. | Būkite pirmi – pasidalykite savo mintimis. |
| `feedback.form.email.footer` | Neprivaloma - papildomiems klausimams | Neprivaloma – papildomiems klausimams |
| `feedback.list.empty.description` | Būkite pirmas, pasidalijęs savo mintimis! | Būkite pirmi – pasidalykite savo mintimis! |
| `filter.empty.description` | Pasirinktų filtrų neatitinka jokia užklausa. | Pasirinktų filtrų neatitinka joks prašymas. |
| `filter.empty.title` | Atitinkančių užklausų nėra | Atitinkančių prašymų nėra |
| `mailingList.optIn` | Prenumeruoti naujienlaiškį | Prenumeruoti el. laiškus |
| `translation.translatedFrom` | Išversta iš: %@ | Išversta iš %@ kalbos |
| `vote.dialog.email.footer` | Nurodykite el. pašto adresą, kad gautumėte pranešimus apie šio atsiliepimo būsenos pasikeitimus. | Nurodykite el. pašto adresą, kad gautumėte šio atsiliepimo būsenos naujinius. |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* 'Request(s)' in the filter empty state rendered as 'atsiliepimai' (feedback) rather than a separate request term, to avoid collision with HTTP 'užklausa' in the error messages.
- *Opus:* translation.translatedFrom keeps 'Išversta iš: %@' (colon) — acceptable for a visible label; could also drop the colon like the VoiceOver form if language names are confirmed lowercase genitive (anglų).
- *Opus:* moderation.blockThanks uses masculine 'Jo įrašai'; grammatical with 'asmuo', but 'Šio asmens įrašai…' would be gender-neutral.
- *Opus:* Register is formal (Jūs, -kite imperatives) throughout, matching Apple's Lithuanian UI.
- *Opus:* Hyphen-as-dash in feedback.form.email.footer and error.conflict.message mirrors the English; Lithuanian typography would use ' – ' but left unchanged.
- *Fable:* All 150 entries are needs_review; no translated entries exist to anchor terms, so the glossary is set by the drafts themselves (consistent throughout: atsiliepimas, balsas, komentaras, būsena).
- *Fable:* translation.translatedFrom / accessibility.translation.translatedFromTo: the „%@ kalbos“ pattern assumes %@ is a plain Foundation language name in lt (vokiečių, anglų, prancūzų). If the SDK ever passes a name with a region/script suffix (e.g. „anglų (Jungtinė Karalystė)“) it reads slightly clumsily but stays understandable. If that is a concern, the previous colon form „Išversta iš: %@“ is the safe fallback.
- *Fable:* category.bugReport „Pranešimas apie klaidą“ (22 chars) and category.plural.bugReport „Pranešimai apie klaidas“ are the natural wording but the longest chips/menu rows; if they truncate, „Klaidos ataskaita“ / „Klaidų ataskaitos“ is a shorter alternative. Likewise comment.author.admin „Administratorius“ is long for a byline but has no good short form.
- *Fable:* feedback.list.empty.description / feedback.detail.comments.empty.description „Būkite pirmas, pasidalijęs savo mintimis“ uses generic masculine; grammatical and common, left as is. A gender-neutral-reading alternative is „Pirmieji pasidalykite savo mintimis!“.
- *Fable:* mailingList.optIn „Prenumeruoti naujienlaiškį“ renders 'mailing list' as 'newsletter', while marketing sub-toggle also lists „naujienlaiškiai“ and the operational sub-toggle is not a newsletter. Natural for users, left as is; „Prenumeruoti el. laiškus“ would be the more literal option.
- *Fable:* vote.dialog.title „Balsuokite už šį atsiliepimą“ is imperative whereas buttons use the infinitive (Balsuoti); acceptable as a dialog title, left as is.
- *Fable:* Apple platform terms verified against iOS Lithuanian: Atšaukti (Cancel), Bendrinti (Share), Kopijuoti (Copy), Gerai (OK), Bandyti dar kartą (Try Again), Pranešti (Report), Blokuoti (Block), Brukalas (Spam/Junk as in Mail), naudotojas (user).
- *Fable:* Plural forms (one/few/many/other: komentaras/komentarai/komentaro/komentarų, balsas/balsai/balso/balsų) are correct.

### Latvian (`lv`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → atsauksme; vote → balss / balsot; comment → komentārs; pending → Gaida; approved → Apstiprināts; in progress → Tiek īstenots; completed → Pabeigts; rejected → Noraidīts; feature request → Funkcijas pieprasījums; bug report → Kļūdas ziņojums; improvement → Uzlabojums; other → Cits.
- **Strings changed:** 7.

| Key | Before | After |
|---|---|---|
| `accessibility.comment.count` | one: %lld komentārs · other: %lld komentāri · zero: %lld komentāru | one: %lld komentārs · other: %lld komentāri · zero: %lld komentāri |
| `accessibility.translation.translatedFromTo` | Tulkots no: %1$@, uz: %2$@ | Tulkots no %1$@ valodas %2$@ valodā |
| `accessibility.vote.count` | one: %lld balss · other: %lld balsis · zero: %lld balsu | one: %lld balss · other: %lld balsis · zero: %lld balsis |
| `comments.count` | one: %lld komentārs · other: %lld komentāri · zero: %lld komentāru | one: %lld komentārs · other: %lld komentāri · zero: %lld komentāri |
| `error.rateLimited.message` | Pārāk daudz pieprasījumu. Lūdzu, drīzumā mēģiniet vēlreiz | Pārāk daudz pieprasījumu. Lūdzu, pēc brīža mēģiniet vēlreiz |
| `mailingList.operational` | Darbības e-pasti (statusa atjauninājumi, konts) | Pakalpojuma e-pasti (statusa atjauninājumi, konts) |
| `translation.targetPickerLabel` | Tulkot uz | Tulkot valodā |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Plural zero-form choice: CLDR lv 'zero' = 0, 10–20, 30, 40…; nominative plural chosen because it is right for every number in the category except bare 0, where '0 komentāri' is still acceptable.
- *Opus:* accessibility.translation.translatedFromTo assumes Locale gives lv language names in the indeclinable genitive-adjective form (vācu, angļu, latviešu); verify against Locale(identifier: "lv").localizedString(forLanguageCode:).
- *Opus:* translation.translatedFrom 'Tulkots no: %@' keeps a colon to avoid case agreement; acceptable, could become 'Tulkots no %@ valodas' for consistency with the VoiceOver sentence.
- *Opus:* category.bugReport 'Kļūdas ziņojums' also means 'error message' in Latvian UI; 'Kļūdas pieteikums' would disambiguate but the draft is the common term, so left as is.
- *Opus:* moderation.reason.spam 'Surogātpasts' is the official term for spam email; for posts/comments it is understood but slightly email-specific.
- *Opus:* status.pending 'Gaida' is a verb form while the other statuses are participles; acceptable as a short chip label.
- *Opus:* iOS/macOS do not ship a Latvian system UI, so platform terms (Atcelt, Kopīgot, Kopēt, Labi, Mēģināt vēlreiz) follow common Latvian software usage; register is formal (Jūs/2nd-person plural imperatives) throughout.
- *Fable:* No entries are in state 'translated'; all 150 were reviewed as drafts. Plurals (zero/one/other) are grammatical: 0/10/11 komentāru, 1/21 komentārs, 2 komentāri; balsu/balss/balsis.
- *Fable:* Status names are masculine (Apstiprināts, Pabeigts, Noraidīts) although 'atsauksme' is feminine. Kept: they read as values of 'Statuss' (masc.) and as neutral chip labels; feminine forms (Apstiprināta…) would be the alternative if chips are meant to agree with the item.
- *Fable:* feedback.detail.submitted 'Iesniegts %@' is the impersonal masculine; 'Iesniegta %@' would agree with 'atsauksme'. Acceptable as is.
- *Fable:* filter.all 'Visi' (masc. pl.) fits statuses; if the key is ever used for feedback items it should be 'Visas'. The key appears unused in SDK sources.
- *Fable:* moderation.reason.spam 'Surogātpasts' is the Microsoft-style term and literally refers to mail; 'Mēstules' is the official Latvian term for spam. Kept as widely understood in report menus.
- *Fable:* status.inProgress 'Tiek īstenots' is correct and consistent with vote.dialog.notify.description ('sākta īstenot'); 'Procesā' would be a shorter chip label if space is tight.
- *Fable:* accessibility.viewDetails ('…lai skatītu detalizētu informāciju') is long but VoiceOver-only; 'lai skatītu detaļas' is a shorter option.
- *Fable:* Hyphen ' - ' in feedback.form.email.footer and error.conflict.message mirrors the English; Latvian typography would prefer an en dash ' – '. Not changed.
- *Fable:* mailingList.optIn 'Abonēt adresātu sarakstu' is correct terminology but slightly bureaucratic; 'Pierakstīties jaunumiem' would be more natural yet shifts meaning.

### Maltese (`mt`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → feedback; vote → vot (pl. voti); comment → kumment (pl. kummenti); pending → Pendenti; approved → Approvat; in progress → Għaddej; completed → Komplut; rejected → Miċħud; feature request → Talba għal funzjoni; bug report → Rapport ta' żball; improvement → Titjib; other → Oħrajn.
- **Strings changed:** 10.

| Key | Before | After |
|---|---|---|
| `accessibility.comment.count` | few: %lld kummenti · many: %lld kumment · one: %lld kumment · other: %lld kumment · two: %lld kummenti | few: %lld kummenti · many: %lld-il kumment · one: %lld kumment · other: %lld kumment · two: %lld kummenti |
| `accessibility.vote.count` | few: %lld voti · many: %lld vot · one: %lld vot · other: %lld vot · two: %lld voti | few: %lld voti · many: %lld-il vot · one: %lld vot · other: %lld vot · two: %lld voti |
| `comments.count` | few: %lld kummenti · many: %lld kumment · one: %lld kumment · other: %lld kumment · two: %lld kummenti | few: %lld kummenti · many: %lld-il kumment · one: %lld kumment · other: %lld kumment · two: %lld kummenti |
| `error.tierUpgradeRequired.message` | Dik id-data hija disponibbli biss fuq pjan bi ħlas | Dik id-dejta hija disponibbli biss fuq pjan bi ħlas |
| `feedback.detail.comments.empty.description` | Kun l-ewwel wieħed li jaqsam il-ħsibijiet tiegħu. | Kun l-ewwel li taqsam il-ħsibijiet tiegħek. |
| `feedback.form.email.footer` | Mhux obbligatorju - għal mistoqsijiet oħra | Mhux obbligatorju - għal mistoqsijiet ta' segwitu |
| `feedback.form.email.placeholder` | Għal mistoqsijiet oħra | Għal mistoqsijiet ta' segwitu |
| `feedback.list.empty.description` | Kun l-ewwel wieħed li jaqsam il-ħsibijiet tiegħu! | Kun l-ewwel li taqsam il-ħsibijiet tiegħek! |
| `translation.translatedFrom` | Tradott minn: %@ | Tradott minn %@ |
| `vote.dialog.notify.description` | Irċievi email meta dan il-feedback jiġi approvat, ikun għaddej jew jitlesta. | Irċievi email meta dan il-feedback jiġi approvat, ikun għaddej jew jiġi komplut. |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Apple ships no Maltese iOS/macOS UI, so platform terms (Ikkanċella, Aqsam, Ikkopja, Irrapporta, Ibblokka, Erġa' pprova, OK) could not be checked against Apple; they follow common Maltese software usage.
- *Opus:* Plurals checked against CLDR mt (one=1, two=2, few=0 and 3-10, many=11-19, other=20+): singular noun after 11+ ('%lld kumment', '%lld vot') is correct Maltese.
- *Opus:* 'Taptap darbtejn' (VoiceOver hints) is understandable; 'Agħfas darbtejn' may read more naturally to some speakers. Left as is.
- *Opus:* category.plural.improvement 'Titjib' is identical to the singular (mass noun); 'Titjibiet' would distinguish the set name if a native reviewer prefers.
- *Opus:* 'Iffiltrat skont: %@' adds a colon not in the English; harmless, left as is.
- *Opus:* error.rateLimited 'ftit wara' is slightly odd for 'shortly'; 'ftit ieħor' would be more idiomatic. Left as is.
- *Fable:* All 150 entries are needs_review; no translated entries to align to. iOS/macOS have no Maltese localisation, so there are no Apple platform terms to match; wording follows common Maltese UI/EU usage.
- *Fable:* Register: Maltese has no formal/informal pronoun split in UI; the catalog consistently uses 2nd-person singular imperatives (reported as 'informal').
- *Fable:* Plurals: one/two/few/other forms are correct (singular noun after 1 and 20+, plural after 2–10 and 0). Only 'many' (11–19) changed to '%lld-il …'. 101/102 fall in 'other' and strictly take the plural-less form too, so fine.
- *Fable:* category.other / category.plural.other / moderation.reason.other all 'Oħrajn' (plural 'others'). Acceptable and common on Maltese forms; a stricter singular would be 'Oħra' (agreeing with kategorija/raġuni). Left as is.
- *Fable:* category.plural.improvement 'Titjib' is identical to the singular (verbal noun used as a mass noun). 'Titjibiet' exists if a distinct plural is wanted. Left as is.
- *Fable:* 'Taptap darbtejn' for 'Double tap': there is no platform precedent in Maltese; 'taptap' (to tap/pat lightly) is understandable, alternative 'Tektek darbtejn'. Left as is, used consistently in all 5 hints.
- *Fable:* sort.newest 'L-aktar ġodda' vs sort.oldest 'L-eqdem' are not parallel in form but both correct. comment.author.admin 'Amministratur' is long for a byline; 'Admin' would also be understood.
- *Fable:* feedback.form.email 'Email (mhux obbligatorju)': 'fakultattiv' is the shorter standard term for 'optional' if length becomes an issue; current wording is consistent across all optional/required strings.
- *Fable:* error.feedbackLimit.message adds 'l-pjan' (upgrade the plan) — a natural expansion, not a meaning change.

### Norwegian Bokmål (`nb`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → tilbakemelding; vote → stemme / stem; comment → kommentar; pending → Venter; approved → Godkjent; in progress → Pågår; completed → Fullført; rejected → Avvist; feature request → Funksjonsønske; bug report → Feilrapport; improvement → Forbedring; other → Annet.
- **Strings changed:** 7.

| Key | Before | After |
|---|---|---|
| `accessibility.filter.clearAction` | Tøm filtre | Fjern filtre |
| `error.conflict.message` | Konflikt - ressursen finnes allerede | Konflikt – ressursen finnes allerede |
| `feedback.form.email.footer` | Valgfritt - for oppfølgingsspørsmål | Valgfritt – for oppfølgingsspørsmål |
| `filter.clearFilters` | Tøm filtre | Fjern filtre |
| `filter.empty.description` | Ingen forespørsler samsvarer med de valgte filtrene. | Ingen tilbakemeldinger samsvarer med de valgte filtrene. |
| `filter.empty.title` | Ingen samsvarende forespørsler | Ingen samsvarende tilbakemeldinger |
| `filter.summary.clear` | Tøm | Fjern |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* All 150 entries are needs_review; no translated entries to audit.
- *Opus:* Register is informal 'du', matching Apple's Norwegian UI; consistent throughout.
- *Opus:* filter.summary.join keeps U+00A0 before '·'.
- *Opus:* 'Tøm filtre' / 'Tøm søk' / 'Tøm' are acceptable; 'Fjern filtre' would also be natural. Left as is.
- *Opus:* accessibility.mailingList.*.hint ('Abonnerer på … med denne e-postadressen') is slightly stiff; 'Melder denne e-postadressen på …' is an alternative. Not changed.
- *Opus:* vote.dialog.notify.description uses 'påbegynt' for 'in progress' inside a sentence; the status chip is 'Pågår'. That is acceptable as a verb form in running text.
- *Opus:* vote.dialog.email.placeholder is localized to 'din@epost.no', which is fine for a placeholder.
- *Fable:* All 150 entries are needs_review; no translated entries exist to anchor terms. Draft is consistent overall: tilbakemelding / stemme / kommentar, informal «du», Apple terms Avbryt, Del, Kopier, Rapporter, Blokker, Prøv igjen, Oppdater, Dobbelttrykk.
- *Fable:* «forespørsel» is used both for HTTP requests (error.badRequest, error.rateLimited) and for user requests (filter.empty.title/description). The English has the same overlap, so left as is; alternative for the filter empty state would be «Ingen treff» / «Ingen tilbakemeldinger samsvarer med de valgte filtrene» if 'request' should read as feedback item.
- *Fable:* search.clearButton «Tøm søk» kept: «Tøm» is Apple's nb term for clearing a text field/history. Only the filter-related Clear strings were moved to «Fjern»; if one verb is wanted for all Clear actions, «Tøm» everywhere is defensible.
- *Fable:* mailingList.operational «Drifts-e-poster» is slightly stiff, and its VoiceOver hint says «tjeneste- og konto-e-poster»; this mirrors the English (operational vs service) so not changed. «Tjeneste-e-poster» would be an alternative.
- *Fable:* accessibility.form.required «Påkrevd» is fine; Apple also uses «Obligatorisk». status.pending «Venter» matches Apple's short chip wording. vote.dialog.notify.description uses «påbegynt» for 'in progress' (status chip is «Pågår») — grammatical necessity, acceptable.
- *Fable:* error.loadFailed.title «Kunne ikke laste inn tilbakemeldinger» (37 chars vs 22) is the longest title relative to English; acceptable for an inline error title, shorter option «Kunne ikke laste inn».

### Dutch (`nl`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → feedback; vote → stem / stemmen; comment → reactie; pending → In afwachting; approved → Goedgekeurd; in progress → Bezig; completed → Voltooid; rejected → Afgewezen; feature request → Functieverzoek; bug report → Bugmelding; improvement → Verbetering; other → Overig.
- **Strings changed:** 8.

| Key | Before | After |
|---|---|---|
| `accessibility.submitting` | Feedback versturen | Feedback wordt verstuurd |
| `feedback.submission.disabled.message` | Feedback insturen is niet beschikbaar. Je kunt nog wel stemmen op bestaande feedback. | Feedback versturen is niet beschikbaar. Je kunt nog wel stemmen op bestaande feedback. |
| `feedback.submission.disabled.title` | Insturen uitgeschakeld | Versturen uitgeschakeld |
| `filter.empty.description` | Geen verzoeken komen overeen met de geselecteerde filters. | Er komen geen verzoeken overeen met de geselecteerde filters. |
| `moderation.report` | Rapporteer | Meld |
| `search.empty.description` | Geen feedback komt overeen met je zoekopdracht. | Er komt geen feedback overeen met je zoekopdracht. |
| `vote.dialog.notify.description` | Ontvang een e-mail als deze feedback wordt goedgekeurd, in behandeling wordt genomen of is voltooid. | Ontvang een e-mail als de status van deze feedback verandert in Goedgekeurd, Bezig of Voltooid. |
| `vote.dialog.notify.toggle` | Meld me statuswijzigingen | Bericht bij statuswijzigingen |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* All 150 entries are needs_review; none translated. Register is informal 'je', matching Apple's Dutch UI; consistent throughout.
- *Opus:* error.conflict.message / error.notFound.message keep the English 'resource'; acceptable IT jargon in Dutch but 'bron' or 'item' would be more user-friendly. Left as is.
- *Opus:* status.inProgress 'Bezig' kept for chip length; 'In uitvoering' is a more formal alternative if a fuller term is preferred.
- *Opus:* translation.translatedFrom 'Vertaald uit het %@' relies on Foundation's Dutch language names (e.g. 'Duits'), which take 'het' — correct for all languages.
- *Opus:* accessibility.mailingList.operational.hint uses 'accountmails' while elsewhere 'e-mails' is spelled out; minor, left as is.
- *Fable:* No entries are in state 'translated'; all 150 were reviewed as drafts.
- *Fable:* feedback.detail.submitted 'Ingediend %@' uses a third verb for submit (indienen vs versturen). Left as is because 'Ingediend 2 dagen geleden' reads more naturally than 'Verstuurd …'; change to 'Verstuurd %@' if strict one-term consistency is wanted.
- *Fable:* status.inProgress: 'Bezig' is shorter and would also be acceptable; if kept, vote.dialog.notify.description should then not say 'in behandeling'. 'In behandeling' (14 chars) is about as long as 'In afwachting' so the chip fits.
- *Fable:* moderation.report: 'Rapporteer' is understandable and also occurs in some Apple UI; 'Meld' chosen for consistency with 'melding'/'Bugmelding' and Apple's 'Meld een probleem'.
- *Fable:* comment = 'reactie' throughout (Apple itself often uses 'opmerking'); consistent and natural for a feedback board, kept.
- *Fable:* 'Resource' kept as loanword in error.notFound/error.conflict (developer-facing errors); 'bron' would be the Dutch alternative.
- *Fable:* translation.translatedFrom 'Vertaald uit het %@' assumes %@ is a bare Dutch language name (e.g. 'Duits'); fine for Locale-provided names.
- *Fable:* filter.empty.title 'Geen overeenkomende verzoeken' is noticeably longer than English (29 vs 20 chars) but is an empty-state title that wraps; kept.
- *Fable:* vote.dialog.email.placeholder 'jouw@email.nl' localizes the TLD; harmless, kept.

### Polish (`pl`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → opinia; vote → głos / zagłosuj; comment → komentarz; pending → Oczekujące; approved → Zatwierdzone; in progress → W realizacji; completed → Ukończone; rejected → Odrzucone; feature request → Prośba o funkcję; bug report → Zgłoszenie błędu; improvement → Ulepszenie; other → Inne.
- **Strings changed:** 5.

| Key | Before | After |
|---|---|---|
| `accessibility.translation.translatedFromTo` | Przetłumaczono z języka %1$@ na %2$@ | Język oryginału: %1$@, język tłumaczenia: %2$@ |
| `error.conflict.message` | Konflikt - zasób już istnieje | Konflikt – zasób już istnieje |
| `feedback.form.email.footer` | Opcjonalnie - na potrzeby dodatkowych pytań | Opcjonalnie – na potrzeby dodatkowych pytań |
| `filter.empty.description` | Żadne zgłoszenie nie pasuje do wybranych filtrów. | Żadna opinia nie pasuje do wybranych filtrów. |
| `filter.empty.title` | Brak pasujących zgłoszeń | Brak pasujących opinii |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* No entries are in state 'translated'; all 150 were needs_review, so the glossary above is set by the drafts themselves.
- *Opus:* Status chips use neuter-plural adjectives (Oczekujące, Zatwierdzone, Ukończone, Odrzucone) as generic labels; they do not agree with feminine 'opinia', which is acceptable for standalone chips but worth a native check.
- *Opus:* feedback.list.empty.description / feedback.detail.comments.empty.description use masculine 'jako pierwszy' — standard in Polish UI, but gendered.
- *Opus:* moderation.blockThanks capitalises 'dla Ciebie' (letter-style courtesy capital); it is the only second-person pronoun in the catalog, so either form is consistent — native reviewer may prefer lowercase per Apple UI style.
- *Opus:* filter.summary.filteredBy ('Filtr: %@') and accessibility.filter.filteredBy ('Filtrowanie: %@') differ slightly; both acceptable, not changed.
- *Opus:* error.invalidApiKey.message drops 'for assistance' ('…, aby uzyskać pomoc'); meaning intact, left as is.
- *Opus:* translation.translatedFrom uses 'Przetłumaczono z: %@' — colon avoids the genitive problem with a nominative language name; kept deliberately.
- *Fable:* All 150 entries are needs_review; no translated entries to align to. Draft is overall good: informal 'ty' register, Apple terms correct (Anuluj, Udostępnij, Kopiuj, Zgłoś, Zablokuj, Spróbuj ponownie, Wczytywanie, Stuknij dwukrotnie).
- *Fable:* Plural forms (one/few/many/other) are correct; 'other' (komentarza/głosu) is the fractional form, as CLDR requires.
- *Fable:* category.featureRequest 'Prośba o funkcję' / 'Prośby o funkcje' is a literal calque; 'Propozycja funkcji' / 'Propozycje funkcji' reads more naturally. Left as is (acceptable, widely used) – owner's call.
- *Fable:* 'request' (filter.empty.*) is 'zgłoszenie', which is also the word for a bug report (Zgłoszenie błędu) and a moderation report (moderation.reportThanks). Understandable in context, mirrors the English feedback/requests split, but the list is otherwise called 'opinie' – consider 'Brak pasujących opinii' / 'Żadna opinia nie pasuje do wybranych filtrów' for one term.
- *Fable:* feedback.list.empty.description and feedback.detail.comments.empty.description use masculine 'jako pierwszy'. Common in Polish UI, but not gender-neutral; neutral option: 'Podziel się swoją opinią!' / 'Dodaj pierwszy komentarz.'
- *Fable:* moderation.blockThanks capitalises 'Ciebie' (letter-style courtesy); Apple's Polish UI uses lowercase 'ciebie'. Only occurrence, left as is.
- *Fable:* translation.translatedFrom 'Przetłumaczono z: %@' deliberately keeps the language name in the nominative after a colon – correct workaround, keep.
- *Fable:* comment.author.admin 'Administrator' is much longer than 'Admin'; 'Admin' is also understood in Polish if the byline is tight.
- *Fable:* feedback.detail.comments.add keeps three ASCII dots like the English; fine.

### Portuguese (Portugal) (`pt-PT`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → feedback (m., loanword); vote → voto / votar; comment → comentário; pending → Pendente; approved → Aprovado; in progress → Em curso; completed → Concluído; rejected → Rejeitado; feature request → Pedido de funcionalidade; bug report → Relatório de erro; improvement → Melhoria; other → Outro / Outros (set).
- **Strings changed:** 0.

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* No changes: the draft is consistent European Portuguese throughout (Partilhar, Equipa, Utilizador, Contacte, A carregar…, Em curso), formal 'o seu / si' register matching Apple pt-PT, placeholders and the NBSP in filter.summary.join intact, plurals one/other correct.
- *Opus:* vote.dialog.skip 'Ignorar': acceptable and common in Apple pt-PT for Skip, but on a vote dialog it could read as 'ignore'; 'Saltar' is the alternative if a native reviewer prefers it.
- *Opus:* category.plural.bugReport 'Relatórios de erros' vs singular 'Relatório de erro' — natural grammar, but 'Relatórios de erro' would mirror the singular exactly; left as is.
- *Opus:* 'pedido' is used both for feedback requests (Pedido de funcionalidade, Nenhum pedido correspondente) and for HTTP requests in errors (Pedido inválido, Demasiados pedidos); acceptable since the error strings are technical, but noted.
- *Opus:* vote.dialog.email.placeholder 'o.seu@email.pt' localizes the TLD (.com -> .pt); harmless, though email.pt may be a real domain — 'o.seu@email.com' is the neutral option.
- *Opus:* error.feedbackLimit 'para mudar de plano' renders 'to upgrade' slightly loosely (mudar could be a downgrade); 'para atualizar o plano' is closer, but meaning is clear in context.
- *Fable:* No entry is `translated`; all 150 are needs_review. Reviewed all: meaning, placeholders, plurals (one/other), U+00A0 in filter.summary.join and formal 'você'-less imperative register (Adicione, Contacte, Tente) are correct and consistent; European Portuguese spelling/lexicon throughout (partilhar, utilizador, equipa, descodificar, contacte, A carregar…). No change is required.
- *Fable:* moderation.report 'Denunciar' / 'denúncia': natural pt-PT for reporting abusive content and consistent across the 3 moderation strings. Apple's own pt-PT UI mostly uses 'Comunicar' (Comunicar um problema / Comunicar lixo); kept 'Denunciar' as the clearer term for objectionable content — confirm if strict Apple wording is wanted.
- *Fable:* vote.dialog.skip 'Ignorar': matches Apple pt-PT setup wording; 'Saltar' is the alternative Apple uses for media. Kept.
- *Fable:* button.voted / accessibility.voted 'Votado' and 'Não votado': participle describes the item rather than the person; acceptable and short for the button. Alternative if it reads oddly in VoiceOver: 'Já votou' / 'Ainda não votou'.
- *Fable:* comment.author.admin 'Administrador' is masculine and 13 chars vs 'Admin'; fits a byline, but 'Admin' would be shorter and gender-neutral if space is tight.
- *Fable:* vote.dialog.email.placeholder 'o.seu@email.pt' localizes the example domain (.com → .pt); harmless sample text, kept.
- *Fable:* 'pedido' is used both for the feedback 'request' (Pedido de funcionalidade, Nenhum pedido correspondente) and for HTTP requests in error strings (Pedido inválido, Demasiados pedidos). Both are correct pt-PT and contexts do not overlap on screen.
- *Fable:* Dash style differs: feedback.form.email.footer uses a hyphen ('Opcional - para…', as in the English) while error.conflict.message uses an en dash ('Conflito – o recurso…'). Cosmetic only.
- *Fable:* error.feedbackLimit.message 'para mudar de plano' renders 'to upgrade' as 'change plan' — direction (up) is implied, not stated; 'para atualizar o plano' would be more literal. Minor.
- *Fable:* accessibility.mailingList.marketing.hint: 'novidades de produtos' (plural, generic) for 'product news'; 'novidades do produto' is an equally valid reading. Minor.

### Romanian (`ro`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → feedback (art. feedbackul); vote → vot / a vota; comment → comentariu; pending → În așteptare; approved → Aprobat; in progress → În curs; completed → Finalizat; rejected → Respins; feature request → Solicitare de funcție; bug report → Raport de eroare; improvement → Îmbunătățire; other → Altele.
- **Strings changed:** 12.

| Key | Before | After |
|---|---|---|
| `accessibility.filter.clearAction` | Ștergeți filtrele | Degajați filtrele |
| `accessibility.submit.hint` | Atingeți de două ori pentru a trimite feedbackul | Apăsați dublu pentru a trimite feedbackul |
| `accessibility.unvote.hint` | Atingeți de două ori pentru a vă retrage votul | Apăsați dublu pentru a vă retrage votul |
| `accessibility.viewDetails` | Atingeți de două ori pentru a vedea detaliile | Apăsați dublu pentru a vedea detaliile |
| `accessibility.vote.hint` | Atingeți de două ori pentru a vota | Apăsați dublu pentru a vota |
| `error.badRequest.message` | Solicitare nevalidă | Cerere nevalidă |
| `error.rateLimited.message` | Prea multe solicitări. Încercați din nou în curând | Prea multe cereri. Încercați din nou peste puțin timp |
| `error.retryButton` | Încercați din nou | Reîncercați |
| `filter.clearFilters` | Ștergeți filtrele | Degajați filtrele |
| `filter.summary.clear` | Ștergeți | Degajați |
| `moderation.reportThanks` | Mulțumim. Vom analiza acest raport. | Mulțumim. Vom analiza această raportare. |
| `search.clearButton` | Ștergeți căutarea | Degajați căutarea |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Register is formal (dumneavoastră imperatives: Anulați, Trimiteți, Partajați, Copiați), matching Apple's Romanian UI; applied consistently across all 150 entries.
- *Opus:* Plurals one/few/other are correct, with 'de' only in the other form (20+): '%lld de comentarii', '%lld de voturi'.
- *Opus:* feedback.detail.submitted 'Trimis %@' works if %@ is a relative date ('acum 2 zile'). If it is an absolute date, 'Trimis pe %@' would read better. Check what the code passes.
- *Opus:* 'solicitare' is used for feature requests, for the filter's 'requests' (feedback items) and for HTTP requests (error.badRequest, rateLimited). That matches the English, which also overloads 'request'.
- *Opus:* moderation.reason.hate 'Ură' is short and clear. Platforms often use 'Discurs instigator la ură', but the short form fits a menu row better.
- *Opus:* comment.author.team 'Echipă' and comment.author.admin 'Administrator' are bare nouns used as bylines. Articulated forms ('Echipa') would be slightly more natural, but they are acceptable as is.
- *Opus:* vote.dialog.email.placeholder localises the example to 'nume@email.ro'. That is fine for a placeholder.
- *Opus:* No entries are in the 'translated' state, so no glossary was fixed beforehand. The terms above are consistent across the drafts.
- *Fable:* No entries are in state 'translated'; all 150 were needs_review, so no pre-fixed terms to align to.
- *Fable:* Register: formal second person plural (dvs., imperative -ați) throughout, matching Apple's Romanian UI. Plural forms (one/few/other with 'de' in other) are correct.
- *Fable:* 'Degajați' for Clear follows Apple's own Romanian UI (Safari, Notification Centre); it sounds unusual outside Apple's ecosystem. If the team prefers everyday wording, 'Resetați filtrele' is the safer alternative to 'Ștergeți'.
- *Fable:* category.featureRequest 'Solicitare de funcție' is acceptable; 'Solicitare de funcționalitate' is somewhat more natural but longer. Left as is.
- *Fable:* error.measureNotAvailable.message: 'metrică' is a calque but common in tech Romanian; 'indicator' would be the purist choice. Left as is.
- *Fable:* vote.dialog.email.placeholder 'nume@email.ro' localizes the sample domain to .ro; fine, but 'nume@exemplu.ro' would avoid pointing at a real domain.
- *Fable:* comment.author.admin 'Administrator' is longer than 'Admin'; 'Admin' is also used in Romanian if the byline is tight.
- *Fable:* moderation.reason.hate 'Ură' is a literal one-word label; acceptable as a report reason, 'Discurs instigator la ură' is the fuller form.
- *Fable:* Hyphen in 'Opțional - pentru întrebări suplimentare' and 'Conflict - resursa există deja' mirrors the English; an en dash (–) would be typographically correct in Romanian.

### Slovak (`sk`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → spätná väzba (mass) / návrh (single item); vote → hlas / hlasovať; comment → komentár; pending → Čaká; approved → Schválené; in progress → Prebieha; completed → Dokončené; rejected → Zamietnuté; feature request → Požiadavka na funkciu; bug report → Hlásenie chyby; improvement → Vylepšenie; other → Iné (set: Ostatné).
- **Strings changed:** 12.

| Key | Before | After |
|---|---|---|
| `accessibility.filter.clearAction` | Zrušiť filtre | Vymazať filtre |
| `accessibility.submit.hint` | Dvojitým ťuknutím odošlete spätnú väzbu | Dvojitým klepnutím odošlete spätnú väzbu |
| `accessibility.unvote.hint` | Dvojitým ťuknutím odstráňte svoj hlas | Dvojitým klepnutím odstránite svoj hlas |
| `accessibility.viewDetails` | Dvojitým ťuknutím zobrazíte podrobnosti | Dvojitým klepnutím zobrazíte podrobnosti |
| `accessibility.vote.hint` | Dvojitým ťuknutím hlasujte | Dvojitým klepnutím zahlasujete |
| `accessibility.voteDialog.notify.hint` | Vyžaduje e-mailovú adresu. Pošle e-mail, keď sa zmení stav tohto návrhu. | Vyžaduje e-mailovú adresu. Pošle e-mail, keď sa zmení stav tejto spätnej väzby. |
| `feedback.submission.disabled.message` | Odosielanie spätnej väzby nie je k dispozícii. Stále môžete hlasovať za existujúce návrhy. | Odosielanie spätnej väzby nie je k dispozícii. Stále môžete hlasovať za existujúcu spätnú väzbu. |
| `filter.clearFilters` | Zrušiť filtre | Vymazať filtre |
| `filter.summary.clear` | Zrušiť | Vymazať |
| `vote.dialog.email.footer` | Zadajte svoj e-mail a budete dostávať informácie o zmenách stavu tohto návrhu. | Zadajte svoj e-mail a budete dostávať informácie o zmenách stavu tejto spätnej väzby. |
| `vote.dialog.notify.description` | Dostanete e-mail, keď bude tento návrh schválený, začne sa na ňom pracovať alebo bude dokončený. | Dostanete e-mail, keď bude táto spätná väzba schválená, začne sa na nej pracovať alebo bude dokončená. |
| `vote.dialog.title` | Hlasovať za tento návrh | Hlasovať za túto spätnú väzbu |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* The feedback item appears as 'návrh' (vote dialog, submission-disabled message, filter empty state) and the mass noun 'spätná väzba' elsewhere. Slovak has no countable form of 'spätná väzba', so this split is deliberate and consistent. 'Requests' also maps to 'návrhy'.
- *Opus:* feedback.list.empty.description 'ako prvý' is masculine generic; acceptable, a gender-neutral rewrite would be e.g. 'Buďte prvým, kto sa podelí o svoje nápady!' (longer).
- *Opus:* button.voted / accessibility.voted 'Hlasované' is slightly stilted but short and understandable; left as is.
- *Opus:* status.pending 'Čaká' is a verb while the other statuses are neuter participles; kept as short chip wording ('Čakajúce' would be the parallel form).
- *Opus:* translation.translatedFrom uses 'Preložené z jazyka: %@' with a colon to keep the language name in nominative; fine.
- *Opus:* filter.clearFilters / accessibility.filter.clearAction 'Zrušiť filtre' are idiomatic and left unchanged.
- *Fable:* No entries are in state 'translated'; all 150 were reviewed as drafts.
- *Fable:* Tap = 'klepnúť/klepnutie' follows Apple's Slovak iOS UI and documentation as I know it; the draft's 'ťuknutie' is common Slovak but not Apple's term. Worth a native spot-check against VoiceOver on a Slovak device.
- *Fable:* 'Requests' (filter.empty.title/description) stays 'návrhy' while the feedback item is 'spätná väzba'. 'požiadavky' was avoided because it is already used for HTTP requests in the error strings. Acceptable, but the item/request split mirrors the English.
- *Fable:* button.voted / accessibility.voted 'Hlasované' and accessibility.notVoted 'Nehlasované' are impersonal and slightly unnatural, but short; 'Hlasovali ste' would be more natural yet longer on the vote button. Left as is.
- *Fable:* feedback.list.empty.description 'ako prvý' is grammatically masculine (formal address has no gender-neutral form here); left as is.
- *Fable:* status.pending 'Čaká' is a verb form among participle statuses (Schválené, Dokončené, Zamietnuté); 'Prebieha' is also a verb, so the set is tolerable. Alternative: 'Čaká sa'.
- *Fable:* filter.all 'Všetko' is neuter singular; if it labels a list of statuses, 'Všetky' would agree better. Context not given, left as is.
- *Fable:* error.loadFailed.title 'Spätnú väzbu nie je možné načítať' says 'cannot be loaded' rather than 'couldn't load'; 'Spätnú väzbu sa nepodarilo načítať' is closer but longer. Left as is.
- *Fable:* translation.translatedFrom / accessibility.translation.translatedFromTo use 'z jazyka: %@' / 'z jazyka %1$@ do jazyka %2$@' to avoid declining the inserted language name; correct workaround, slightly stiff.
- *Fable:* vote.dialog.email.placeholder 'vas@email.sk' uses a real-looking .sk domain; harmless as a placeholder.
- *Fable:* Plural forms (one/few/many/other) for comments and votes are correct, including the fractional 'many' forms (komentára, hlasu).

### Slovenian (`sl`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → povratne informacije (countable item: predlog); vote → glas / glasovati; comment → komentar; pending → V čakanju; approved → Odobreno; in progress → V teku; completed → Dokončano; rejected → Zavrnjeno; feature request → Predlog funkcije; bug report → Poročilo o napaki; improvement → Izboljšava; other → Drugo.
- **Strings changed:** 6.

| Key | Before | After |
|---|---|---|
| `accessibility.voteDialog.notify.hint` | Zahteva e-poštni naslov. Pošlje e-pošto, ko se stanje tega predloga spremeni. | Zahteva e-poštni naslov. Pošlje e-pošto, ko se stanje te povratne informacije spremeni. |
| `error.conflict.message` | Spor - vir že obstaja | Konflikt – vir že obstaja |
| `feedback.submission.disabled.message` | Pošiljanje povratnih informacij ni na voljo. Še vedno lahko glasujete za obstoječe predloge. | Pošiljanje povratnih informacij ni na voljo. Še vedno lahko glasujete za obstoječe. |
| `vote.dialog.email.footer` | Vnesite e-poštni naslov, da boste prejemali obvestila o stanju tega predloga. | Vnesite e-poštni naslov, da boste prejemali obvestila o stanju te povratne informacije. |
| `vote.dialog.notify.description` | Prejmite e-poštno sporočilo, ko je ta predlog odobren, v teku ali dokončan. | Prejmite e-poštno sporočilo, ko je ta povratna informacija odobrena, v teku ali dokončana. |
| `vote.dialog.title` | Glasujte za ta predlog | Glasujte za to povratno informacijo |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* The drafts use 'povratne informacije' for feedback as a mass noun (titles, search, loading) and 'predlog' for a single countable item (vote dialog, 'existing feedback', status-change hints), because 'povratne informacije' has no natural singular. 'predlog' is also used for 'request' (filter empty states). I accepted that split as the most natural Slovene. If one term must cover everything, 'vnos' (entry) is the neutral alternative.
- *Opus:* Register: formal 'vi' in sentences and hints. Buttons and menu actions use the short imperative singular (Prekliči, Pošlji, Glasuj, Poskusi znova), as Slovene software UI normally does. Both are consistent across the catalog.
- *Opus:* translation.translatedFrom / accessibility.translation.translatedFromTo put a nominative language name after 'iz jezika' / 'v jezik' (e.g. 'iz jezika nemščina'). This is the usual workaround because the language names can't be declined, and I left it as is.
- *Opus:* moderation.reason.spam 'Neželena vsebina' is fine; 'Neželena pošta' would only fit messages, not posts.
- *Opus:* No entries are in 'translated' state, so there are no translated-entry errors to report.
- *Fable:* All 150 entries are needs_review; no translated entries to check.
- *Fable:* Register: formal 'vi' in sentences and hints (Bodite, Vnesite, Dvakrat tapnite), 2nd-person singular imperative on buttons/menu items/toggles (Pošlji, Prekliči, Deli, Obveščaj me) - this matches Apple's Slovenian UI and is consistent throughout.
- *Fable:* Feedback-item term: the drafts used 'predlog' (suggestion) for 'this feedback' in the vote dialog while 'predlog' is also the term for request (filter.empty.*, Predlog funkcije). I aligned the five vote-dialog/disabled strings to 'povratna informacija' because an item can also be a bug report. Doubt: 'Glasujte za to povratno informacijo' (35 chars) is longer than 'Glasujte za ta predlog'; if vote.dialog.title is a single-line navigation title rather than an alert title, the shorter 'Glasujte za ta predlog' may be preferable despite the term overlap.
- *Fable:* Plural forms (glas/glasova/glasovi/glasov, komentar/komentarja/komentarji/komentarjev) are correct for one/two/few/other.
- *Fable:* vote.dialog.email.placeholder 'vas@email.si': email.si is a real Slovenian mail provider domain; harmless as a placeholder, but 'ime@primer.si' would be neutral. Left unchanged.
- *Fable:* error.conflict.message 'Spor - vir že obstaja': 'Spor' is the usual sync-conflict term; 'Navzkrižje' is an alternative. Spaced hyphens (also in feedback.form.email.footer) would typographically be an en dash in Slovenian; left as in the English.
- *Fable:* translation.translatedFrom / accessibility.translation.translatedFromTo rely on the language name being inserted in nominative after 'jezika:' / 'jezik' - grammatical as apposition, correct regardless of how the name is cased.
- *Fable:* moderation.reason.sexualContent 'Spolna vsebina' and moderation.reason.spam 'Neželena vsebina' follow common platform wording (YouTube / Apple Mail); acceptable.

### Swedish (`sv`)

- **Register:** informal (second review: informal).
- **Terms:** feedback → feedback; vote → röst / rösta; comment → kommentar; pending → Väntande; approved → Godkänd; in progress → Pågår; completed → Klar; rejected → Avvisad; feature request → Funktionsförslag; bug report → Felrapport; improvement → Förbättring; other → Annat.
- **Strings changed:** 7.

| Key | Before | After |
|---|---|---|
| `error.loadFailed.title` | Det gick inte att läsa in feedback | Kunde inte läsa in feedback |
| `error.rateLimited.message` | För många förfrågningar. Försök igen om en stund | För många begäranden. Försök igen om en stund |
| `error.tierUpgradeRequired.message` | Den informationen är bara tillgänglig med ett betalabonnemang | Den informationen är bara tillgänglig med ett betalt abonnemang |
| `filter.empty.description` | Inga förfrågningar matchar de valda filtren. | Ingen feedback matchar de valda filtren. |
| `filter.empty.title` | Inga matchande förfrågningar | Ingen matchande feedback |
| `mailingList.operational` | Driftmejl (statusuppdateringar, konto) | Servicemejl (statusuppdateringar, konto) |
| `moderation.reportThanks` | Tack. Vi granskar den här anmälan. | Tack. Vi granskar den här rapporten. |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* VoiceOver hints use 'Tryck snabbt två gånger'; Apple's Swedish VoiceOver wording may be 'Dubbeltryck' — left as is, verify against iOS sv.
- *Opus:* Catalog mixes 'e-post' (fields, e-postadress) and 'mejl' (email messages: Driftmejl/Servicemejl, 'Få ett mejl'); acceptable split (address vs message) but confirm preference.
- *Opus:* feedback.submission.disabled.title 'Inskickning avaktiverad' is slightly stiff; Apple sv more often uses 'inaktiverad'. Not changed.
- *Opus:* Category 'Funktionsförslag' is identical in singular and plural (neuter noun) — correct, not an error.
- *Opus:* No 'translated' entries exist in this locale; all were needs_review.
- *Fable:* No entries are in state 'translated'; all 150 were reviewed as drafts. Placeholders, plural categories (one/other), TestFlight and the NBSP in filter.summary.join are all correct.
- *Fable:* Register is informal 'du' throughout, matching Apple's Swedish UI.
- *Fable:* VoiceOver hints use 'Tryck snabbt två gånger för att …' (4 keys). Apple's Swedish also uses the shorter 'Dubbeltryck för att …'; left as is because both occur in Apple material and I could not verify which iOS uses in hints. Spoken only, so length is not a layout problem.
- *Fable:* request = 'förfrågningar' (filter.empty.title/description) is acceptable but slightly stiff; 'förslag' would be shorter and echo 'Funktionsförslag', but would not cover bug reports. Left unchanged.
- *Fable:* error.measureNotAvailable.message: 'måttet' for metric is understandable; 'mätvärdet' is the more usual analytics term. Left unchanged.
- *Fable:* status.completed = 'Klar' while vote.dialog.notify.description uses the verb 'slutförs'; 'Slutförd' would be the closer adjective, but 'Klar' is short and natural on a chip. Left unchanged.
- *Fable:* vote.dialog.email.placeholder 'din@epost.se' localizes the example domain to a real-looking .se domain; consider 'din@epost.com' or 'namn@example.com' if a neutral example is preferred.
- *Fable:* 'mejl' (body text) and 'E-post' (field labels) are both used; this mirrors current Apple Swedish usage and is not an inconsistency of concept.

### Turkish (`tr`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → geri bildirim; vote → oy; comment → yorum; pending → Beklemede; approved → Onaylandı; in progress → Sürüyor; completed → Tamamlandı; rejected → Reddedildi; feature request → Özellik İsteği; bug report → Hata Raporu; improvement → İyileştirme; other → Diğer.
- **Strings changed:** 26.

| Key | Before | After |
|---|---|---|
| `accessibility.form.description.hint` | Gerekli. Geri bildirimini ayrıntılı olarak açıkla | Gerekli. Geri bildiriminizi ayrıntılı olarak açıklayın |
| `accessibility.submit.disabled.hint` | Göndermek için gerekli alanları doldur | Göndermek için gerekli alanları doldurun |
| `accessibility.submit.hint` | Geri bildirim göndermek için iki kez dokun | Geri bildirim göndermek için iki kez dokunun |
| `accessibility.unvote.hint` | Oyunu geri almak için iki kez dokun | Oyunuzu geri almak için iki kez dokunun |
| `accessibility.viewDetails` | Ayrıntıları görmek için iki kez dokun | Ayrıntıları görmek için iki kez dokunun |
| `accessibility.vote.hint` | Oy vermek için iki kez dokun | Oy vermek için iki kez dokunun |
| `accessibility.vote.lockedHint` | Oy verdin. Oylar geri alınamaz | Oy verdiniz. Oylar geri alınamaz |
| `error.feedbackLimit.message` | Bu proje geri bildirim sınırına ulaştı. Yükseltmek için proje sahibiyle iletişime geç. | Bu proje geri bildirim sınırına ulaştı. Yükseltmek için proje sahibiyle iletişime geçin. |
| `error.forbidden.message` | Bunu yapma iznin yok | Bunu yapma izniniz yok |
| `error.invalidApiKey.message` | Geri bildirim sistemi doğru yapılandırılmamış. Yardım için lütfen uygulama geliştiricileriyle iletişime geç. | Geri bildirim sistemi doğru yapılandırılmamış. Yardım için lütfen uygulama geliştiricileriyle iletişime geçin. |
| `error.rateLimited.message` | Çok fazla istek. Lütfen birazdan yeniden dene | Çok fazla istek. Lütfen birazdan yeniden deneyin |
| `feedback.detail.comments.empty.description` | Düşüncelerini ilk paylaşan sen ol. | Düşüncelerinizi ilk paylaşan siz olun. |
| `feedback.form.title.placeholder` | Geri bildiriminin kısa özeti | Geri bildiriminizin kısa özeti |
| `feedback.form.validation.descriptionRequired` | Geri bildirimini göndermek için bir açıklama ekle. | Geri bildiriminizi göndermek için bir açıklama ekleyin. |
| `feedback.form.validation.titleRequired` | Geri bildirimini göndermek için bir başlık ekle. | Geri bildiriminizi göndermek için bir başlık ekleyin. |
| `feedback.list.empty.description` | Düşüncelerini ilk paylaşan sen ol! | Düşüncelerinizi ilk paylaşan siz olun! |
| `feedback.submission.disabled.message` | Geri bildirim gönderimi kullanılamıyor. Mevcut geri bildirimlere yine de oy verebilirsin. | Geri bildirim gönderimi kullanılamıyor. Mevcut geri bildirimlere yine de oy verebilirsiniz. |
| `moderation.blockThanks` | Bu kişi engellendi. Gönderileri ve yorumları senden gizlendi. | Bu kişi engellendi. Gönderileri ve yorumları sizin için gizlendi. |
| `moderation.contactPrompt` | Uygunsuz içeriği bildirmek için iletişime geç: | Uygunsuz içeriği bildirmek için iletişime geçin: |
| `moderation.objectionable` | Bu içeriğe izin verilmiyor. Uygunsuz ifadeleri kaldırıp yeniden dene. | Bu içeriğe izin verilmiyor. Uygunsuz ifadeleri kaldırıp yeniden deneyin. |
| `search.empty.description` | Aramanla eşleşen geri bildirim yok. | Aramanızla eşleşen geri bildirim yok. |
| `translation.translatedFrom` | Çevrildiği dil: %@ | Kaynak dil: %@ |
| `vote.dialog.email.footer` | Bu geri bildirimle ilgili durum güncellemelerini almak için e-posta adresini gir. | Bu geri bildirimle ilgili durum güncellemelerini almak için e-posta adresinizi girin. |
| `vote.dialog.email.placeholder` | adresin@eposta.com | adresiniz@eposta.com |
| `vote.dialog.notify.description` | Bu geri bildirim onaylandığında, üzerinde çalışılmaya başlandığında veya tamamlandığında e-posta al. | Bu geri bildirim onaylandığında, üzerinde çalışılmaya başlandığında veya tamamlandığında e-posta alın. |
| `vote.dialog.title` | Bu geri bildirime oy ver | Bu geri bildirime oy verin |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* All drafts used informal 'sen' consistently; switched every user-addressing sentence to formal 'siz' to match Apple's Turkish UI. Bare-imperative buttons/labels (Gönder, Oy Ver, Yorum ekle, Atla, Abone ol) are kept, as Apple's formal Turkish UI also uses bare imperatives on buttons.
- *Opus:* VoiceOver hints kept 'iki kez dokunun'; Apple's own VoiceOver Turkish may use 'çift dokunun' — unverified.
- *Opus:* status.inProgress 'Sürüyor' kept (short chip); 'Devam Ediyor' is the more common alternative if preferred.
- *Opus:* moderation.reason.spam 'İstenmeyen içerik' kept; plain 'Spam' is also widely understood in Turkish and shorter.
- *Opus:* No entries were in 'translated' state, so there was no pre-approved terminology to align with.
- *Fable:* Systemic: the draft addressed the user with informal 'sen' throughout (consistently). Apple's Turkish UI uses the formal 'siz' form in sentences and VoiceOver hints (dokunun, deneyin, girin), so all 25 addressed sentences were moved to formal. If the product deliberately wants a casual 'sen' voice, drop every change except moderation.blockThanks (keep 'senin için gizlendi' there) and the 'çift dokun' wording.
- *Fable:* Bare imperative labels (Gönder, Oy Ver, Yorum ekle, Yenile, Paylaş, 'E-posta listesine abone ol', 'Durum değişikliklerini bana bildir') are left as is: Apple uses the bare imperative for buttons, menu items and toggle labels in Turkish.
- *Fable:* VoiceOver 'double tap' changed from 'iki kez dokun' to 'çift dokunun', the phrase iOS Turkish VoiceOver uses; from memory, not verified against a device.
- *Fable:* status.inProgress 'Sürüyor' is correct and short for a chip; 'Devam Ediyor' is the more common UI wording. Left as is. vote.dialog.notify.description paraphrases it ('üzerinde çalışılmaya başlandığında'), which is natural but long.
- *Fable:* moderation.report / reportThanks use 'Bildir' / 'bildirim'; 'bildirim' also means notification and is close to 'geri bildirim'. 'Şikâyet' would be unambiguous ('Bu şikâyeti inceleyeceğiz') but 'Bildir' is Apple's verb, so left.
- *Fable:* moderation.contactPrompt ends with a colon the English lacks, because Turkish needs the verb before the trailing email address; fine if the email follows directly after the string.
- *Fable:* moderation.reason.spam 'İstenmeyen içerik' follows Apple's 'İstenmeyen' for junk; 'Spam' is also widely understood and shorter.
- *Fable:* No entries were in state 'translated', so there were no pre-approved terms to align to. Plurals (one/other identical noun after a number), placeholders and the U+00A0 in filter.summary.join are correct.

### Ukrainian (`uk`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → відгук (відгуки); vote → голос / голосувати; comment → коментар; pending → Очікує; approved → Схвалено; in progress → У роботі; completed → Завершено; rejected → Відхилено; feature request → Запит функції (Запити функцій); bug report → Звіт про помилку (Звіти про помилки); improvement → Покращення; other → Інше.
- **Strings changed:** 6.

| Key | Before | After |
|---|---|---|
| `button.voted` | Ви проголосували | Проголосовано |
| `comment.copy` | Копіювати | Скопіювати |
| `error.conflict.message` | Конфлікт - ресурс уже існує | Конфлікт — ресурс уже існує |
| `error.feedbackLimit.message` | Цей проєкт досяг ліміту відгуків. Зверніться до власника проєкту, щоб оновити план. | Цей проєкт досяг ліміту відгуків. Зверніться до власника проєкту, щоб перейти на вищий план. |
| `error.retryButton` | Спробувати ще | Спробувати ще раз |
| `feedback.form.email.footer` | Необовʼязково - для уточнювальних запитань | Необовʼязково — для уточнювальних запитань |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Email is rendered 'Е-пошта'/'е-пошти'; Apple's Ukrainian UI often uses 'Ел. пошта'/'електронна пошта' — consistent within the catalog, left as is.
- *Opus:* accessibility.translation.translatedFromTo uses 'з мови «%1$@» на мову «%2$@»' to avoid inflecting adjectival language names (німецька); grammatical and VoiceOver-safe, kept.
- *Opus:* accessibility.voted keeps 'Ви проголосували' (spoken state, length not an issue) while button.voted is shortened to 'Проголосовано'.
- *Opus:* Plural 'other' forms ('коментаря', 'голосу') are the fractional genitive singular — correct for CLDR uk 'other'.
- *Opus:* No 'translated' entries exist for uk; all 150 entries were needs_review, so there was no prior fixed term to align to.
- *Fable:* No entries are in state `translated`; all 150 were reviewed as drafts. Plurals (one/few/many/other) are correct, including the fractional `other` form (коментаря, голосу).
- *Fable:* comment.copy: changed to Apple's «Скопіювати» from memory of the iOS uk edit menu; if the shipped iOS string is «Копіювати», revert.
- *Fable:* toolbar.share «Поширити» kept: current iOS/macOS Ukrainian uses «Поширити» (older releases used «Оприлюднити»).
- *Fable:* translation.translatedFrom is rendered «Мова оригіналу: %@» rather than «Перекладено з %@» — deliberate and correct, because the inserted language name arrives in the nominative and cannot be declined. accessibility.translation.translatedFromTo («Перекладено з мови «%1$@» на мову «%2$@»») is grammatical but stiff with adjectival language names (e.g. «з мови «німецька»»); an alternative is «Мова оригіналу: %1$@, мова перекладу: %2$@».
- *Fable:* filter.summary.filteredBy / accessibility.filter.filteredBy use «Фільтр: %@» instead of a literal 'Filtered by' — approved, avoids case agreement with inserted names.
- *Fable:* category.featureRequest «Запит функції» approved and consistent with «запит» for request in filter.empty.*; «Запит на функцію» would be slightly more idiomatic but is not required.
- *Fable:* accessibility.voted stays «Ви проголосували» (spoken VoiceOver value) while button.voted becomes «Проголосовано»; both pair fine with accessibility.notVoted «Ви не голосували».
- *Fable:* moderation.reason.harassment «Переслідування» and moderation.reason.hate «Ворожнеча» are acceptable; common platform alternatives are «Цькування» and «Мова ворожнечі».
- *Fable:* feedback.submission.disabled.message «Ви все ще можете» is a mild calque («Ви й далі можете» is more idiomatic); left as is.
- *Fable:* App is rendered «програма» (error.invalidApiKey.message), matching Apple's long-standing Ukrainian term; newer usage elsewhere prefers «застосунок».

### Vietnamese (`vi`)

- **Register:** informal (second review: n/a).
- **Terms:** feedback → phản hồi; vote → bình chọn; comment → bình luận; pending → Đang chờ; approved → Đã duyệt; in progress → Đang thực hiện; completed → Đã hoàn tất; rejected → Đã từ chối; feature request → Yêu cầu tính năng; bug report → Báo cáo lỗi; improvement → Cải tiến; other → Khác.
- **Strings changed:** 7.

| Key | Before | After |
|---|---|---|
| `accessibility.filter.filteredBy` | Lọc theo %@ | Được lọc theo %@ |
| `error.decodingError.message` | Không thể giải mã phản hồi từ máy chủ: %@ | Không thể giải mã dữ liệu trả về: %@ |
| `error.invalidResponse.message` | Phản hồi không hợp lệ từ máy chủ | Máy chủ trả về dữ liệu không hợp lệ |
| `error.rateLimited.message` | Quá nhiều yêu cầu. Vui lòng thử lại sau ít phút | Quá nhiều yêu cầu. Vui lòng thử lại sau giây lát |
| `error.unauthorized.message` | Khóa API không hợp lệ hoặc truy cập trái phép | Khóa API không hợp lệ hoặc không có quyền truy cập |
| `filter.summary.filteredBy` | Lọc theo %@ | Được lọc theo %@ |
| `translation.translatedFrom` | Dịch từ %@ | Đã dịch từ %@ |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* Register: Vietnamese iOS addresses the user as 'bạn' (neutral/informal); drafts use it consistently.
- *Opus:* No entries are in 'translated' state; glossary is set from the drafts, which are already consistent (phản hồi / bình chọn / bình luận, status names match vote.dialog.notify.description).
- *Opus:* 'yêu cầu' covers both the filter-screen 'requests' (feedback items) and HTTP requests in error.badRequest/error.rateLimited; acceptable in context but worth knowing.
- *Opus:* category.plural.* equal their singular forms: correct, Vietnamese does not mark plural on these nouns.
- *Opus:* moderation.reason.hate 'Thù ghét' is terse; 'Ngôn từ thù ghét' would be more idiomatic but longer — left as is.
- *Opus:* vote.dialog.email.placeholder localized to 'ban@email.com' — fine, but 'your@email.com' unchanged would also be acceptable.
- *Fable:* Register: Vietnamese has no T/V split in UI; the catalog consistently addresses the user as "bạn" and uses "Vui lòng"/"Hãy", matching Apple's Vietnamese UI. Marked n/a.
- *Fable:* No entries are in state 'translated' in this locale; all 150 were reviewed as drafts.
- *Fable:* "phản hồi" means both 'feedback' (the item) and a server 'response'. error.decodingError.message disambiguates with "từ máy chủ" (slight addition, acceptable); error.invalidResponse.message does likewise. Left as is.
- *Fable:* "yêu cầu" covers both user 'requests' (filter.empty.*, Yêu cầu tính năng) and HTTP 'request' (error.badRequest, error.rateLimited). Unavoidable in Vietnamese; left as is.
- *Fable:* comment.author.team = "Nhóm" is correct but generic; "Đội ngũ" would read more clearly as 'the app's team' in a byline. Not changed (taste).
- *Fable:* "Tùy chọn" for Optional follows Apple usage but can also mean 'Options'; for the standalone VoiceOver value accessibility.form.optional, "Không bắt buộc" would be unambiguous. Not changed.
- *Fable:* Singular and plural category names are identical (Yêu cầu tính năng / Báo cáo lỗi / Cải tiến / Khác), which is correct: Vietnamese has no plural inflection.
- *Fable:* vote.dialog.email.placeholder localized to "ban@email.com" (unaccented 'bạn'); acceptable, English placeholder would also be fine.
- *Fable:* translation.translatedFrom: %@ is a localized language name; if the SDK supplies it capitalized ("Tiếng Đức") the mid-phrase capital is slightly off but harmless.

### Chinese (Traditional) (`zh-Hant`)

- **Register:** formal (second review: formal).
- **Terms:** feedback → 意見回饋; vote → 投票 / 票; comment → 留言; pending → 待處理; approved → 已核准; in progress → 進行中; completed → 已完成; rejected → 已拒絕; feature request → 功能請求; bug report → 錯誤回報; improvement → 改進建議; other → 其他.
- **Strings changed:** 3.

| Key | Before | After |
|---|---|---|
| `error.tierUpgradeRequired.message` | 此資料僅適用於付費方案 | 此資料僅限付費方案使用 |
| `sort.comments` | 留言 | 留言數 |
| `vote.dialog.notify.description` | 此意見回饋獲得核准、進行中或已完成時，您會收到電子郵件。 | 當此意見回饋的狀態變為已核准、進行中或已完成時，以電子郵件通知您。 |

**Open doubts and observations** (left unchanged unless the table above says otherwise):

- *Opus:* No entries are in the translated state; all 150 are needs_review, so the glossary is set by these drafts.
- *Opus:* Platform terms match Apple zh-TW: 好 (OK), 拷貝 (Copy), 再試一次, 重新整理, 分享, 檢舉, 封鎖, 點兩下來… (VoiceOver hints).
- *Opus:* error.tierUpgradeRequired.message 「此資料僅適用於付費方案」is acceptable; 「此資料僅限付費方案使用」 would read slightly more naturally. Left as is.
- *Opus:* feedback.detail.comments.add uses ASCII '...' like the English source; Apple zh-TW would normally use '…'. Left as is.
- *Opus:* moderation.reason.hate 「仇恨」 is terse; 「仇恨言論」 is the more common report-reason wording, but it adds meaning, so left as is.
- *Fable:* All 150 entries are needs_review; no translated entries to align against. Draft is consistent: 意見回饋 / 投票·票 / 留言 / 請求, formal 您 throughout, Apple Taiwan terms (取消, 分享, 拷貝, 好, 再試一次, 重新整理, 檢舉, 封鎖, 點兩下來…).
- *Fable:* feedback.detail.submitted「提交於 %@」: fine if %@ is an absolute date; if it is a relative time (e.g. 3 天前) 「%@提交」 would read more naturally. Left as is because the comment does not say which.
- *Fable:* category.improvement / category.plural.improvement「改進建議」adds 'suggestion' to 'Improvement'; natural as a category label and parallel to 功能請求/錯誤回報, so kept. Shorter alternative: 「改進」.
- *Fable:* mailingList.optIn「郵件清單」is understandable; Apple Taiwan has no fixed term (郵寄名單 is also common). Kept.
- *Fable:* moderation.reason.hate「仇恨」is a literal one-word label; 「仇恨言論」is the more usual report-reason wording in Taiwan but narrows to speech. Kept.
- *Fable:* Half-width ' - ' and '...' mirror the English source (feedback.form.email.footer, error.conflict.message, feedback.detail.comments.add); full-width 「－」/「⋯」 would be more typographically native but not wrong.
