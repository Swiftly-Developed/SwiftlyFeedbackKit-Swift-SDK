import Foundation
import Testing

/// Every key in the SDK's String Catalog is translated into every shipped locale, keeps its
/// format specifiers in the English order, and carries the plural forms each locale needs.
///
/// Read from the catalog file as data, so the result does not depend on the machine's locale
/// (`String(localized:)` returns the key under `swift test`, which never compiles the catalog).
@Suite("String Catalog locale coverage")
struct CatalogLocaleCoverageTests {

    /// The eleven locales shipped through 2.3.0.
    static let originalLocales: [String] = [
        "en", "ar", "de", "es", "fr", "it", "ja", "ko", "pt-BR", "ru", "zh-Hans",
    ]

    /// The 29 locales added in 2.3.1, and `es-419` added in 2.3.2.
    static let addedLocales: [String] = [
        "bg", "ca", "cs", "da", "el", "es-419", "es-US", "et", "eu", "fi", "fr-CA", "ga", "gl", "hr", "hu",
        "lt", "lv", "mt", "nb", "nl", "pl", "pt-PT", "ro", "sk", "sl", "sv", "tr", "uk", "vi",
        "zh-Hant",
    ]

    static let allLocales: Set<String> = Set(originalLocales + addedLocales)

    /// The CLDR plural categories that integer counts reach in each added locale. A plural
    /// entry must provide at least these, plus `other`.
    static let requiredPluralCategories: [String: Set<String>] = [
        "bg": ["one"], "ca": ["one"], "cs": ["one", "few"], "da": ["one"], "el": ["one"],
        "es-419": ["one"], "es-US": ["one"], "et": ["one"], "eu": ["one"], "fi": ["one"], "fr-CA": ["one"],
        "ga": ["one", "two", "few", "many"], "gl": ["one"], "hr": ["one", "few"], "hu": ["one"],
        "lt": ["one", "few"], "lv": ["zero", "one"], "mt": ["one", "two", "few", "many"],
        "nb": ["one"], "nl": ["one"], "pl": ["one", "few", "many"], "pt-PT": ["one"],
        "ro": ["one", "few"], "sk": ["one", "few"], "sl": ["one", "two", "few"], "sv": ["one"],
        "tr": ["one"], "uk": ["one", "few", "many"], "vi": [], "zh-Hant": [],
    ]

    struct Entry: Sendable, CustomStringConvertible {
        let key: String
        let localizations: [String: Localization]
        var description: String { key }
    }

    enum Localization: Sendable {
        case single(String)
        case plural([String: String])

        var values: [String] {
            switch self {
            case let .single(value): [value]
            case let .plural(forms): Array(forms.values)
            }
        }
    }

    static func loadEntries() throws -> [Entry] {
        let data = try Data(contentsOf: StringCatalogReader.catalogURL)
        let root = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        let strings = try #require(root["strings"] as? [String: Any])
        return try strings.keys.sorted().map { key in
            let entry = try #require(strings[key] as? [String: Any])
            let raw = entry["localizations"] as? [String: Any] ?? [:]
            var localizations: [String: Localization] = [:]
            for (locale, value) in raw {
                let body = try #require(value as? [String: Any])
                if let unit = body["stringUnit"] as? [String: Any], let text = unit["value"] as? String {
                    localizations[locale] = .single(text)
                } else if
                    let variations = body["variations"] as? [String: Any],
                    let plural = variations["plural"] as? [String: Any]
                {
                    var forms: [String: String] = [:]
                    for (category, form) in plural {
                        let unit = (form as? [String: Any])?["stringUnit"] as? [String: Any]
                        forms[category] = unit?["value"] as? String ?? ""
                    }
                    localizations[locale] = .plural(forms)
                }
            }
            return Entry(key: key, localizations: localizations)
        }
    }

    static let entries: [Entry] = (try? loadEntries()) ?? []

