import CompilationTesting
import Testing

extension BaseSuite {
  @Suite struct DeprecationsTests {
    @Test func `Values`() async {
      await assertCompilation {
        """
        _ = Values(1)
        _ = Values(1, "Hello")
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        _ = Values(1)
            ˄
            ╰─ warning: 'Values' is deprecated: renamed to 'Select(_:)' [#DeprecatedDeclaration]
            ╰─ note: use 'Select(_:)' instead
            ╰─ fix-it: Select
        _ = Values(1, "Hello")
            ˄
            ╰─ warning: 'Values' is deprecated: renamed to 'Select(_:)' [#DeprecatedDeclaration]
            ╰─ note: use 'Select(_:)' instead
            ╰─ fix-it: Select
        """
      }
    }

    @Test func `limit with an offset`() async {
      await assertCompilation {
        #"""
        @Table struct RemindersList {
          let id: Int
        }
        @Table struct Reminder {
          let id: Int
          var isCompleted = false
          var remindersListID: Int
          var title = ""
        }
        _ = Reminder.limit(1, offset: 2)
        _ = Reminder.limit({ _ in 1 }, offset: { _ in 2 })
        _ = Reminder.where(\.isCompleted).limit(1, offset: 2)
        _ = Reminder.where(\.isCompleted).limit({ _ in 1 }, offset: { _ in 2 })
        _ = Reminder.order(by: \.title).limit(1, offset: 2)
        _ = Reminder.order(by: \.title).limit({ _ in 1 }, offset: { _ in 2 })
        _ = Reminder
          .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
          .limit(1, offset: 2)
        _ = Reminder
          .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
          .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
          .limit({ _, _, _ in 1 }, offset: { _, _, _ in 2 })
        """#
      } diagnostics: {
        #"""
        import StructuredQueriesSQLite

        @Table struct RemindersList {
          let id: Int
        }
        @Table struct Reminder {
          let id: Int
          var isCompleted = false
          var remindersListID: Int
          var title = ""
        }
        _ = Reminder.limit(1, offset: 2)
                     ˄
                     ╰─ warning: 'limit(_:offset:)' is deprecated: Use 'limit(_:)' and 'offset(_:)', instead. [#DeprecatedDeclaration]
        _ = Reminder.limit({ _ in 1 }, offset: { _ in 2 })
                     ˄
                     ╰─ warning: 'limit(_:offset:)' is deprecated: Use 'limit(_:)' and 'offset(_:)', instead. [#DeprecatedDeclaration]
        _ = Reminder.where(\.isCompleted).limit(1, offset: 2)
                                          ˄
                                          ╰─ warning: 'limit(_:offset:)' is deprecated: Use 'limit(_:)' and 'offset(_:)', instead. [#DeprecatedDeclaration]
        _ = Reminder.where(\.isCompleted).limit({ _ in 1 }, offset: { _ in 2 })
                                          ˄
                                          ╰─ warning: 'limit(_:offset:)' is deprecated: Use 'limit(_:)' and 'offset(_:)', instead. [#DeprecatedDeclaration]
        _ = Reminder.order(by: \.title).limit(1, offset: 2)
                                        ˄
                                        ╰─ warning: 'limit(_:offset:)' is deprecated: Use 'limit(_:)' and 'offset(_:)', instead. [#DeprecatedDeclaration]
        _ = Reminder.order(by: \.title).limit({ _ in 1 }, offset: { _ in 2 })
                                        ˄
                                        ╰─ warning: 'limit(_:offset:)' is deprecated: Use 'limit(_:)' and 'offset(_:)', instead. [#DeprecatedDeclaration]
        _ = Reminder
          .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
          .limit(1, offset: 2)
           ˄
           ╰─ warning: 'limit(_:offset:)' is deprecated: Use 'limit(_:)' and 'offset(_:)', instead. [#DeprecatedDeclaration]
        _ = Reminder
          .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
          .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
          .limit({ _, _, _ in 1 }, offset: { _, _, _ in 2 })
           ˄
           ╰─ warning: 'limit(_:offset:)' is deprecated: Use 'limit(_:)' and 'offset(_:)', instead. [#DeprecatedDeclaration]
        """#
      }
    }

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

    @Test func `hasPrefix, hasSuffix, and contains`() async {
      await assertCompilation {
        #"""
        @Table struct RemindersList {
          let id: Int
        }
        @Table struct Reminder {
          let id: Int
          var remindersListID: Int
          var title = ""
        }
        _ = Reminder.where { $0.title.hasPrefix("Get") }
        _ = Reminder.where { $0.title.hasSuffix("Get") }
        _ = Reminder.where { $0.title.contains("Get") }
        _ = Reminder.where { [1, 2, 3].contains($0.id) }
        _ = Reminder.where { (1...3).contains($0.id) }
        _ = Reminder.where { RemindersList.select(\.id).contains($0.remindersListID) }
        """#
      } diagnostics: {
        #"""
        import StructuredQueriesSQLite

        @Table struct RemindersList {
          let id: Int
        }
        @Table struct Reminder {
          let id: Int
          var remindersListID: Int
          var title = ""
        }
        _ = Reminder.where { $0.title.hasPrefix("Get") }
                                      ˄
                                      ╰─ warning: 'hasPrefix' is deprecated: Prefer 'like("\(other)%")' instead [#DeprecatedDeclaration]
        _ = Reminder.where { $0.title.hasSuffix("Get") }
                                      ˄
                                      ╰─ warning: 'hasSuffix' is deprecated: Prefer 'like("%\(other)")' instead [#DeprecatedDeclaration]
        _ = Reminder.where { $0.title.contains("Get") }
                                      ˄
                                      ╰─ warning: 'contains' is deprecated: Prefer 'like("%\(other)%")' instead [#DeprecatedDeclaration]
        _ = Reminder.where { [1, 2, 3].contains($0.id) }
                                       ˄
                                       ╰─ warning: 'contains' is deprecated: Prefer 'element.in(self)' instead [#DeprecatedDeclaration]
        _ = Reminder.where { (1...3).contains($0.id) }
                                     ˄
                                     ╰─ warning: 'contains' is deprecated: Prefer 'element.between(lowerBound, and: upperBound)' instead [#DeprecatedDeclaration]
        _ = Reminder.where { RemindersList.select(\.id).contains($0.remindersListID) }
                                                        ˄
                                                        ╰─ warning: 'contains' is deprecated: Prefer 'element.in(self)' instead [#DeprecatedDeclaration]
        """#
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

    @Test func `interpolating a string into a query fragment`() async {
      await assertCompilation {
        #"""
        let name = "Blob"
        let _: QueryFragment = "SELECT \(name)"
        _ = #sql("SELECT \(name)", as: String.self)
        """#
      } diagnostics: {
        #"""
        import StructuredQueriesSQLite

        let name = "Blob"
        let _: QueryFragment = "SELECT \(name)"
                                        ˄
                                        ╰─ warning: 'appendInterpolation' is deprecated: String interpolation produces a bind for a string value; did you mean to make this explicit? To append raw SQL, use "\(raw: sqlString)". [#DeprecatedDeclaration]
                                        ╰─ note: use 'appendInterpolation(bind:)' instead
                                        ╰─ fix-it: bind:
        _ = #sql("SELECT \(name)", as: String.self)
            ˄
            ╰─ warning: 'appendInterpolation' is deprecated: String interpolation produces a bind for a string value; did you mean to make this explicit? To append raw SQL, use "\(raw: sqlString)". [#DeprecatedDeclaration]
            ╰─ note: use 'appendInterpolation(bind:)' instead
                          ˄
                          ╰─ warning: 'appendInterpolation' is deprecated: String interpolation produces a bind for a string value; did you mean to make this explicit? To append raw SQL, use "\(raw: sqlString)". [#DeprecatedDeclaration]
                          ╰─ note: use 'appendInterpolation(bind:)' instead
                          ╰─ fix-it: bind:
        """#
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

    @Test func `QueryFragment's string and bindings`() async {
      await assertCompilation {
        """
        let fragment: QueryFragment = "SELECT 1"
        _ = fragment.string
        _ = fragment.bindings
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        let fragment: QueryFragment = "SELECT 1"
        _ = fragment.string
                     ˄
                     ╰─ warning: 'string' is deprecated: Use 'QueryFragment.segments' to build up a SQL string and bindings in a single loop. [#DeprecatedDeclaration]
        _ = fragment.bindings
                     ˄
                     ╰─ warning: 'bindings' is deprecated: Use 'QueryFragment.segments' to build up a SQL string and bindings in a single loop. [#DeprecatedDeclaration]
        """
      }
    }

    @Test func `inserting and upserting rows without a trailing closure`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          var title = ""
        }
        let reminder = Reminder(id: 1)
        let draft = Reminder.Draft()
        _ = Reminder.insert(reminder)
        _ = Reminder.insert([reminder])
        _ = Reminder.insert(draft)
        _ = Reminder.insert([draft])
        _ = Reminder.upsert(draft)
        _ = Reminder.insert(or: .replace, reminder)
        _ = Reminder.insert(or: .replace, [reminder])
        _ = Reminder.insert(or: .replace, draft)
        _ = Reminder.insert(or: .replace, [draft])
        _ = Reminder.upsert(or: .replace, draft)
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          var title = ""
        }
        let reminder = Reminder(id: 1)
        let draft = Reminder.Draft()
        _ = Reminder.insert(reminder)
                     ˄
                     ╰─ warning: 'insert(_:onConflict:)' is deprecated: Use a trailing closure, instead: 'Table.insert { row }' [#DeprecatedDeclaration]
        _ = Reminder.insert([reminder])
                     ˄
                     ╰─ warning: 'insert(_:onConflict:)' is deprecated: Use a trailing closure, instead: 'Table.insert { rows }' [#DeprecatedDeclaration]
        _ = Reminder.insert(draft)
                     ˄
                     ╰─ warning: 'insert(_:onConflict:)' is deprecated: Use a trailing closure, instead: 'Table.insert { draft }' [#DeprecatedDeclaration]
        _ = Reminder.insert([draft])
                     ˄
                     ╰─ warning: 'insert(_:onConflict:)' is deprecated: Use a trailing closure, instead: 'Table.insert { drafts }' [#DeprecatedDeclaration]
        _ = Reminder.upsert(draft)
                     ˄
                     ╰─ warning: 'upsert' is deprecated: Use a trailing closure, instead: 'Table.upsert { draft }' [#DeprecatedDeclaration]
        _ = Reminder.insert(or: .replace, reminder)
                     ˄
                     ╰─ warning: 'insert(or:_:onConflict:)' is deprecated: Use a trailing closure, instead: 'Table.insert { row }' [#DeprecatedDeclaration]
        _ = Reminder.insert(or: .replace, [reminder])
                     ˄
                     ╰─ warning: 'insert(or:_:onConflict:)' is deprecated: Use a trailing closure, instead: 'Table.insert { rows }' [#DeprecatedDeclaration]
        _ = Reminder.insert(or: .replace, draft)
                     ˄
                     ╰─ warning: 'insert(or:_:onConflict:)' is deprecated: Use a trailing closure, instead: 'Table.insert { draft }' [#DeprecatedDeclaration]
        _ = Reminder.insert(or: .replace, [draft])
                     ˄
                     ╰─ warning: 'insert(or:_:onConflict:)' is deprecated: Use a trailing closure, instead: 'Table.insert { drafts }' [#DeprecatedDeclaration]
        _ = Reminder.upsert(or: .replace, draft)
                     ˄
                     ╰─ warning: 'upsert(or:_:)' is deprecated: Use a trailing closure, instead: 'Table.upsert { draft }' [#DeprecatedDeclaration]
        """
      }
    }

    @Test func `inserting with onConflict`() async {
      await assertCompilation {
        #"""
        @Table struct RemindersList {
          let id: Int
          var title = ""
        }
        @Table struct Reminder {
          let id: Int
          var title = ""
        }
        let reminder = Reminder(id: 1)
        _ = Reminder.insert {
          reminder
        } onConflict: {
          $0.title = ""
        }
        _ = Reminder.insert {
          $0.title
        } values: {
          ""
        } onConflict: {
          $0.title = ""
        }
        _ = Reminder.insert {
          $0.title
        } select: {
          RemindersList.select(\.title)
        } onConflict: {
          $0.title = ""
        }
        """#
      } diagnostics: {
        #"""
        import StructuredQueriesSQLite

        @Table struct RemindersList {
          let id: Int
          var title = ""
        }
        @Table struct Reminder {
          let id: Int
          var title = ""
        }
        let reminder = Reminder(id: 1)
        _ = Reminder.insert {
                     ˄
                     ╰─ warning: 'insert(_:values:onConflict:)' is deprecated: renamed to 'insert(_:values:onConflictDoUpdate:)' [#DeprecatedDeclaration]
                     ╰─ note: use 'insert(_:values:onConflictDoUpdate:)' instead
          reminder
        } onConflict: {
          $0.title = ""
        }
        _ = Reminder.insert {
                     ˄
                     ╰─ warning: 'insert(_:values:onConflict:)' is deprecated: renamed to 'insert(_:values:onConflictDoUpdate:)' [#DeprecatedDeclaration]
                     ╰─ note: use 'insert(_:values:onConflictDoUpdate:)' instead
          $0.title
        } values: {
          ""
        } onConflict: {
          $0.title = ""
        }
        _ = Reminder.insert {
                     ˄
                     ╰─ warning: 'insert(_:select:onConflict:)' is deprecated: renamed to 'insert(_:select:onConflictDoUpdate:)' [#DeprecatedDeclaration]
                     ╰─ note: use 'insert(_:select:onConflictDoUpdate:)' instead
          $0.title
        } select: {
          RemindersList.select(\.title)
        } onConflict: {
          $0.title = ""
        }
        """#
      }
    }

    @Test func `conflict resolution as a leading argument`() async {
      await assertCompilation {
        #"""
        @Table struct RemindersList {
          let id: Int
          var title = ""
        }
        @Table struct Reminder {
          let id: Int
          var isCompleted = false
          var title = ""
        }
        let reminder = Reminder(id: 1)
        let draft = Reminder.Draft()
        _ = Reminder.insert(or: .replace)
        _ = Reminder.insert(or: .replace) { reminder }
        _ = Reminder.insert(or: .replace) { $0.title } values: { "" }
        _ = Reminder.insert(or: .replace) { $0.title } select: { RemindersList.select(\.title) }
        _ = Reminder.upsert(or: .replace) { draft }
        _ = Reminder.update(or: .replace) { $0.title = "" }
        _ = Reminder.update(or: .replace, reminder)
        _ = Reminder.where(\.isCompleted).update(or: .replace) { $0.title = "" }
        """#
      } diagnostics: {
        #"""
        import StructuredQueriesSQLite

        @Table struct RemindersList {
          let id: Int
          var title = ""
        }
        @Table struct Reminder {
          let id: Int
          var isCompleted = false
          var title = ""
        }
        let reminder = Reminder(id: 1)
        let draft = Reminder.Draft()
        _ = Reminder.insert(or: .replace)
                     ˄
                     ╰─ warning: 'insert(or:)' is deprecated: renamed to 'insert()' [#DeprecatedDeclaration]
                     ╰─ note: use 'insert()' instead
        _ = Reminder.insert(or: .replace) { reminder }
                     ˄
                     ╰─ warning: 'insert(or:_:values:onConflictDoUpdate:where:)' is deprecated: renamed to 'insert(_:values:onConflictDoUpdate:where:)' [#DeprecatedDeclaration]
                     ╰─ note: use 'insert(_:values:onConflictDoUpdate:where:)' instead
        _ = Reminder.insert(or: .replace) { $0.title } values: { "" }
                     ˄
                     ╰─ warning: 'insert(or:_:values:onConflictDoUpdate:where:)' is deprecated: renamed to 'insert(_:values:onConflictDoUpdate:where:)' [#DeprecatedDeclaration]
                     ╰─ note: use 'insert(_:values:onConflictDoUpdate:where:)' instead
        _ = Reminder.insert(or: .replace) { $0.title } select: { RemindersList.select(\.title) }
                     ˄
                     ╰─ warning: 'insert(or:_:select:onConflictDoUpdate:where:)' is deprecated: renamed to 'insert(_:select:onConflictDoUpdate:where:)' [#DeprecatedDeclaration]
                     ╰─ note: use 'insert(_:select:onConflictDoUpdate:where:)' instead
        _ = Reminder.upsert(or: .replace) { draft }
                     ˄
                     ╰─ warning: 'upsert(or:values:)' is deprecated: renamed to 'upsert(value:)' [#DeprecatedDeclaration]
                     ╰─ note: use 'upsert(value:)' instead
        _ = Reminder.update(or: .replace) { $0.title = "" }
                     ˄
                     ╰─ warning: 'update(or:set:)' is deprecated: renamed to 'update(set:)' [#DeprecatedDeclaration]
                     ╰─ note: use 'update(set:)' instead
        _ = Reminder.update(or: .replace, reminder)
                     ˄
                     ╰─ warning: 'update(or:_:)' is deprecated: renamed to 'update(_:)' [#DeprecatedDeclaration]
                     ╰─ note: use 'update(_:)' instead
        _ = Reminder.where(\.isCompleted).update(or: .replace) { $0.title = "" }
                                          ˄
                                          ╰─ warning: 'update(or:set:)' is deprecated: renamed to 'update(set:)' [#DeprecatedDeclaration]
                                          ╰─ note: use 'update(set:)' instead
        """#
      }
    }

    @Test func `touch triggers`() async {
      await assertCompilation {
        #"""
        import Foundation
        @Table struct Reminder {
          let id: Int
          var title = ""
          var updatedAt: Date?
        }
        _ = Reminder.createTemporaryTrigger(afterInsertTouch: { $0.title = "" })
        _ = Reminder.createTemporaryTrigger(afterInsertTouch: \.updatedAt)
        _ = Reminder.createTemporaryTrigger(afterUpdateTouch: { $0.title = "" })
        _ = Reminder.createTemporaryTrigger(afterUpdateTouch: \.updatedAt)
        """#
      } diagnostics: {
        #"""
        import StructuredQueriesSQLite

        import Foundation
        @Table struct Reminder {
          let id: Int
          var title = ""
          var updatedAt: Date?
        }
        _ = Reminder.createTemporaryTrigger(afterInsertTouch: { $0.title = "" })
                     ˄
                     ╰─ warning: 'createTemporaryTrigger(_:ifNotExists:afterInsertTouch:fileID:line:column:)' is deprecated: Prefer 'createTemporaryTrigger(after: .insert(touch:))', instead [#DeprecatedDeclaration]
        _ = Reminder.createTemporaryTrigger(afterInsertTouch: \.updatedAt)
                     ˄
                     ╰─ warning: 'createTemporaryTrigger(_:ifNotExists:afterInsertTouch:fileID:line:column:)' is deprecated: Prefer 'createTemporaryTrigger(after: .insert(touch:))', instead [#DeprecatedDeclaration]
        _ = Reminder.createTemporaryTrigger(afterUpdateTouch: { $0.title = "" })
                     ˄
                     ╰─ warning: 'createTemporaryTrigger(_:ifNotExists:afterUpdateTouch:fileID:line:column:)' is deprecated: Prefer 'createTemporaryTrigger(after: .update(touch:))', instead [#DeprecatedDeclaration]
        _ = Reminder.createTemporaryTrigger(afterUpdateTouch: \.updatedAt)
                     ˄
                     ╰─ warning: 'createTemporaryTrigger(_:ifNotExists:afterUpdateTouch:fileID:line:column:)' is deprecated: Prefer 'createTemporaryTrigger(after: .update(touch:))', instead [#DeprecatedDeclaration]
        """#
      }
    }

    @Test func `JSONRepresentation and jsonPatch`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
          @Column(as: [String: String].JSONRepresentation.self)
          var metadata: [String: String] = [:]
        }
        _ = JSONRepresentation<[String]>.self
        _ = Reminder.update { $0.metadata = $0.metadata.jsonPatch($0.metadata) }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
          @Column(as: [String: String].JSONRepresentation.self)
          var metadata: [String: String] = [:]
        }
        _ = JSONRepresentation<[String]>.self
            ˄
            ╰─ warning: 'JSONRepresentation' is deprecated: Use 'MyCodableType.JSONRepresentation', instead. [#DeprecatedDeclaration]
        _ = Reminder.update { $0.metadata = $0.metadata.jsonPatch($0.metadata) }
                                                        ˄
                                                        ╰─ warning: 'jsonPatch' is deprecated: Use 'jsonSet' and 'jsonRemove' to update JSON values, instead [#DeprecatedDeclaration]
        """
      }
    }

    @Test func `default date and UUID representations`() async {
      await assertCompilation {
        """
        import Foundation
        _ = Date.ISO8601Representation.self
        _ = Date?.ISO8601Representation.self
        _ = UUID.LowercasedRepresentation.self
        _ = UUID?.LowercasedRepresentation.self
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        import Foundation
        _ = Date.ISO8601Representation.self
                 ˄
                 ╰─ warning: 'ISO8601Representation' is deprecated: ISO-8601 text is the default representation and is no longer explicitly needed. [#DeprecatedDeclaration]
        _ = Date?.ISO8601Representation.self
                  ˄
                  ╰─ warning: 'ISO8601Representation' is deprecated: ISO-8601 text is the default representation and is no longer explicitly needed. [#DeprecatedDeclaration]
        _ = UUID.LowercasedRepresentation.self
                 ˄
                 ╰─ warning: 'LowercasedRepresentation' is deprecated: Lowercased text is the default representation and is no longer explicitly needed. [#DeprecatedDeclaration]
        _ = UUID?.LowercasedRepresentation.self
                  ˄
                  ╰─ warning: 'LowercasedRepresentation' is deprecated: Lowercased text is the default representation and is no longer explicitly needed. [#DeprecatedDeclaration]
        """
      }
    }

    @Test func `PrimaryTable`() async {
      await assertCompilation {
        """
        @Table struct Reminder {
          let id: Int
        }
        _ = Reminder.Draft.PrimaryTable.self
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Reminder {
          let id: Int
        }
        _ = Reminder.Draft.PrimaryTable.self
                           ˄
                           ╰─ warning: 'PrimaryTable' is deprecated: renamed to 'SourceTable' [#DeprecatedDeclaration]
                           ╰─ note: use 'SourceTable' instead
                           ╰─ fix-it: SourceTable
        """
      }
    }

    @Test func `@Columns`() async {
      await assertCompilation {
        """
        @Table struct Tag {
          @Columns(primaryKey: true)
          let name: String
        }
        """
      } diagnostics: {
        """
        import StructuredQueriesSQLite

        @Table struct Tag {
        ˄
        ╰─ warning: 'Columns(as:primaryKey:lazyInitializable:)' is deprecated: renamed to 'Column' [#DeprecatedDeclaration]
        ╰─ note: use 'Column' instead
          @Columns(primaryKey: true)
           ˄
           ╰─ warning: 'Columns(as:primaryKey:lazyInitializable:)' is deprecated: renamed to 'Column' [#DeprecatedDeclaration]
           ╰─ note: use 'Column' instead
           ╰─ fix-it: Column
          let name: String
        }
        """
      }
    }

    @Test func `replacements compile cleanly`() async {
      await assertCompilation {
        #"""
        import Foundation
        @Table struct RemindersList {
          let id: Int
          var title = ""
        }
        @Table struct Reminder {
          let id: Int
          var isCompleted = false
          var remindersListID: Int
          var title = ""
          var updatedAt: Date?
        }
        let reminder = Reminder(id: 1, remindersListID: 1)
        let draft = Reminder.Draft(remindersListID: 1)
        let name = "Blob"
        _ = Select(1)
        _ = Select(1, "Hello")
        _ = Reminder.limit(1).offset(2)
        _ = Reminder.where(\.isCompleted).limit(1).offset(2)
        _ = Reminder.where { $0.title.like("Get%") }
        _ = Reminder.where { $0.id.in([1, 2, 3]) }
        _ = Reminder.where { $0.id.between(1, and: 3) }
        _ = Reminder.where { $0.remindersListID.in(RemindersList.select(\.id)) }
        _ = Reminder.select { $0.title.length() }
        _ = Reminder.select { $0.title.count() }
        let _: QueryFragment = "SELECT \(bind: name)"
        let _: QueryFragment = "SELECT \(raw: name)"
        _ = Reminder.insert { reminder }
        _ = Reminder.insert { [reminder] }
        _ = Reminder.insert { draft }
        _ = Reminder.upsert { draft }
        _ = Reminder.insert {
          reminder
        } onConflictDoUpdate: {
          $0.title = ""
        }
        _ = Reminder.createTemporaryTrigger(after: .insert(touch: \.updatedAt))
        _ = Reminder.createTemporaryTrigger(after: .update(touch: \.updatedAt))
        _ = Reminder.Draft.SourceTable.self
        """#
      } diagnostics: {
        ""
      }
    }
  }
}
