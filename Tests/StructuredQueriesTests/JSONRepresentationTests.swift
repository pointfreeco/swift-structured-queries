import Foundation
import StructuredQueries
import StructuredQueriesSQLite
import Testing

@Suite struct JSONRepresentationTests {
  private struct Phone: Codable, Equatable {
    var type: String
    var number: String
  }

  private struct Metadata: Codable, Equatable {
    var updatedAt: Date
    var author: String
  }

  private struct SampleRecord: Codable, Equatable {
    var zeta: String
    var alpha: Int
    var mu: String?
    var beta: String?
    var omega: Metadata
    var delta: [Phone]
    var epsilon: [String: Int]
    var gamma: Bool
  }

  private struct SingleTextQueryDecoder: QueryDecoder {
    let text: String
    mutating func decode(_ columnType: [UInt8].Type) throws -> [UInt8]? { nil }
    mutating func decode(_ columnType: Double.Type) throws -> Double? { nil }
    mutating func decode(_ columnType: Int64.Type) throws -> Int64? { nil }
    mutating func decode(_ columnType: UInt64.Type) throws -> UInt64? { nil }
    mutating func decode(_ columnType: String.Type) throws -> String? { text }
  }

  private static let sampleRecord = SampleRecord(
    zeta: "last",
    alpha: 1,
    mu: nil,
    beta: "present",
    omega: Metadata(
      updatedAt: Date(timeIntervalSince1970: 60 * 60 * 24),
      author: "Blob"
    ),
    delta: [
      Phone(type: "mobile", number: "555-0100"),
      Phone(type: "work", number: "555-0199"),
    ],
    epsilon: [
      "zebra": 4,
      "apple": 1,
      "mango": 3,
      "banana": 2,
    ],
    gamma: true
  )

  private static var expectedJSON: String {
    #if DEBUG
      """
      {
        "alpha" : 1,
        "beta" : "present",
        "delta" : [
          {
            "number" : "555-0100",
            "type" : "mobile"
          },
          {
            "number" : "555-0199",
            "type" : "work"
          }
        ],
        "epsilon" : {
          "apple" : 1,
          "banana" : 2,
          "mango" : 3,
          "zebra" : 4
        },
        "gamma" : true,
        "omega" : {
          "author" : "Blob",
          "updatedAt" : "1970-01-02 00:00:00.000"
        },
        "zeta" : "last"
      }
      """
    #else
      #"{"alpha":1,"beta":"present","delta":[{"number":"555-0100","type":"mobile"},{"number":"555-0199","type":"work"}],"epsilon":{"apple":1,"banana":2,"mango":3,"zebra":4},"gamma":true,"omega":{"author":"Blob","updatedAt":"1970-01-02 00:00:00.000"},"zeta":"last"}"#
    #endif
  }

  @Test func deterministicSortedKeys() throws {
    let encoded = try extractText(
      SampleRecord.JSONRepresentation(queryOutput: Self.sampleRecord).queryBinding
    )
    #expect(encoded == Self.expectedJSON)
    #if !DEBUG
      #expect(!encoded.contains("\n"))
    #endif

    for _ in 0..<20 {
      let repeated = try extractText(
        SampleRecord.JSONRepresentation(queryOutput: Self.sampleRecord).queryBinding
      )
      #expect(repeated == encoded)
    }
  }

  @Test func roundTripDeterminism() throws {
    let first = try extractText(
      SampleRecord.JSONRepresentation(queryOutput: Self.sampleRecord).queryBinding
    )
    var decoder = SingleTextQueryDecoder(text: first)
    let decoded = try SampleRecord.JSONRepresentation(decoder: &decoder)
    #expect(decoded.queryOutput == Self.sampleRecord)

    let second = try extractText(
      SampleRecord.JSONRepresentation(queryOutput: decoded.queryOutput).queryBinding
    )
    #expect(second == first)
    #expect(second == Self.expectedJSON)
  }

  @Test func dateEncodingStrategy() throws {
    let metadata = Metadata(
      updatedAt: Date(timeIntervalSince1970: 60 * 60 * 36),
      author: "Blob Jr"
    )
    let encoded = try extractText(
      Metadata.JSONRepresentation(queryOutput: metadata).queryBinding
    )
    #if DEBUG
      #expect(
        encoded == """
          {
            "author" : "Blob Jr",
            "updatedAt" : "1970-01-02 12:00:00.000"
          }
          """
      )
    #else
      #expect(encoded == #"{"author":"Blob Jr","updatedAt":"1970-01-02 12:00:00.000"}"#)
    #endif

    var decoder = SingleTextQueryDecoder(text: encoded)
    let decoded = try Metadata.JSONRepresentation(decoder: &decoder)
    #expect(decoded.queryOutput == metadata)
  }

  @available(iOS 26, macOS 26, tvOS 26, watchOS 26, *)
  @Test func jsonbRepresentationSortedKeys() throws {
    let encoded = try extractText(
      SampleRecord.JSONBRepresentation(queryOutput: Self.sampleRecord).queryBinding
    )
    #expect(encoded == Self.expectedJSON)
    #if !DEBUG
      #expect(!encoded.contains("\n"))
    #endif

    var decoder = SingleTextQueryDecoder(text: encoded)
    let decoded = try SampleRecord.JSONBRepresentation(decoder: &decoder)
    #expect(decoded.queryOutput == Self.sampleRecord)

    let reencoded = try extractText(
      SampleRecord.JSONBRepresentation(queryOutput: decoded.queryOutput).queryBinding
    )
    #expect(reencoded == encoded)
  }

  private func extractText(_ binding: QueryBinding) throws -> String {
    guard case .text(let text) = binding else {
      Issue.record("Expected .text binding, got \(binding)")
      return ""
    }
    return text
  }
}
