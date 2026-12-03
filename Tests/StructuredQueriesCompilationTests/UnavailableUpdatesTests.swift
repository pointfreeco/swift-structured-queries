import CompilationTesting
import Testing

extension BaseSuite {
  @Suite struct UnavailableUpdatesTests {
    @Test func `assigning a JSON-represented value without #bind`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          @Column(as: [String].JSONRepresentation.self)
          var tags: [String] = []
        }
        let tags = ["home", "errands"]
        _ = Reminder.update { $0.tags = tags }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          @Column(as: [String].JSONRepresentation.self)
          var tags: [String] = []
        }
        let tags = ["home", "errands"]
        _ = Reminder.update { $0.tags = tags }
                              ˄
                              ╰─ error: 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
        """
      }
    }

    @Test func `assigning a date with a custom representation without #bind`() async {
      await assertCompilation {
        """
        import Foundation
        @Table struct Reminder {
          let id: Int
          @Column(as: Date.UnixTimeRepresentation.self)
          var createdAt: Date
        }
        _ = Reminder.update { $0.createdAt = Date() }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        import Foundation
        @Table struct Reminder {
          let id: Int
          @Column(as: Date.UnixTimeRepresentation.self)
          var createdAt: Date
        }
        _ = Reminder.update { $0.createdAt = Date() }
                              ˄
                              ╰─ error: 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
        """
      }
    }

    @Test func `assigning an optional custom representation without #bind`() async {
      await assertCompilation {
        """
        import Foundation
        @Table struct Reminder {
          let id: Int
          @Column(as: UUID?.UppercasedRepresentation.self)
          var parentID: UUID?
        }
        _ = Reminder.update { $0.parentID = UUID() }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        import Foundation
        @Table struct Reminder {
          let id: Int
          @Column(as: UUID?.UppercasedRepresentation.self)
          var parentID: UUID?
        }
        _ = Reminder.update { $0.parentID = UUID() }
                              ˄
                              ╰─ error: 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
        """
      }
    }

    @Test func `assigning a custom representation in 'onConflictDoUpdate' without #bind`() async {
      await assertCompilation {
        """
        import Foundation
        @Table struct Reminder {
          let id: Int
          @Column(as: UUID.UppercasedRepresentation.self)
          var token: UUID
        }
        _ = Reminder.insert {
          Reminder(id: 1, token: UUID())
        } onConflictDoUpdate: {
          $0.token = UUID()
        }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        import Foundation
        @Table struct Reminder {
          let id: Int
          @Column(as: UUID.UppercasedRepresentation.self)
          var token: UUID
        }
        _ = Reminder.insert {
          Reminder(id: 1, token: UUID())
        } onConflictDoUpdate: {
          $0.token = UUID()
          ˄
          ╰─ error: 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
        }
        """
      }
    }

    @Test func `assigning a custom representation in a column group without #bind`() async {
      await assertCompilation {
        """
        import Foundation
        @Selection struct Metadata {
          @Column(as: UUID.UppercasedRepresentation.self)
          var token: UUID
          var revision = 0
        }
        @Table struct Reminder {
          let id: Int
          var metadata: Metadata
        }
        _ = Reminder.update { $0.metadata.token = UUID() }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        import Foundation
        @Selection struct Metadata {
          @Column(as: UUID.UppercasedRepresentation.self)
          var token: UUID
          var revision = 0
        }
        @Table struct Reminder {
          let id: Int
          var metadata: Metadata
        }
        _ = Reminder.update { $0.metadata.token = UUID() }
                              ˄
                              ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
        """
      }
    }

    @Test func `assigning a custom representation in a nested column group without #bind`() async {
      await assertCompilation {
        """
        import Foundation
        @Selection struct Audit {
          @Column(as: UUID.UppercasedRepresentation.self)
          var token: UUID
        }
        @Selection struct Metadata {
          var audit: Audit
          var revision = 0
        }
        @Table struct Reminder {
          let id: Int
          var metadata: Metadata
        }
        _ = Reminder.update { $0.metadata.audit.token = UUID() }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        import Foundation
        @Selection struct Audit {
          @Column(as: UUID.UppercasedRepresentation.self)
          var token: UUID
        }
        @Selection struct Metadata {
          var audit: Audit
          var revision = 0
        }
        @Table struct Reminder {
          let id: Int
          var metadata: Metadata
        }
        _ = Reminder.update { $0.metadata.audit.token = UUID() }
                              ˄
                              ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
        """
      }
    }

    @Test func `reading a column group as a value`() async {
      await assertCompilation {
        """
        @Selection struct Address {
          var street = ""
          var city = ""
        }
        @Table struct Person {
          let id: Int
          var address: Address
        }
        _ = Person.update {
          let address: Address = $0.address
          _ = address
        }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Selection struct Address {
          var street = ""
          var city = ""
        }
        @Table struct Person {
          let id: Int
          var address: Address
        }
        _ = Person.update {
          let address: Address = $0.address
                                 ˄
                                 ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
          _ = address
        }
        """
      }
    }

    @Test func `reading an optional column group as a value`() async {
      await assertCompilation {
        """
        @Selection struct Address {
          var street = ""
          var city = ""
        }
        @Table struct Person {
          let id: Int
          var address: Address?
        }
        _ = Person.update {
          let address: Address? = $0.address
          _ = address
        }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Selection struct Address {
          var street = ""
          var city = ""
        }
        @Table struct Person {
          let id: Int
          var address: Address?
        }
        _ = Person.update {
          let address: Address? = $0.address
                                  ˄
                                  ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
          _ = address
        }
        """
      }
    }

    @Test func `reading a nested column group as a value`() async {
      await assertCompilation {
        """
        @Selection struct Coordinate {
          var latitude = 0.0
          var longitude = 0.0
        }
        @Selection struct Address {
          var street = ""
          var coordinate: Coordinate
        }
        @Table struct Person {
          let id: Int
          var address: Address
        }
        _ = Person.update {
          let coordinate: Coordinate = $0.address.coordinate
          _ = coordinate
        }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Selection struct Coordinate {
          var latitude = 0.0
          var longitude = 0.0
        }
        @Selection struct Address {
          var street = ""
          var coordinate: Coordinate
        }
        @Table struct Person {
          let id: Int
          var address: Address
        }
        _ = Person.update {
          let coordinate: Coordinate = $0.address.coordinate
                                       ˄
                                       ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
          _ = coordinate
        }
        """
      }
    }

    // NB: A nested column group cannot currently be assigned as a whole value, though its members
    //     can be assigned individually.
    @Test func `assigning a nested column group as a value`() async {
      await assertCompilation {
        """
        @Selection struct Coordinate {
          var latitude = 0.0
          var longitude = 0.0
        }
        @Selection struct Address {
          var street = ""
          var coordinate: Coordinate
        }
        @Table struct Person {
          let id: Int
          var address: Address
        }
        _ = Person.update { $0.address.coordinate.latitude = 1 }
        _ = Person.update { $0.address.coordinate = Coordinate() }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Selection struct Coordinate {
          var latitude = 0.0
          var longitude = 0.0
        }
        @Selection struct Address {
          var street = ""
          var coordinate: Coordinate
        }
        @Table struct Person {
          let id: Int
          var address: Address
        }
        _ = Person.update { $0.address.coordinate.latitude = 1 }
        _ = Person.update { $0.address.coordinate = Coordinate() }
                            ˄
                            ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
        """
      }
    }

    // NB: Columns in a column group cannot currently be mutated using compound assignment.
    @Test func `compound assignment in a column group`() async {
      await assertCompilation {
        """
        @Selection struct Coordinate {
          var latitude = 0.0
          var longitude = 0.0
        }
        @Selection struct Address {
          var street = ""
          var coordinate: Coordinate
        }
        @Table struct Person {
          let id: Int
          var address: Address
          var name = ""
        }
        _ = Person.update { $0.name += "!" }
        _ = Person.update { $0.address.street += "!" }
        _ = Person.update { $0.address.street = $0.address.street + "!" }
        _ = Person.update { $0.address.coordinate.latitude += 1 }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Selection struct Coordinate {
          var latitude = 0.0
          var longitude = 0.0
        }
        @Selection struct Address {
          var street = ""
          var coordinate: Coordinate
        }
        @Table struct Person {
          let id: Int
          var address: Address
          var name = ""
        }
        _ = Person.update { $0.name += "!" }
        _ = Person.update { $0.address.street += "!" }
                            ˄
                            ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
        _ = Person.update { $0.address.street = $0.address.street + "!" }
                                                ˄
                                                ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
        _ = Person.update { $0.address.coordinate.latitude += 1 }
                            ˄
                            ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
        """
      }
    }

    @Test func `#bind and column group assignments compile cleanly`() async {
      await assertCompilation {
        """
        import Foundation
        @Selection struct Coordinate {
          var latitude = 0.0
          var longitude = 0.0
        }
        @Selection struct Address {
          var street = ""
          var coordinate: Coordinate
          @Column(as: UUID.UppercasedRepresentation.self)
          var token: UUID
        }
        @Table struct Person {
          let id: Int
          var address: Address
          var previousAddress: Address?
          @Column(as: [String].JSONRepresentation.self)
          var tags: [String] = []
          @Column(as: UUID.UppercasedRepresentation.self)
          var token: UUID
        }
        let address = Address(street: "", coordinate: Coordinate(), token: UUID())
        _ = Person.update { $0.tags = #bind(["home"]) }
        _ = Person.update { $0.token = #bind(UUID()) }
        _ = Person.update { $0.address = address }
        _ = Person.update { $0.previousAddress = address }
        _ = Person.update { $0.previousAddress = nil }
        _ = Person.update { $0.address.street = "1 Infinite Loop" }
        _ = Person.update { $0.address.street = $0.address.street.upper() }
        _ = Person.update { $0.address.token = #bind(UUID()) }
        _ = Person.update { $0.address.coordinate.latitude = 1 }
        """
      } diagnostics: {
        ""
      }
    }

    #if CasePaths
      @Test func `assigning an enum table's case without #bind`() async {
        await assertCompilation {
          """
          import Foundation
          @Table enum Attachment {
            case note(String)
            @Column(as: Date.UnixTimeRepresentation.self)
            case timestamp(Date)
          }
          _ = Attachment.update { $0.timestamp = Date() }
          """
        } diagnostics: {
          """
          import StructuredQueriesSQLite

          import Foundation
          @Table enum Attachment {
            case note(String)
            @Column(as: Date.UnixTimeRepresentation.self)
            case timestamp(Date)
          }
          _ = Attachment.update { $0.timestamp = Date() }
                                  ˄
                                  ╰─ error: 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
          """
        }
      }

      @Test func `assigning a nested enum's case without #bind`() async {
        await assertCompilation {
          """
          import Foundation
          @Table struct Attachment {
            let id: Int
            var kind: Kind

            @Selection enum Kind {
              case note(String)
              @Column(as: Date.UnixTimeRepresentation.self)
              case timestamp(Date)
            }
          }
          _ = Attachment.update { $0.kind.timestamp = Date() }
          """
        } diagnostics: {
          """
          import StructuredQueriesSQLite

          import Foundation
          @Table struct Attachment {
            let id: Int
            var kind: Kind

            @Selection enum Kind {
              case note(String)
              @Column(as: Date.UnixTimeRepresentation.self)
              case timestamp(Date)
            }
          }
          _ = Attachment.update { $0.kind.timestamp = Date() }
                                  ˄
                                  ╰─ error: setter for 'subscript(dynamicMember:)' is unavailable: Write 'enum = .case(value)', not 'enum.case = value'
                                  ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
          """
        }
      }

      @Test func `assigning a member of an enum table's case`() async {
        await assertCompilation {
          """
          import Foundation
          @Selection struct Image {
            var caption = ""
            var url: URL
          }
          @Table enum Attachment {
            case image(Image)
            case note(String)
          }
          _ = Attachment.update { $0.image.caption = "Blob" }
          """
        } diagnostics: {
          """
          import StructuredQueriesSQLite

          import Foundation
          @Selection struct Image {
            var caption = ""
            var url: URL
          }
          @Table enum Attachment {
            case image(Image)
            case note(String)
          }
          _ = Attachment.update { $0.image.caption = "Blob" }
                                  ˄
                                  ╰─ error: 'subscript(dynamicMember:)' is unavailable: Assign the entire case, instead: '$0.enum = .case(value)'
          """
        }
      }

      @Test func `assigning a nested member of an enum table's case`() async {
        await assertCompilation {
          """
          @Selection struct Size {
            var width = 0
            var height = 0
          }
          @Selection struct Image {
            var caption = ""
            var size: Size
          }
          @Table enum Attachment {
            case image(Image)
            case note(String)
          }
          _ = Attachment.update { $0.image.size.width = 100 }
          """
        } diagnostics: {
          """
          import StructuredQueriesSQLite

          @Selection struct Size {
            var width = 0
            var height = 0
          }
          @Selection struct Image {
            var caption = ""
            var size: Size
          }
          @Table enum Attachment {
            case image(Image)
            case note(String)
          }
          _ = Attachment.update { $0.image.size.width = 100 }
                                  ˄
                                  ╰─ error: 'subscript(dynamicMember:)' is unavailable: Assign the entire case, instead: '$0.enum = .case(value)'
                                  ╰─ error: 'subscript(dynamicMember:)' is unavailable: Assign the entire case, instead: '$0.enum = .case(value)'
          """
        }
      }

      // NB: This does not currently surface the "Assign the entire case" diagnostic that an enum
      //     table's case does.
      @Test func `assigning a member of a nested enum's case`() async {
        await assertCompilation {
          """
          import Foundation
          @Table struct Attachment {
            let id: Int
            var kind: Kind

            @Selection enum Kind {
              case image(Image)
              case note(String)
            }
            @Selection struct Image {
              var caption = ""
              var url: URL
            }
          }
          _ = Attachment.update { $0.kind.image.caption = "Blob" }
          """
        } diagnostics: {
          """
          import StructuredQueriesSQLite

          import Foundation
          @Table struct Attachment {
            let id: Int
            var kind: Kind

            @Selection enum Kind {
              case image(Image)
              case note(String)
            }
            @Selection struct Image {
              var caption = ""
              var url: URL
            }
          }
          _ = Attachment.update { $0.kind.image.caption = "Blob" }
                                  ˄
                                  ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable
                                  ╰─ error: getter for 'subscript(dynamicMember:)' is unavailable: Use '#bind' to explicitly wrap this value in a query expression: '$0.column = #bind(value)'
          """
        }
      }

      @Test func `assigning entire enum cases compiles cleanly`() async {
        await assertCompilation {
          """
          import Foundation
          @Selection struct Image {
            var caption = ""
            var url: URL
          }
          @Table enum Attachment {
            case image(Image)
            case link(URL)
            case note(String)
            @Column(as: Date.UnixTimeRepresentation.self)
            case timestamp(Date)
          }
          @Table struct Message {
            let id: Int
            var attachment: Attachment
          }
          let url = URL(fileURLWithPath: "/")
          _ = Attachment.update { $0.image = Image(url: url) }
          _ = Attachment.update { $0.link = url }
          _ = Attachment.update { $0.note = "Hello" }
          _ = Attachment.update { $0.timestamp = #bind(Date()) }
          _ = Message.update { $0.attachment = .note("Hello") }
          _ = Message.update { $0.attachment.image = Image(url: url) }
          _ = Message.update { $0.attachment.link = #bind(url) }
          _ = Message.update { $0.attachment.note = "Hello" }
          _ = Message.update { $0.attachment.timestamp = #bind(Date()) }
          """
        } diagnostics: {
          ""
        }
      }
    #endif
  }
}
