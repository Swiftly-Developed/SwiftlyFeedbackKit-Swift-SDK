# Changelog

All notable changes to FeedbackKit will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [2.3.4] - 2026-12-08

### Added

- **`SubmitFeedbackView(title:)`** opens the form with its title filled in, for a request that starts from a specific place in the app (for example "Printer: Brother QL-1110"). The person can still edit it. Additive: the existing initializer is unchanged.

## [2.3.3] - 2026-12-05

### Changed

- **Every translation is reviewed.** All 5,212 strings that were still marked `needs_review`, across 40 languages, were checked for meaning, Apple's platform terms, one term per concept, placeholders, plural forms, register and length, and are now marked `translated`. 347 of them changed wording. Examples: Turkish now addresses the user formally, as iOS does; Catalan and Lithuanian use one term per concept; Russian and Polish no longer put a language name in the wrong grammatical case; and Arabic plural forms now always show the count. `es-419` is still an exact copy of `es-US`. The full record, with every change and each language's open questions, is in [`docs/translations-review-2026-12-05.md`](docs/translations-review-2026-12-05.md). No API changes.

### Fixed

- The Simplified Chinese list title read 反馦 instead of 反馈 (feedback). Two Korean strings had typos: the empty list's description (첨 → 첫) and the rejection reason title (거b → 거부).

## [2.3.2] - 2026-12-05

### Added

- **Latin American Spanish (`es-419`).** Every string has the same text as Spanish (United States), `es-US`, including plurals. iOS resolves es-MX, es-AR, es-CO and the other Latin American regions to `es-419` and never to `es-US`, so until now those users saw Spain Spanish (`es`). The SDK now ships 41 languages. No API changes.

## [2.3.1] - 2026-12-05

### Added

- **29 more languages.** The SDK's String Catalog now also ships Bulgarian, Catalan, Croatian, Czech, Danish, Dutch, Estonian, Basque, Finnish, French (Canada), Galician, Greek, Hungarian, Irish, Latvian, Lithuanian, Maltese, Norwegian Bokmål, Polish, Portuguese (Portugal), Romanian, Slovak, Slovenian, Spanish (United States), Swedish, Traditional Chinese, Turkish, Ukrainian and Vietnamese (`bg`, `ca`, `hr`, `cs`, `da`, `nl`, `et`, `eu`, `fi`, `fr-CA`, `gl`, `el`, `hu`, `ga`, `lv`, `lt`, `mt`, `nb`, `pl`, `pt-PT`, `ro`, `sk`, `sl`, `es-US`, `sv`, `zh-Hant`, `tr`, `uk`, `vi`). Every string is translated, with each language's plural forms. An app that already localizes into one of these languages no longer needs its own copy of the SDK's strings. The eleven existing languages are unchanged. The new translations are marked `needs_review` in the catalog, as the existing ones are.

## [2.3.0] - 2026-11-03

**Check before you upgrade.** Four changes behave differently with no code change on your side: the one-argument `configure(with:)` now talks to production, a feedback row on iOS and visionOS loses its "⋯" button, the moderation contact moves into the list as its last row, and the Showcase vote count no longer uses tabular digits. Each is described below. Nothing is removed or renamed.

### Added

- **`FeedbackListView(…, title:)`** (default `nil`, which keeps the localized "Feedback"): the text on the list's navigation bar. A `navigationTitle` applied outside the view does not replace the list's own. Pass text already localized for your app.
- **`SwiftlyFeedback.registerPayment(_:)`**: an `async throws` way to send a payment, or `nil` to clear it, and find out whether the server stored it. `updateUser(payment:)` still returns nothing and only logs a failure, such as a 401 for a bad key.
- **`SwiftlyFeedbackTheme.voteCountOnPrimaryColor` and `voteCountColor`**: the Showcase vote count's colour on a voted and an unvoted capsule. The defaults, white and your primary color, look the same as before. Set them when your primary color is too light for white text.
- **`deleteComment(_:from:)`**: deletes the current user's own comment. The server refuses another user's comment or a staff reply.

### Changed

