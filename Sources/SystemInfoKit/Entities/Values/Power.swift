import Foundation

public struct Power: Sendable, CustomStringConvertible, Localizable {
    public internal(set) var watts: Double
    var language: Language

    public var description: String {
        string(format: "%4.1f W", watts)
    }

    init(watts: Double, language: Language) {
        self.watts = watts
        self.language = language
    }

    public init(watts: Double) {
        self.init(watts: watts, language: .automatic)
    }
}

extension Power {
    func localized(with language: Language) -> Power {
        var copy = self
        copy.language = language
        return copy
    }
}
