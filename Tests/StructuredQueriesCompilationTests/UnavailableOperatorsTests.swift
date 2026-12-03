import CompilationTesting
import Testing

extension BaseSuite {
  @Suite struct UnavailableOperatorsTests {
    @Test func `== and != between columns`() async {
      await assertCompilation {
        """
        @Table struct RemindersList {
          let id: Int
        }
        @Table struct Reminder {
          let id: Int
          var remindersListID: Int
        }
        _ = Reminder.join(RemindersList.all) { $0.remindersListID == $1.id }
        _ = Reminder.join(RemindersList.all) { $0.remindersListID != $1.id }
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
        _ = Reminder.join(RemindersList.all) { $0.remindersListID == $1.id }
                                                                  ˄
                                                                  ╰─ error: '==' is unavailable: Use 'eq' (or 'is') instead.
        _ = Reminder.join(RemindersList.all) { $0.remindersListID != $1.id }
                                                                  ˄
                                                                  ╰─ error: '!=' is unavailable: Use 'neq' or 'isNot' instead.
        """
      }
    }

    @Test func `== and != between a column and an optional column`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var parentID: Int?
        }
        _ = Reminder.where { $0.id == $0.parentID }
        _ = Reminder.where { $0.id != $0.parentID }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var parentID: Int?
        }
        _ = Reminder.where { $0.id == $0.parentID }
                                   ˄
                                   ╰─ error: '==' is unavailable: Use 'eq' (or 'is') instead.
        _ = Reminder.where { $0.id != $0.parentID }
                                   ˄
                                   ╰─ error: '!=' is unavailable: Use 'neq' or 'isNot' instead.
        """
      }
    }

    @Test func `== and != between an optional column and a value`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var priority: Int?
        }
        _ = Reminder.where { $0.priority == 3 }
        _ = Reminder.where { $0.priority != 3 }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var priority: Int?
        }
        _ = Reminder.where { $0.priority == 3 }
                                         ˄
                                         ╰─ error: '==' is unavailable: Use 'eq' (or 'is') instead.
        _ = Reminder.where { $0.priority != 3 }
                                         ˄
                                         ╰─ error: '!=' is unavailable: Use 'neq' or 'isNot' instead.
        """
      }
    }

    @Test func `== and != between optional columns`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var parentID: Int?
          var priority: Int?
        }
        _ = Reminder.where { $0.parentID == $0.priority }
        _ = Reminder.where { $0.parentID != $0.priority }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var parentID: Int?
          var priority: Int?
        }
        _ = Reminder.where { $0.parentID == $0.priority }
                                         ˄
                                         ╰─ error: '==' is unavailable: Use 'eq' (or 'is') instead.
        _ = Reminder.where { $0.parentID != $0.priority }
                                         ˄
                                         ╰─ error: '!=' is unavailable: Use 'neq' or 'isNot' instead.
        """
      }
    }

    @Test func `== and != in a join's constraint`() async {
      await assertCompilation {
        """
        @Table struct RemindersList {
          let id: Int
        }
        @Table struct Reminder {
          let id: Int
          var remindersListID: Int?
        }
        _ = RemindersList.leftJoin(Reminder.all) { $0.id == $1.remindersListID }
        _ = RemindersList.leftJoin(Reminder.all) { $0.id != $1.remindersListID }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct RemindersList {
          let id: Int
        }
        @Table struct Reminder {
          let id: Int
          var remindersListID: Int?
        }
        _ = RemindersList.leftJoin(Reminder.all) { $0.id == $1.remindersListID }
                                                         ˄
                                                         ╰─ error: '==' is unavailable: Use 'eq' (or 'is') instead.
        _ = RemindersList.leftJoin(Reminder.all) { $0.id != $1.remindersListID }
                                                         ˄
                                                         ╰─ error: '!=' is unavailable: Use 'neq' or 'isNot' instead.
        """
      }
    }

    @Test func `== and != between a column and a value`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var isCompleted = false
          var title = ""
          var weight = 0.0
        }
        _ = Reminder.where { $0.id == 1 }
        _ = Reminder.where { $0.id != 1 }
        _ = Reminder.where { $0.title == "Groceries" }
        _ = Reminder.where { $0.isCompleted != true }
        _ = Reminder.where { $0.weight == 1.5 }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var isCompleted = false
          var title = ""
          var weight = 0.0
        }
        _ = Reminder.where { $0.id == 1 }
                                   ˄
                                   ╰─ error: '==' is unavailable: Use 'eq' (or 'is') instead.
        _ = Reminder.where { $0.id != 1 }
                                   ˄
                                   ╰─ error: '!=' is unavailable: Use 'neq' or 'isNot' instead.
        _ = Reminder.where { $0.title == "Groceries" }
                                      ˄
                                      ╰─ error: '==' is unavailable: Use 'eq' (or 'is') instead.
        _ = Reminder.where { $0.isCompleted != true }
                                            ˄
                                            ╰─ error: '!=' is unavailable: Use 'neq' or 'isNot' instead.
        _ = Reminder.where { $0.weight == 1.5 }
                                       ˄
                                       ╰─ error: '==' is unavailable: Use 'eq' (or 'is') instead.
        """
      }
    }

    @Test func `== nil and != nil are deprecated`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var priority: Int?
        }
        _ = Reminder.where { $0.priority == nil }
        _ = Reminder.where { nil == $0.priority }
        _ = Reminder.where { $0.priority != nil }
        _ = Reminder.where { nil != $0.priority }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var priority: Int?
        }
        _ = Reminder.where { $0.priority == nil }
                                         ˄
                                         ╰─ warning: '==' is deprecated: Use 'is' instead. [#DeprecatedDeclaration]
        _ = Reminder.where { nil == $0.priority }
                                 ˄
                                 ╰─ warning: '==' is deprecated: Use 'is' instead. [#DeprecatedDeclaration]
        _ = Reminder.where { $0.priority != nil }
                                         ˄
                                         ╰─ warning: '!=' is deprecated: Use 'isNot' instead. [#DeprecatedDeclaration]
        _ = Reminder.where { nil != $0.priority }
                                 ˄
                                 ╰─ warning: '!=' is deprecated: Use 'isNot' instead. [#DeprecatedDeclaration]
        """
      }
    }

    @Test func `== nil and != nil on a non-optional column`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
        }
        _ = Reminder.where { $0.id == nil }
        _ = Reminder.where { $0.id != nil }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
        }
        _ = Reminder.where { $0.id == nil }
                                   ˄
                                   ╰─ warning: comparing non-optional value of type 'TableColumn<Reminder.TableColumns.QueryValue, Int>' (aka 'TableColumn<Reminder, Int>') to 'nil' always returns false
        _ = Reminder.where { $0.id != nil }
                                   ˄
                                   ╰─ warning: comparing non-optional value of type 'TableColumn<Reminder.TableColumns.QueryValue, Int>' (aka 'TableColumn<Reminder, Int>') to 'nil' always returns true
        """
      }
    }

    // NB: Unlike 'is', 'isNot' cannot currently be given a non-'nil' expression.
    @Test func `isNot with a non-nil value`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var parentID: Int?
          var priority: Int?
        }
        _ = Reminder.where { $0.id.is($0.parentID) }
        _ = Reminder.where { $0.id.isNot($0.parentID) }
        _ = Reminder.where { $0.priority.is(3) }
        _ = Reminder.where { $0.priority.isNot(3) }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var parentID: Int?
          var priority: Int?
        }
        _ = Reminder.where { $0.id.is($0.parentID) }
        _ = Reminder.where { $0.id.isNot($0.parentID) }
                                   ˄
                                   ╰─ error: generic parameter 'Other' could not be inferred
        _ = Reminder.where { $0.priority.is(3) }
        _ = Reminder.where { $0.priority.isNot(3) }
                                         ˄
                                         ╰─ error: instance method 'isNot' requires the types 'TableColumn<Reminder.TableColumns.QueryValue, Int?>.QueryValue' (aka 'Optional<Int>') and 'Int' be equivalent
        """
      }
    }

    @Test func `eq, neq, is, and isNot compile cleanly`() async {
      await assertCompilation {
        """
        @Table struct RemindersList {
          let id: Int
        }
        @Table struct Reminder {
          let id: Int
          var parentID: Int?
          var priority: Int?
          var remindersListID: Int
        }
        _ = Reminder.join(RemindersList.all) { $0.remindersListID.eq($1.id) }
        _ = Reminder.join(RemindersList.all) { $0.remindersListID.neq($1.id) }
        _ = Reminder.where { $0.id.eq(1) }
        _ = Reminder.where { $0.id.neq(1) }
        _ = Reminder.where { $0.id.is($0.parentID) }
        _ = Reminder.where { $0.priority.is(3) }
        _ = Reminder.where { $0.priority.is(nil) }
        _ = Reminder.where { $0.priority.isNot(nil) }
        _ = Reminder.where { $0.parentID.eq($0.priority) }
        _ = Reminder.where { $0.parentID.neq($0.priority) }
        """
      } diagnostics: {
        ""
      }
    }
  }
}
