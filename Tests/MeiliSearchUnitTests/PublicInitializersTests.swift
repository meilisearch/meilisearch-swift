// Plain import on purpose: `@testable import` would hide initializers that are not public.
import MeiliSearch

import XCTest

class PublicInitializersTests: XCTestCase {
  // This test fails at compile time if an initializer is not public.
  func testRequestTypesCanBeCreatedOutsideThePackage() {
    _ = TasksQuery(limit: 1, statuses: [.succeeded])
    _ = DocumentsQuery(limit: 1, fields: ["id"])
    _ = CancelTasksQuery(statuses: [.enqueued])
    _ = DeleteTasksQuery(statuses: [.failed])
    _ = IndexesQuery(limit: 3)
    _ = KeyUpdateParams(description: "desc", name: "name")
  }
}