- **A feedback row has one trailing affordance on iOS and visionOS.** The list's disclosure indicator stays and the row's "⋯" button is gone. Report and Block moved to the row's context menu (touch and hold), and stay in the detail screen's toolbar. macOS is unchanged.
- **The list's search field uses the system's "Search" prompt.** "Search Feedback" clipped at larger text in the width of iPad's list column.
- ⚠️ **Behaviour change: `SwiftlyFeedback.configure(with:)` now talks to production.** The one-argument call used to send your API key to `http://localhost:8080` and now uses `https://api.prod.getfeedbackkit.com`, as the JavaScript, Flutter and Kotlin SDKs do. If you develop against a local server with this call, change it to `SwiftlyFeedback.configure(environment: .local, key: "your_key")`, or your local builds will reach production. `configure(with:baseURL:)`, `configure(environment:key:)` and `configureAuto` are unchanged.
- **The Showcase vote count no longer uses tabular digits.** Digit widths in the count can differ slightly from before, so a count can shift by a fraction of a point when it changes. The accessibility contrast audit failed the count while it used them. On macOS, the time under a comment bubble no longer uses them either.

### Fixed

- Listing feedback or comments can no longer send requests without end when a proxy or cache returns a stale or incomplete page. If a later page's number is missing or is not the page requested, the list stops and returns the rows it already has, and it never follows more than 100 further pages. When either happens, the SDK logs one warning with the path and the two page numbers.
- **The moderation contact no longer sits on top of rows.** A populated list now shows it as its last row, so it scrolls with the rows and clears the tab bar. Screens with no rows still pin it at the bottom. Its text is also darker, with the address underlined, to pass the contrast audit.
- **macOS accessibility.** The list's outline and comment field have names, and a row's link reports a role.
- **A second vote tap no longer races the first.** The list and the detail screen ignore further taps on an item until its vote request finishes. If the server answers 409 because the vote already exists, the item refreshes instead of showing an error.
- **macOS feedback detail accessibility.** A comment bubble now reports a role and keeps its "sender, text, time" name. The status name, category and date in the header use the primary text colour, to pass the contrast audit.
- **macOS submit form.** The small notes under the fields use the primary text colour, to pass the contrast audit. iOS and visionOS are unchanged.

## [2.2.1] - 2026-10-30

### Fixed

- **A view created before `configure` finishes now works.** `FeedbackListView`, `FeedbackDetailView` and `SubmitFeedbackView` read `SwiftlyFeedback.current` once, at creation, and kept the `nil`, so a list built at launch, as a `TabView` builds its tabs, stayed blank for the life of the app with no request and no error. The list and the comments now load by themselves when configuration finishes, showing the skeleton meanwhile, and a submit waits for the client. If nothing configures the SDK within 10 seconds, the list shows Retry and the detail and submit screens show an error, and the SDK logs the cause. An explicitly passed client still wins.

## [2.2.0] - 2026-10-27

All FeedbackKit SDKs (Swift, JS, React Native, Kotlin, Flutter) now share one version number. The Vapor SDK keeps its own versioning. This release jumps from 1.3.0 to 2.2.0 to align; the public API change is additive, but update SwiftPM requirements pinned to `from: "1.x"`. Includes the comment chat accessibility changes from #997.

### Added

- **`ChatBubbleRow(…, showsOutgoingSenderName:)`** (default `false`): names outgoing runs too. The SDK's comment chat sets it for staff replies; existing callers are unchanged.

- **Content moderation on the feedback board.** `reportFeedback(id:reason:)`, `reportComment(id:on:reason:)`, and `blockUser(id:)` on `SwiftlyFeedback`, plus `ContentReportReason`, `ModerationAcknowledgement`, `ModerationBoardEvent`, and `BoardModerationContact`. Each post and comment offers Report (with a reason) and Block user. A block hides that person's posts and comments for the reader who blocked them. The board shows a contact address (`SwiftlyFeedbackConfiguration.moderationContactEmail`, default `moderation@getfeedbackkit.com`). The server refuses objectionable text before it is stored; `SwiftlyFeedback.localizeModeration` turns that token into a localized sentence. Existing `FeedbackListView` and `FeedbackDetailView` initializers stay source-compatible.

### Changed

