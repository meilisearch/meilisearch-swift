import Foundation

/**
 `WordPosition` settings provided by the user.
 */
public struct WordPosition: Codable, Equatable {
  // MARK: Properties

  /// Whether word positions are computed at indexing time. Disabling it speeds up indexing,
  /// but skips the `wordPosition` ranking rule and degrades exactness.
  /// `nil` is sent as `null`, which resets it to the default (`true`).
  public let enabled: Bool?

  public init(enabled: Bool? = nil) {
    self.enabled = enabled
  }

  public func encode(to encoder: Encoder) throws {
    var container = encoder.container(keyedBy: CodingKeys.self)
    // `encode` instead of `encodeIfPresent`, so that `nil` is sent as `null`
    try container.encode(enabled, forKey: .enabled)
  }
}
