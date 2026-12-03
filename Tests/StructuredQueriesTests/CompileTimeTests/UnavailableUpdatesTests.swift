#if compiler(>=6.2) && canImport(CompilationTesting)
  import CompilationTesting
  import Testing

  extension CompilationTests {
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

      @Test func `assigning a nested column group as a value`() async {
        await withKnownIssue("A nested column group cannot be assigned as a whole value.") {
          await assertCompilation(record: .never) {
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
            ""
          }
        }
      }

      @Test func `compound assignment in a column group`() async {
        await withKnownIssue(
          "Columns in a column group cannot be mutated using compound assignment."
        ) {
          await assertCompilation(record: .never) {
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
            ""
          }
        }
      }

      #if CasePaths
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

        @Test func `assigning a member of a nested enum's case`() async {
          await withKnownIssue(
            "A nested enum does not surface the 'Assign the entire case' diagnostic."
          ) {
            await assertCompilation(record: .never) {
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
                                      ╰─ error: 'subscript(dynamicMember:)' is unavailable: Assign the entire case, instead: '$0.enum = .case(value)'
              """
            }
          }
        }
      #endif
    }
  }
#endif
