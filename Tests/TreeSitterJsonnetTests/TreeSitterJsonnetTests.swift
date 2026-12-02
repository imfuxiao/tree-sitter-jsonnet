import XCTest
import TreeSitterJsonnet
import TreeSitterJsonnetQueries

final class TreeSitterJsonnetTests: XCTestCase {
    func testLanguageAndQueriesLoad() throws {
        let language = tree_sitter_jsonnet()
        XCTAssertNotNil(language)

        let highlights = try String(contentsOf: Query.highlightsFileURL, encoding: .utf8)
        XCTAssertFalse(highlights.isEmpty)

        let folds = try String(contentsOf: Query.foldsFileURL, encoding: .utf8)
        XCTAssertFalse(folds.isEmpty)
    }
}
