import Foundation

/**
 `WordPosition` settings provided by the user.
 */
public struct WordPosition: Codable, Equatable {
  // MARK: Properties

  /// Whether word positions are computed at indexing time. Disabling it speeds up indexing,
  /// but skips the `wordPosition` ranking rule and degrades exactness.
  public let enabled: Bool?

  public init(enabled: Bool? = nil) {
    self.enabled = enabled
  }
}