- **The board's default moderation contact is now `moderation@getfeedbackkit.com`** (was `info@swiftly-developed.com`). `BoardModerationContact.defaultAddress` and the default `SwiftlyFeedbackConfiguration.moderationContactEmail` both change, so a board that never set `moderationContactEmail` shows the new address. Set `moderationContactEmail` to keep a different one.
- The contact addresses in the repository docs are now getfeedbackkit.com aliases: security@ in `SECURITY.md`, support@ in `SUPPORT.md`, hello@ in `CODE_OF_CONDUCT.md` and developers@ in `CONTRIBUTING.md`.
- **On macOS, Escape in the vote sheet is Skip**: it closes the sheet and votes without an email. Before, Escape closed the sheet and cast no vote, although Skip carries the cancel shortcut.
- **On macOS, the comment chat names staff replies "Admin"**, above the first bubble of each run, as it names users "User". VoiceOver now reads the sender name on the first bubble of each run; it read neither before.
- **`ChatBubbleRow.accessibilityText` reads "sender, text, time"** (was "sender, time, text"), the order a sighted reader takes the bubble in. The property's name and type are unchanged. A host that combines the bubble's children now hears the time too: it was hidden from VoiceOver before.

### Fixed

- **A chat bubble's sender address no longer hyphenates inside its domain.** `ChatBubbleRow` drew "sam.okafor@northwind.app" as "sam.okafor@north- / wind.app" when it did not fit. It now stays on one line when it fits and otherwise breaks after the `@`, at every Dynamic Type size, without truncating.
- **On macOS, each comment in the chat offers Copy**, in its context menu and as a VoiceOver action. It copies the text the bubble shows, translated or original.
- **Voting from the list updates the row.** The list now writes the server's vote answer onto the row, as the detail screen does, instead of discarding it and reloading. A list read that lagged the vote put the old count back.
- **Voting from a Classic row works on macOS.** The vote button now sits beside the row's link instead of inside its label, where the list took the click and VoiceOver never reached the button. Showcase rows already did this.
- **The macOS vote sheet's Skip button is a standard push button.** It was drawn as a pale pill in the host tint beside the prominent Vote button.
- **`FeedbackListView(embedsNavigationStack: false)` adds no navigation container at regular width either.** It dropped its own stack only at compact width and still built a split view on iPad, which inside the host's split and stack hid the list behind a second Show Sidebar button. A host that passes `false` now gets the bare list at every width; the default (`true`) is unchanged.
- **On macOS, the Classic vote count sits centered under its chevron.** The count took the whole 44-point column in a list row and drew from the leading edge, so "128" ran out of the box.

## [1.3.0] - 2026-10-14

This release was first tagged 3.0.0 on 14 October 2026 and was renumbered 1.3.0 on 17 October 2026.

1.3.0 contains source-breaking changes despite the minor version number. See [MIGRATION.md](MIGRATION.md).

The feedback list's Showcase look, from spec [`FEEDBACK01`](../docs/specs/FEEDBACK01.md). The changes listed under "Also first shipped in 1.3.0" below break source compatibility with the `1.2.0` tag — Swift 6 language mode, main-actor `config` / `theme` / `shared`, new `SwiftlyFeedbackError` cases, and the removal of the public `Strings` enum. [MIGRATION.md](MIGRATION.md) covers the upgrade. The Showcase list itself is additive, and the one deprecated property keeps compiling.

### Added

- **`configuration.listStyle`** (`FeedbackListStyle`): `.showcase`, the default, draws each request as its own card with a status eyebrow, the whole description, a category and comment footer, and a vote capsule. `.classic` keeps the 1.2 list.
- **Sort & Filter menu.** The toolbar menu now holds Sort By, a Filter section with Status and Category pickers, the translation-target picker, and Clear Filters while filtered. While a filter is active the icon fills, the button takes the prominent style, and its accessibility value reads "Filtered by …".
- **"Filtered by … Clear" row** at the top of a filtered list, in both styles, and a "No Matching Requests" state with Clear Filters when the filters leave nothing.
- **`configuration.buttons.categoryFilter.display`** (default `true`) gates the Category picker, as `statusFilter` gates Status.
- 19 strings for the menu, the filter row, the filtered-empty state, and VoiceOver, in all eleven locales.

### Changed

