#if compiler(>=6.2) && canImport(CompilationTesting)
  import CompilationTesting
  import Testing

  extension CompilationTests {
    @Suite struct UnavailableOperatorsTests {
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
    }
  }
#endif
