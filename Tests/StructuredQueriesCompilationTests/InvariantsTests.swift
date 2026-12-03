import CompilationTesting
import Testing

extension BaseSuite {
  @Suite struct InvariantsTests {
    // NB: Writes to a view are not diagnosed at compile time. They fail at runtime unless an
    //     'INSTEAD OF' trigger has been installed.
    @Test func `writing to a view compiles cleanly`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var title = ""
        }
        @Table struct ReminderTitle {
          let title: String
        }
        _ = ReminderTitle.createTemporaryView(
          as: Reminder.select { ReminderTitle.Columns(title: $0.title) }
        )
        _ = ReminderTitle.insert { ReminderTitle(title: "Groceries") }
        _ = ReminderTitle.update { $0.title = "Groceries" }
        _ = ReminderTitle.delete()
        """
      } diagnostics: {
        ""
      }
    }

    @Test func `updating a generated column`() async {
      await assertCompilation {
        """
        @Table struct Event {
          let id: Int
          var duration = 0
          var startAt = 0
          @Column(generated: .stored)
          let endAt: Int
        }
        _ = Event.update { $0.endAt = 1 }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Event {
          let id: Int
          var duration = 0
          var startAt = 0
          @Column(generated: .stored)
          let endAt: Int
        }
        _ = Event.update { $0.endAt = 1 }
                         ˄
                         ╰─ error: trailing closure passed to parameter of type 'Event' that does not accept a closure
        """
      }
    }

    @Test func `drafting a generated column`() async {
      await assertCompilation {
        """
        @Table struct Event {
          let id: Int
          var duration = 0
          var startAt = 0
          @Column(generated: .stored)
          let endAt: Int
        }
        _ = Event.Draft(duration: 1, startAt: 2, endAt: 3)
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Event {
          let id: Int
          var duration = 0
          var startAt = 0
          @Column(generated: .stored)
          let endAt: Int
        }
        _ = Event.Draft(duration: 1, startAt: 2, endAt: 3)
                                                        ˄
                                                        ╰─ error: extra argument 'endAt' in call
        """
      }
    }

    @Test func `inserting a generated column`() async {
      await withKnownIssue("A generated column is not rejected from an insert's column list.") {
        await assertCompilation(record: .never) {
          """
          @Table struct Event {
            let id: Int
            var duration = 0
            var startAt = 0
            @Column(generated: .stored)
            let endAt: Int
          }
          _ = Event.insert {
            ($0.startAt, $0.endAt)
          } values: {
            (1, 2)
          }
          """
        } diagnostics: {
          """
          import StructuredQueriesSQLite

          @Table struct Event {
            let id: Int
            var duration = 0
            var startAt = 0
            @Column(generated: .stored)
            let endAt: Int
          }
          _ = Event.insert {
                    ˄
                    ╰─ error: static method 'insert(_:values:onConflictDoUpdate:where:)' requires that 'GeneratedColumn<Event.TableColumns.QueryValue, Int>' (aka 'GeneratedColumn<Event, Int>') conform to '_WritableTableColumnExpression'
            ($0.startAt, $0.endAt)
          } values: {
            (1, 2)
          }
          """
        }
      }
    }
  }
}