- **Showcase is the default list.** Set `configuration.listStyle = .classic` to keep the previous look. The detail screen, the submit form, and the vote dialog are unchanged.
- **Status and category filters run on the device.** The list loads once and filters the loaded rows, so changing a filter no longer refetches. `getFeedback(status:category:)` still sends server-side filters for direct API callers.
- **Closed requests show their vote count as text** in the Showcase list, with "Voting is closed" read by VoiceOver, instead of a disabled button.
- In the Showcase list the category is plain text. `appearance.categoryColors` keeps colouring Classic rows and the detail screen.
- **The list draws with system colours and the host's colours as set.** `primaryColor` and the status colours are never altered. Supporting text (the description, the footer facts, a closed count, the "Filtered by" sentence) uses the system secondary style, and the vote capsule sits on a system fill. These adapt to light mode, dark mode and Increase Contrast on their own. The vote control's chevron on Classic rows and the detail screen uses the system accent again when `primaryColor` is `.default`, instead of a fixed blue.
- **The vote hint matches what a tap does.** When votes cannot be removed, a voted control is announced as "You've voted. Votes can't be removed" instead of offering to remove the vote. This applies to the list, the Classic row, and the detail screen.
- The Improvement category glyph is `slider.horizontal.3`, so it no longer looks like the vote arrow.

### Deprecated

- `configuration.expandDescriptionInList`. It has no effect: both list styles show the whole description. Removed in the next major release.

Also first shipped in 1.3.0 (drafted earlier under the untagged 1.1.2 and 2.0.0-unreleased draft headings, never tagged):

> The metrics endpoints are not on every server yet. Measured 2026-10-14: the development and testflight APIs serve `/api/v1/metrics/summary`, and the production API answers `404` while its `/health` answers `200`. Metrics calls against production fail until that server deploy lands.

#### Added

- **Metrics.** Four read-only operations on the `SwiftlyFeedback` facade — `metricsSummary`, `metricsTimeseries`, `metricsBreakdown` and `metricsEvents` — reporting aggregate usage for the project the API key identifies, plus the models behind them (`MetricsMeta`, `MetricSummary`, `MetricSeries`, `MetricSeriesPoint`, `MetricBreakdown`, `MetricBreakdownItem`, `MetricEventList`) and the typed vocabularies `MetricMeasure`, `MetricGranularity`, `MetricDimension`, `MetricEventScope`, `PredefinedEventName` and `MetricsErrorCode`. Measure values are read through an optional-returning subscript (`summary[.feedbackCount]`) because the server's `values` map is sparse by design — a breakdown's overflow row omits `uniqueEventUsers` entirely. No UI ships with this: the four calls are data, and presentation is the host app's. See the README's Metrics section for the empty-bucket shape, the Free-tier `200`, and the incremental-sync pattern.
- **String catalog plugin.** `GenerateStringCatalogSymbols` generates the package's localized symbols at build time. Xcode asks the host to trust the plugin once. A non-interactive `xcodebuild` passes `-skipPackagePluginValidation`.

#### Changed

- **Swift 6 language mode.** `Package.swift` sets `swiftLanguageModes: [.v6]`. Deployment targets are unchanged (iOS 26, macOS 26, visionOS 26).
- **Configuration is main-actor isolated.** `SwiftlyFeedback.configuration`, `SwiftlyFeedback.appearance`, and `SwiftlyFeedback.current` replace the `nonisolated(unsafe)` `config`, `theme`, and `shared` storage. The old names still compile as deprecated shims that forward to the new properties, so an existing `SwiftlyFeedback.config.allowUndoVote = false` keeps working and warns. Call the new properties from the main actor. See [MIGRATION.md](MIGRATION.md).
- Documented metrics windows are Free 30 days, Pro 90 days and Team 365 days. The SDK still reads `retentionWindowDays` from the response; it does not hardcode them. A Pro request wider than 90 days comes back clamped at `200`, the same way a Free request wider than 30 days already did.
- **Breaking (behavioural):** three arms of the HTTP-status → `SwiftlyFeedbackError` map move, and a host app that switches exhaustively will see the difference. A **403** carrying the shared middleware's body — a role, access or suspension refusal — was `serverError(statusCode: 403)` and is now `forbidden(message:)`. A **429** was `serverError(statusCode: 429)` and is now `rateLimited(message:)`, so a host app can back off instead of treating a rate limit as a server fault. A **403** carrying the metrics envelope's `METRICS_MEASURE_REQUIRES_BEARER` code is now `measureNotAvailable(measure:message:)`, naming the measure the server refused. The **402** arm is deliberately unmoved: the new `tierUpgradeRequired(code:message:)` is keyed on the envelope's `error.code`, not on the status, so every 402 the feedback, project and member caps raise keeps `feedbackLimitReached(message:)`.
- The error decoder now handles **both** body shapes the server produces — the metrics envelope, where `error` is an object carrying `code`/`message`/`field`, and the shared middleware's, where `error` is a boolean alongside `reason` — branching on which decode succeeded rather than on the status code, because 403 arrives in both. Message extraction keeps its shipped precedence (`reason` before `message`, with a non-JSON body passing through raw); the envelope's `error.message` is appended as a third source, never inserted ahead of the two.

