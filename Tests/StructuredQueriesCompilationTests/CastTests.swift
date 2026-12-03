import CompilationTesting
import Testing

extension BaseSuite {
  @Suite struct CastTests {
    @Test func `casting optional to non-optional is deprecated`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var priority: Int?
        }
        func nonOptional(_: some QueryExpression<String>) {}
        nonOptional(Reminder.columns.priority.cast())
        nonOptional(Reminder.columns.priority.cast(as: String.self))
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var priority: Int?
        }
        func nonOptional(_: some QueryExpression<String>) {}
        nonOptional(Reminder.columns.priority.cast())
                                              ˄
                                              ╰─ warning: 'cast(as:)' is deprecated: Cast optional to non-optional produces invalid query expression [#DeprecatedDeclaration]
        nonOptional(Reminder.columns.priority.cast(as: String.self))
                                              ˄
                                              ╰─ warning: 'cast(as:)' is deprecated: Cast optional to non-optional produces invalid query expression [#DeprecatedDeclaration]
        """
      }
    }

    // NB: Inferring an optional type from context currently resolves to the deprecated overload.
    @Test func `casting optional to an inferred optional type`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var priority: Int?
        }
        func optional(_: some QueryExpression<String?>) {}
        optional(Reminder.columns.priority.cast())
        optional(Reminder.columns.priority.cast(as: String.self))
        optional(Reminder.columns.priority.cast(as: String?.self))
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var priority: Int?
        }
        func optional(_: some QueryExpression<String?>) {}
        optional(Reminder.columns.priority.cast())
                                           ˄
                                           ╰─ warning: 'cast(as:)' is deprecated: Cast optional to non-optional produces invalid query expression [#DeprecatedDeclaration]
        optional(Reminder.columns.priority.cast(as: String.self))
        optional(Reminder.columns.priority.cast(as: String?.self))
        """
      }
    }

    @Test func `casting to the same type is deprecated`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var priority: Int?
          var title = ""
        }
        _ = Reminder.select { $0.id.cast(as: Int.self) }
        _ = Reminder.select { $0.priority.cast(as: Int?.self) }
        _ = Reminder.select { $0.title.cast(as: String.self) }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var priority: Int?
          var title = ""
        }
        _ = Reminder.select { $0.id.cast(as: Int.self) }
                                    ˄
                                    ╰─ warning: 'cast(as:)' is deprecated: Cast to same query value type always succeeds [#DeprecatedDeclaration]
        _ = Reminder.select { $0.priority.cast(as: Int?.self) }
                                          ˄
                                          ╰─ warning: 'cast(as:)' is deprecated: Cast to same query value type always succeeds [#DeprecatedDeclaration]
        _ = Reminder.select { $0.title.cast(as: String.self) }
                                       ˄
                                       ╰─ warning: 'cast(as:)' is deprecated: Cast to same query value type always succeeds [#DeprecatedDeclaration]
        """
      }
    }

    @Test func `casting to an inferred same type is deprecated`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var position = 0
        }
        _ = Reminder.where { $0.id.cast().eq($0.position) }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var position = 0
        }
        _ = Reminder.where { $0.id.cast().eq($0.position) }
                                   ˄
                                   ╰─ warning: 'cast(as:)' is deprecated: Cast to same query value type always succeeds [#DeprecatedDeclaration]
        """
      }
    }

    @Test func `casting to a different type compiles cleanly`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var priority: Int?
          var title = ""
        }
        _ = Reminder.select { $0.id.cast(as: String.self) }
        _ = Reminder.select { $0.id.cast(as: String?.self) }
        _ = Reminder.select { $0.title.cast(as: Int.self) }
        _ = Reminder.select { $0.priority.cast(as: String.self) }
        _ = Reminder.select { $0.priority.cast(as: String?.self) }
        _ = Reminder.select { $0.priority.cast(as: Double.self).avg() }
        _ = Reminder.where { $0.title.cast().eq($0.id) }
        """
      } diagnostics: {
        ""
      }
    }
  }
}
