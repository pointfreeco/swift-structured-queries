#if compiler(>=6.2) && canImport(CompilationTesting)
  import CompilationTesting
  import Testing

  extension CompilationTests {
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

      @Test func `casting optional to an inferred optional type`() async {
        await withKnownIssue(
          "Inferring an optional type from context resolves to the deprecated overload."
        ) {
          await assertCompilation(record: .never) {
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
            ""
          }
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
    }
  }
#endif
