import Foundation

/**
 `WordPositionResult` instances represent the current word position settings.
 */
public struct WordPositionResult: Codable, Equatable {
  // MARK: Properties

  /// Whether word positions are computed at indexing time
  public let enabled: Bool
}
