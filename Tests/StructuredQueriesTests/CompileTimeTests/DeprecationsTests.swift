#if compiler(>=6.2) && canImport(CompilationTesting)
  import CompilationTesting
  import Testing

  extension CompilationTests {
    @Suite struct DeprecationsTests {
      @Test func `limit with an offset closure in a single join`() async {
        await withKnownIssue(
          "The deprecated closure-based overloads are ambiguous for a single join."
        ) {
          await assertCompilation(record: .never) {
            """
            @Table struct RemindersList {
              let id: Int
            }
            @Table struct Reminder {
              let id: Int
              var remindersListID: Int
            }
            _ = Reminder
              .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
              .limit({ _, _ in 1 }, offset: { _, _ in 2 })
            """
          } diagnostics: {
            """
            import StructuredQueriesSQLite

            @Table struct RemindersList {
              let id: Int
            }
            @Table struct Reminder {
              let id: Int
              var remindersListID: Int
            }
            _ = Reminder
              .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
              .limit({ _, _ in 1 }, offset: { _, _ in 2 })
               ˄
               ╰─ warning: 'limit(_:offset:)' is deprecated: Use 'limit(_:)' and 'offset(_:)', instead. [#DeprecatedDeclaration]
            """
          }
        }
      }

      @Test func `count property`() async {
        await assertCompilation {
          """
          @Table struct Model {
            var value = ""
          }
          _ = Model.select { $0.value.count }
          """
        } diagnostics: {
          """
          import StructuredQueriesSQLite

          @Table struct Model {
            var value = ""
          }
          _ = Model.select { $0.value.count }
                                      ˄
                                      ╰─ warning: 'count' is deprecated: Use 'count()' for SQL's 'count' aggregate function, or 'length()' [#DeprecatedDeclaration]
          """
        }
      }

      @Test func `interpolating a query expression into a string`() async {
        await assertCompilation {
          #"""
          @Table struct Model {
            var value = ""
          }
          _ = "\(Model.value)"
          """#
        } diagnostics: {
          #"""
          import StructuredQueriesSQLite

          @Table struct Model {
            var value = ""
          }
          _ = "\(Model.value)"
                ˄
                ╰─ warning: 'appendInterpolation' is deprecated: String interpolation produces a debug description for a SQL expression. Use '+' to concatenate SQL expressions, instead." [#DeprecatedDeclaration]
          """#
        }
      }
    }
  }
#endif
