#if compiler(>=6.2) && canImport(CompilationTesting)
  import CompilationTesting
  import Testing

  extension CompilationTests {
    @Suite struct ColumnCheckDiagnosticsTests {
      @Test func `RawRepresentable but not QueryBindable`() async {
        await assertCompilation {
          """
          enum Priority: Int { case low, medium, high }
          @Table struct Reminder {
            var priority: Priority

            var priorityWithDefault = Priority.low
          }
          """
        } diagnostics: {
          """
          import StructuredQueriesSQLite

          enum Priority: Int { case low, medium, high }
          @Table struct Reminder {
          ˄
          ╰─ error: type 'Priority' does not conform to protocol 'QueryRepresentable'
          ╰─ error: could not infer type for placeholder
          ╰─ error: incorrect argument label in call (have 'queryOutput:', expected 'rawValue:')
          ╰─ error: cannot convert value of type 'Priority' to expected argument type 'Int'
          ╰─ error: type 'Priority' does not conform to protocol 'QueryRepresentable'
          ╰─ error: type 'Priority' has no member '_columnWidth'
          ╰─ error: global function '_columnWidth' requires that 'Priority' conform to 'QueryExpression'
          ╰─ note: did you mean to use '.rawValue'?
            var priority: Priority
            ˄
            ╰─ error: 'Priority' is not representable as a column; conform it to 'QueryBindable' to store it as its raw value (from macro 'StructuredQueries.ColumnCheck')
            ╰─ note: Apply '@Column(as: Priority.RawRepresentation.self)' to store as its raw value
            ╰─ fix-it: @Column(as: Priority.RawRepresentation.self) var priority: Priority
            ╰─ note: Apply '@Column(as:)' to specify a representation
            ╰─ fix-it: @Column(as: <#QueryRepresentable.Type#>) var priority: Priority
            ╰─ note: Apply '@Ephemeral' to exclude from table
            ╰─ fix-it: @Ephemeral var priority: Priority

            var priorityWithDefault = Priority.low
            ˄
            ╰─ error: 'Priority.low' is not representable as a column; conform it to 'QueryBindable' to store it as its raw value (from macro 'StructuredQueries.ColumnCheck')
            ╰─ note: Apply '@Column(as:)' to specify a representation
            ╰─ fix-it: @Column(as: <#QueryRepresentable.Type#>) var priorityWithDefault = Priority.low
            ╰─ note: Apply '@Ephemeral' to exclude from table
            ╰─ fix-it: @Ephemeral var priorityWithDefault = Priority.low
          }
          """
        }
      }

      @Test func `JSON representation`() async {
        await assertCompilation {
          """
          @Table struct Model {
            var strings: [String]
          }
          """
        } diagnostics: {
          """
          import StructuredQueriesSQLite

          @Table struct Model {
          ˄
          ╰─ error: '_TableColumn' requires the types 'String' and 'UInt8' be equivalent
          ╰─ error: '_TableColumn' requires the types 'String' and 'UInt8' be equivalent
          ╰─ error: referencing static property '_columnWidth' on 'Array' requires the types 'String' and 'UInt8' be equivalent
            var strings: [String]
            ˄
            ╰─ error: '[String]' is not representable as a column (from macro 'StructuredQueries.ColumnCheck')
            ╰─ note: Apply '@Column(as: [String].JSONRepresentation.self)' to store as JSON
            ╰─ fix-it: @Column(as: [String].JSONRepresentation.self) var strings: [String]
            ╰─ note: Apply '@Column(as: [String].JSONBRepresentation.self)' to store as JSONB
            ╰─ fix-it: @Column(as: [String].JSONBRepresentation.self) var strings: [String]
            ╰─ note: Apply '@Column(as:)' to specify a representation
            ╰─ fix-it: @Column(as: <#QueryRepresentable.Type#>) var strings: [String]
            ╰─ note: Apply '@Ephemeral' to exclude from table
            ╰─ fix-it: @Ephemeral var strings: [String]
          }
          """
        }
      }
    }
  }
#endif
