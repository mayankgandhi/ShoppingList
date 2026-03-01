//
//  ValidationServiceTests.swift
//  ShoppingListTests
//
//  Created by Mayank Gandhi on 27/02/26.
//

import XCTest
@testable import ShoppingList

final class ValidationServiceTests: XCTestCase {

    func testEmptyNameReturnsEmptyNameError() {
        let result = ValidationService.validate(
            name: "   ",
            category: "Milk",
            existingItems: [],
            excludingId: nil
        )
        guard case .failure(let error) = result else {
            XCTFail("Expected failure")
            return
        }
        if case .emptyName = error { } else {
            XCTFail("Expected .emptyName, got \(error)")
        }
    }

    func testEmptyNameAfterTrimReturnsEmptyNameError() {
        let result = ValidationService.validate(
            name: "",
            category: "Vegetables",
            existingItems: [],
            excludingId: nil
        )
        guard case .failure(let error) = result else {
            XCTFail("Expected failure")
            return
        }
        if case .emptyName = error { } else {
            XCTFail("Expected .emptyName, got \(error)")
        }
    }

    func testDuplicateNameAndCategoryReturnsDuplicateError() {
        let existing: [(id: UUID, name: String, category: String)] = [
            (UUID(), "Apple", "Fruits")
        ]
        let result = ValidationService.validate(
            name: "Apple",
            category: "Fruits",
            existingItems: existing,
            excludingId: nil
        )
        guard case .failure(let error) = result else {
            XCTFail("Expected failure for duplicate")
            return
        }
        if case .duplicateItem(let name, let category) = error {
            XCTAssertEqual(name, "Apple")
            XCTAssertEqual(category, "Fruits")
        } else {
            XCTFail("Expected .duplicateItem, got \(error)")
        }
    }

    func testDuplicateNameCaseInsensitiveReturnsDuplicateError() {
        let existing: [(id: UUID, name: String, category: String)] = [
            (UUID(), "apple", "Fruits")
        ]
        let result = ValidationService.validate(
            name: "Apple",
            category: "Fruits",
            existingItems: existing,
            excludingId: nil
        )
        guard case .failure(let error) = result else {
            XCTFail("Expected failure for duplicate (case insensitive)")
            return
        }
        if case .duplicateItem = error { } else {
            XCTFail("Expected .duplicateItem, got \(error)")
        }
    }

    func testSameNameDifferentCategoryIsValid() {
        let existing: [(id: UUID, name: String, category: String)] = [
            (UUID(), "Apple", "Fruits")
        ]
        let result = ValidationService.validate(
            name: "Apple",
            category: "Vegetables",
            existingItems: existing,
            excludingId: nil
        )
        guard case .success(let trimmed) = result else {
            XCTFail("Expected success for same name different category")
            return
        }
        XCTAssertEqual(trimmed, "Apple")
    }

    func testValidNameAndCategoryReturnsSuccess() {
        let result = ValidationService.validate(
            name: "  Milk  ",
            category: "Milk",
            existingItems: [],
            excludingId: nil
        )
        guard case .success(let trimmed) = result else {
            XCTFail("Expected success")
            return
        }
        XCTAssertEqual(trimmed, "Milk")
    }

    func testExcludingIdAllowsSameNameAndCategoryWhenEditing() {
        let itemId = UUID()
        let existing: [(id: UUID, name: String, category: String)] = [
            (itemId, "Bread", "Breads")
        ]
        let result = ValidationService.validate(
            name: "Bread",
            category: "Breads",
            existingItems: existing,
            excludingId: itemId
        )
        guard case .success(let trimmed) = result else {
            XCTFail("Expected success when editing same item (excluding self)")
            return
        }
        XCTAssertEqual(trimmed, "Bread")
    }
}