    /// Format specifiers in order of appearance, `%%` excluded.
    static func specifiers(in value: String) -> [String] {
        let pattern = #"%(?:\d+\$)?[-+ #0]*\d*(?:\.\d+)?(?:ll|l|h|hh|z|t|j|q|L)?[@dDiuUxXoOfeEgGcCsSaAp]"#
        let regex = try! NSRegularExpression(pattern: pattern)
        let stripped = value.replacingOccurrences(of: "%%", with: "")
        let range = NSRange(stripped.startIndex..., in: stripped)
        return regex.matches(in: stripped, range: range).map { String(stripped[Range($0.range, in: stripped)!]) }
    }

    @Test("The catalog was read")
    func catalogWasRead() throws {
        #expect(try Self.loadEntries().count >= 150)
    }

    @Test("Every key has a non-empty value in every shipped locale", arguments: CatalogLocaleCoverageTests.entries)
    func everyLocaleIsPresent(_ entry: Entry) {
        let missing = Self.allLocales.subtracting(entry.localizations.keys).sorted()
        #expect(missing.isEmpty, "\(entry.key) is missing \(missing)")
        for (locale, localization) in entry.localizations {
            let values = localization.values
            #expect(!values.isEmpty && values.allSatisfy { !$0.isEmpty }, "\(entry.key) is empty in \(locale)")
        }
    }

    @Test("Every added locale keeps the English format specifiers in order", arguments: CatalogLocaleCoverageTests.entries)
    func specifiersMatchEnglish(_ entry: Entry) throws {
        let english = try #require(entry.localizations["en"])
        let expected: [String] = switch english {
        case let .single(value): Self.specifiers(in: value)
        case let .plural(forms): Self.specifiers(in: forms["other"] ?? "")
        }
        for locale in Self.addedLocales {
            guard let localization = entry.localizations[locale] else { continue }
            for value in localization.values {
                #expect(Self.specifiers(in: value) == expected, "\(entry.key) in \(locale): \(value) — expected \(expected)")
            }
        }
    }

    @Test("Every added locale's plurals cover the categories its counts reach", arguments: CatalogLocaleCoverageTests.entries)
    func pluralCategoriesAreComplete(_ entry: Entry) {
        guard case .plural = entry.localizations["en"] else { return }
        for locale in Self.addedLocales {
            guard case let .plural(forms)? = entry.localizations[locale] else {
                Issue.record("\(entry.key) in \(locale) is not a plural")
                continue
            }
            let required = (Self.requiredPluralCategories[locale] ?? []).union(["other"])
            let missing = required.subtracting(forms.keys).sorted()
            #expect(missing.isEmpty, "\(entry.key) in \(locale) lacks plural forms \(missing)")
        }
    }

    /// iOS resolves es-MX, es-AR, es-CO and the other Latin American regions to `es-419`, never
    /// to `es-US`. Without an `es-419` row those users fell back to `es`, which is Spain Spanish.
    /// `es-419` is a copy of `es-US`: same text, same plural forms, same review state.
    @Test("es-419 is the es-US text, entry for entry", arguments: CatalogLocaleCoverageTests.entries)
    func latinAmericanSpanishMatchesUSSpanish(_ entry: Entry) throws {
        let data = try Data(contentsOf: StringCatalogReader.catalogURL)
        let root = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        let strings = try #require(root["strings"] as? [String: Any])
        let row = try #require(strings[entry.key] as? [String: Any])
        let localizations = try #require(row["localizations"] as? [String: Any])
        let unitedStates = try #require(localizations["es-US"] as? NSDictionary, "\(entry.key) has no es-US")
        let latinAmerica = try #require(localizations["es-419"] as? NSDictionary, "\(entry.key) has no es-419")
        #expect(latinAmerica == unitedStates, "\(entry.key): es-419 \(latinAmerica) differs from es-US \(unitedStates)")
    }

    @Test("Every added plural form keeps the count")
    func pluralFormsKeepTheCount() {
        for entry in Self.entries {
            guard case .plural = entry.localizations["en"] else { continue }
            for locale in Self.addedLocales {
                guard case let .plural(forms)? = entry.localizations[locale] else { continue }
                for (category, value) in forms {
                    #expect(value.contains("%lld"), "\(entry.key) in \(locale) [\(category)] drops %lld: \(value)")
                }
            }
        }
    }
}
