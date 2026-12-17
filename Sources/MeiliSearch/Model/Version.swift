import Foundation
#if canImport(FoundationNetworking)
  import FoundationNetworking
#endif

/**
 `Version` instances represent the current version of the Meilisearch server.
 */
public struct Version: Codable, Equatable {
  // MARK: Properties

  /// Current hash from the build.
  public let commitSha: String

  /// Date when the server was compiled. `nil` when the server does not know it (for example `"unknown"` in the official Docker image).
  public let commitDate: Date?

  /// Package version, human readable, overly documented.
  public let pkgVersion: String

  public init(from decoder: Decoder) throws {
    let container = try decoder.container(keyedBy: CodingKeys.self)
    commitSha = try container.decode(String.self, forKey: .commitSha)
    commitDate = try? container.decode(Date.self, forKey: .commitDate)
    pkgVersion = try container.decode(String.self, forKey: .pkgVersion)
  }
}
