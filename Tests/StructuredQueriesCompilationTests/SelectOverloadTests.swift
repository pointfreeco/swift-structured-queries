import CompilationTesting
import Testing

extension BaseSuite {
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

    // NB: There is currently no overload for a single join with no selected columns.
    @Test func `chaining a static helper that joins a single table`() async {
      await assertCompilation {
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
        """
        import StructuredQueriesSQLite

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
            ˄
            ╰─ error: 'subscript(dynamicMember:)' is unavailable: No overload is available for this many columns/joins. To request more overloads, please file a GitHub issue that describes your use case: https://github.com/pointfreeco/swift-structured-queries
        _ = Reminder.limit(1).withLists
        """
      }
    }

    @Test func `chaining static helpers with supported columns and joins compiles cleanly`() async {
      await assertCompilation {
        """
        @Table struct RemindersList {
          let id: Int
        }
        @Table struct Reminder {
          let id: Int
          var isCompleted = false
          var notes = ""
          var position = 0
          var remindersListID: Int

          static let incomplete = Self.where { !$0.isCompleted }
          static let summary = Self.select {
            ($0.id, $0.isCompleted, $0.notes, $0.position)
          }
          static let listID = Self
            .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
            .select { _, remindersList in remindersList.id }
          static let withLists = Self
            .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
            .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
          static let summaryWithLists = Self
            .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
            .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
            .select { reminder, _, _ in
              (reminder.id, reminder.isCompleted, reminder.notes, reminder.position)
            }
        }
        _ = Reminder.limit(1).incomplete
        _ = Reminder.limit(1).summary
        _ = Reminder.limit(1).listID
        _ = Reminder.limit(1).withLists
        _ = Reminder.limit(1).summaryWithLists
        _ = Reminder.limit(1).incomplete.summary
        _ = Reminder.limit(1).summary.incomplete
        _ = Reminder.limit(1).summary.summary
        _ = Reminder.limit(1).withLists.withLists
        """
      } diagnostics: {
        ""
      }
    }

    @Test func `chaining static helpers onto a 'Where' compiles cleanly`() async {
      await assertCompilation {
        #"""
        @Table struct RemindersList {
          let id: Int
        }
        @Table struct Reminder {
          let id: Int
          var isCompleted = false
          var notes = ""
          var position = 0
          var priority: Int?
          var remindersListID: Int

          static let incomplete = Self.where { !$0.isCompleted }
          static let summary = Self.select {
            ($0.id, $0.isCompleted, $0.notes, $0.position, $0.priority)
          }
          static let withList = Self
            .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
          static let withLists = Self
            .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
            .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
            .join(RemindersList.all) { $0.remindersListID.eq($3.id) }
        }
        _ = Reminder.all.summary
        _ = Reminder.all.withList
        _ = Reminder.all.withLists
        _ = Reminder.incomplete.summary
        _ = Reminder.where(\.isCompleted).incomplete
        _ = Reminder.where(\.isCompleted).summary
        _ = Reminder.where(\.isCompleted).withList
        _ = Reminder.where(\.isCompleted).withLists
        """#
      } diagnostics: {
        ""
      }
    }
  }
}