#### Fixed

- **`updateUser(customID:)` now changes the id on the live client.** The custom id was written to the Keychain, then registration kept sending the id captured at `configure`. Later feedback, votes, comments, and events stayed on the anonymous id until the next launch. A custom id set while configuration is still resolving is applied when the client is published, and an iCloud lookup that is in flight no longer overwrites a custom id stored during that wait. The iCloud lookup gives up after 3 seconds so an offline CloudKit call cannot leave `current` nil. Present since `1.0.0`.
- **Logs no longer include the API key or personal data.** Request and response bodies (email, user id, MRR) were written to OSLog, and a decode failure logged the payload. Logs now carry the method, path, and status only. Present since `1.0.0`.
- **Offline and timeout failures surface as `SwiftlyFeedbackError.networkError`.** Transport errors were rethrown as `URLError`, so the documented `networkError` case never matched. Each request now times out after 30 seconds. The client does not retry: a retried submit or vote would be sent twice. Present since `1.0.0`.
- **An unknown feedback status no longer blanks the list.** One undecodable row used to fail the whole `[Feedback]` decode. That row is dropped and the rows this build understands, including `testflight`, are returned. A fetch of that single item still throws `decodingError`. Dates accept whole-second ISO-8601 and the same instant with fractional seconds. A payload that omits fields added after `1.0.0` (`is_hidden_over_limit`, roadmap, sync state) still decodes. The list failure was present since `1.0.0`. The server's encoder does not currently emit fractional seconds; accepting them keeps a future encoder from dropping those rows.
- **DocC samples and the README samples match the API.** The configuration overview called the property `configurationuration`. The vote sample read `voteCount` on an optional `VoteResult`. The error-handling sample's typed `catch` was not exhaustive under Swift 6.
- **The SDK's feedback filters never reached the server.** `getFeedback(status:)` and `getFeedback(category:)` built a query string and appended it to the request path, and `URL.appendingPathComponent` percent-escapes `?` to `%3F` — so the whole thing became one path segment, the request named a route that does not exist, the server answered **404**, and the SDK surfaced `SwiftlyFeedbackError.notFound`. Every non-`nil` filter selection was affected, including the status filter in `FeedbackListView`'s own toolbar; the unfiltered default appended nothing and worked, which is why this survived. Query building now goes through `URLComponents`/`URLQueryItem` with `+` escaped to `%2B` (the server's form parser rewrites a literal `+` to a space before decoding), so event names and filter values containing `&`, `#`, `+` or `%` now arrive intact. Query-less requests are byte-identical to before.

#### Removed

- **Breaking:** the public `Strings` enum. Every `Strings.*` member from 1.1.1 is gone, including `Strings.feedbackDetailTitle` and `Strings.commentsTitle`. Hosts override copy through string catalog keys. The detail screen titles itself with the feedback item's title. The comments header is a pluralized catalog string inside the package.

## [1.2.0] - 2026-10-14

This release was first tagged 2.0.0 on 14 October 2026 and was renumbered 1.2.0 on 17 October 2026.

1.2.0 contains source-breaking changes from 1.1.1 despite the minor version number: it removes and renames public API. See [MIGRATION.md](MIGRATION.md).

### Added

- Reader-side on-device translation of feedback content (iOS and macOS): titles, descriptions, rejection reasons, and comments written in another language are translated toward the device locale, with a per-item "Translated from ⟨language⟩" affordance and Show original / Show translation toggle on list cards, the detail header, and comment rows. Original text always paints first; translations never block rendering; failures fall back silently to the original. The affordance is absent — never disabled — on visionOS and for unsupported language pairs. Controlled by the `translationEnabled` configuration knob (default on), backed by internal infrastructure (source-language detection, per-source batching, in-memory caching — never persisted).
- Feedback list search: a search field with free-text matching over titles and descriptions plus suggested status and category tokens, and a dedicated "no results" empty state with a clear-search action.
- Feedback list loading and error states: a skeleton placeholder during initial loads (with a 150 ms no-flash grace), a refresh indicator for programmatic refreshes over a populated list, an inline error state with Retry, and a dedicated invalid-API-key screen with Retry.
- The list's sort selection now persists across launches (stored in `UserDefaults`), and a comment-count sort option joins votes/newest/oldest.
- Mailing-list sub-toggles (operational / marketing emails) are now offered when voting from the feedback list, matching the detail screen.
- Accessibility hints and labels on the vote dialog: the email field carries an accessible name, and the notify and mailing-list sub-toggles carry VoiceOver hints.

### Changed

- `SwiftlyFeedbackError` now provides localized, user-presentable descriptions for its eight presentable cases (invalid response, bad request, unauthorized, not found, conflict, server error, network error, decoding error) instead of raw enum text.
- Vote and comment counts shown by the SDK's views are pluralized via the String Catalog (correct singular/plural in every shipped locale).
- **Behavioural note for hosts:** `Feedback`'s `==` and `hash(into:)` now compare full content (title, description, status, votes, …), not just `id`. Code that relied on identity-only equality — e.g. treating a re-fetched, edited item as "equal" — will now see content changes as inequality.

- One `VoteDialogView` replaces the two per-surface vote-dialog copies (list and detail); both surfaces now share the same dialog body and presentation.
- **Breaking:** `StatusColors` and `CategoryColors` properties (and `color(for:)`) now expose `ThemeColor` instead of `Color`, so status and category badges adapt to light/dark mode. Migration: wrap literals — `= .gray` becomes `= .color(.gray)` — or adopt `.adaptive(light:dark:)` for per-scheme values.
- **Breaking:** `SegmentedControlConfiguration` is renamed `StatusFilterConfiguration`, and `config.buttons.segmentedControl` is renamed `config.buttons.statusFilter`. It gates the status Picker in the list's toolbar filter menu — there is no segmented control.
- `ThemeColor` now conforms to `Equatable` and `Hashable`.
- Feedback detail: the navigation bar now shows the feedback item's own title (instead of a generic "Details"), with a Share toolbar action and, on macOS, a comments Refresh button (⌘R). Comments support pull-to-refresh, load as redacted placeholder rows instead of a spinner, show a dedicated empty state once the first fetch completes, and the section header uses a localized plural comment count.
- Feedback detail now uses native list controls: an inset list with labeled status and category rows, a compact bordered vote button, a `ContentUnavailableView` empty state for comments, and a system comment field — replacing the custom cards, capsule badges and full-width vote box.
- Submit feedback: all form fields are disabled while a submission is in flight, and while the form is invalid a caption under the description field (iOS) / form grid (macOS) states which required field is missing — the same reason is read by VoiceOver on the Submit button's hint.

### Fixed

- The feedback list no longer redraws in a loop when it reads cached translations, which could keep the main thread busy and stop a feedback submission from being sent. View-path cache reads no longer publish an Observation change.

### Removed

- **Breaking:** `Strings.feedbackDetailTitle` and `Strings.commentsTitle` (and their catalog keys) — the detail screen now titles itself with the feedback item's title and renders its comments header via the pluralized `Strings.commentsCount(_:)`.
- **Breaking:** `theme.secondaryColor` and `theme.tertiaryColor` (never read by any view).
- **Breaking:** `AddButtonConfiguration.bottomPadding` (never read by any view).
- The unused row struct in the row-view file; the card-based row is the one the list renders.
- Two callerless HTTP verbs on the internal client: the PATCH verb and the body-less DELETE overload.

## [1.1.1] - 2026-04-24

### Fixed

- Fully-qualified all `@Environment(\.…)` uses in SwiftUI views as `@SwiftUI.Environment(\.…)` to avoid an ambiguity introduced by Swift 6.2 / Xcode 26 where the SDK's own `Environment` type could shadow `SwiftUI.Environment`. Consumers can now build against Xcode 26 without `ambiguous use of 'Environment'` errors.

## [1.1.0] - 2026-04-15

### Added

- CONTRIBUTING.md with contribution guidelines
- SECURITY.md with vulnerability reporting policy
- CODE_OF_CONDUCT.md (Contributor Covenant v2.1)
- Package.swift metadata comment block

### Changed

- Standardized documentation across all FeedbackKit SDKs

## [1.0.0] - 2026-01-13

### Added

#### Core Features
- **FeedbackListView** - Ready-to-use SwiftUI view displaying all feedback with sorting and filtering
- **SubmitFeedbackView** - Form for users to submit new feedback with title, description, category, and optional email
- **FeedbackDetailView** - Detailed view showing feedback information, vote button, and comments
- **FeedbackRowView** - Reusable row component for displaying feedback in lists

#### Voting System
- Upvote/downvote functionality with `vote(for:)` and `unvote(for:)` methods
- Configurable undo vote behavior via `allowUndoVote`
- Vote count display with `showVoteCount` toggle

#### Voter Email Notifications
- Optional email collection when voting for status change notifications
- `userEmail` configuration for pre-setting user email
- `showVoteEmailField` to control email dialog display
- `voteNotificationDefaultOptIn` for default toggle state
- `onUserEmailChanged` callback for syncing email back to host app
- One-click unsubscribe via unique permission keys

#### Comments
- View comments on feedback items
- Add comments via `addComment(to:content:)`
- Configurable visibility with `showCommentSection`

#### Configuration
- `SwiftlyFeedback.configure(with:)` for localhost development
- `SwiftlyFeedback.configureAuto(with:)` for automatic environment detection
- `SwiftlyFeedback.configure(with:baseURL:)` for custom server URLs
- Feature toggles for UI elements (badges, buttons, form fields)
- `allowFeedbackSubmission` with custom disabled message for paywalls

#### Theming
- `SwiftlyFeedbackTheme` for customizing colors
- `ThemeColor` enum supporting light/dark mode adaptation
- Per-status color customization via `StatusColors`
- Per-category color customization via `CategoryColors`
- Full dark mode support

#### User Identification
- Automatic unique user ID generation stored in Keychain
- Custom user ID support via `updateUser(customID:)`
- MRR tracking with `updateUser(payment:)` supporting weekly, monthly, quarterly, and yearly subscriptions

#### Event Tracking
- Automatic view tracking for SDK screens
- Custom event tracking via `SwiftlyFeedback.view(_:properties:)`
- Configurable with `enableAutomaticViewTracking`

#### Error Handling
- `SwiftlyFeedbackError` enum with typed errors:
  - `invalidResponse`, `badRequest`, `unauthorized`, `invalidApiKey`
  - `notFound`, `conflict`, `serverError`, `networkError`
  - `decodingError`, `feedbackLimitReached`

#### Platform Support
- iOS 26.0+
- macOS 26.0+ with keyboard shortcuts (Command+Return to submit)
- visionOS 26.0+

#### Developer Experience
- OSLog-based logging with configurable `loggingEnabled`
- Thread-safe API client using Swift actors
- Full Swift 6 concurrency support with `Sendable` conformance

### Models
- `Feedback` - Core feedback model with status, category, votes, and metadata
- `FeedbackStatus` - Enum: pending, approved, in_progress, testflight, completed, rejected
- `FeedbackCategory` - Enum: featureRequest, bugReport, improvement, other
- `Comment` - Comment model with author and timestamp
- `VoteResult` - Vote operation response with updated counts

[1.3.0]: https://github.com/Swiftly-Developed/SwiftlyFeedbackKit/releases/tag/1.3.0
[1.2.0]: https://github.com/Swiftly-Developed/SwiftlyFeedbackKit/releases/tag/1.2.0
[1.1.1]: https://github.com/Swiftly-Developed/SwiftlyFeedbackKit/releases/tag/1.1.1
[1.1.0]: https://github.com/Swiftly-Developed/SwiftlyFeedbackKit/releases/tag/1.1.0
[1.0.0]: https://github.com/Swiftly-Developed/SwiftlyFeedbackKit/releases/tag/1.0.0
