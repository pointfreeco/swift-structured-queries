#if compiler(>=6.2) && canImport(CompilationTesting)
  import CompilationTesting
  import Testing

  extension CompilationTests {
    @Suite struct SelectOverloadTests {
      @Test func `chaining a static helper that selects too many columns`() async {
        await assertCompilation {
          """
          @Table struct Reminder {
            let id: Int
            var isCompleted = false
            var notes = ""
            var position = 0
            var priority: Int?

            static let summary = Self.select {
              ($0.id, $0.isCompleted, $0.notes, $0.position, $0.priority)
            }
          }
          _ = Reminder.limit(1).summary
          """
        } diagnostics: {
          """
          import StructuredQueriesSQLite

          @Table struct Reminder {
            let id: Int
            var isCompleted = false
            var notes = ""
            var position = 0
            var priority: Int?

            static let summary = Self.select {
              ($0.id, $0.isCompleted, $0.notes, $0.position, $0.priority)
            }
          }
          _ = Reminder.limit(1).summary
              ˄
              ╰─ error: 'subscript(dynamicMember:)' is unavailable: No overload is available for this many columns/joins. To request more overloads, please file a GitHub issue that describes your use case: https://github.com/pointfreeco/swift-structured-queries
          """
        }
      }

      @Test func `chaining a static helper that joins too many tables`() async {
        await assertCompilation {
          """
          @Table struct RemindersList {
            let id: Int
          }
          @Table struct Reminder {
            let id: Int
            var remindersListID: Int

            static let withLists = Self
              .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
              .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
              .join(RemindersList.all) { $0.remindersListID.eq($3.id) }
          }
          _ = Reminder.limit(1).withLists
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

            static let withLists = Self
              .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
              .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
              .join(RemindersList.all) { $0.remindersListID.eq($3.id) }
          }
          _ = Reminder.limit(1).withLists
              ˄
              ╰─ error: 'subscript(dynamicMember:)' is unavailable: No overload is available for this many columns/joins. To request more overloads, please file a GitHub issue that describes your use case: https://github.com/pointfreeco/swift-structured-queries
          """
        }
      }

      @Test func `chaining a static helper that joins a single table`() async {
        await withKnownIssue("There is no overload for a single join with no selected columns.") {
          await assertCompilation(record: .never) {
            """
            @Table struct RemindersList {
              let id: Int
            }
            @Table struct Reminder {
              let id: Int
              var remindersListID: Int

              static let withList = Self
                .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
              static let withLists = Self
                .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
                .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
            }
            _ = Reminder.limit(1).withList
            _ = Reminder.limit(1).withLists
            """
          } diagnostics: {
            ""
          }
        }
      }
    }
  }
#endif
