import Foundation
import StructuredQueries
import StructuredQueriesSQLite

// NB: This is a compile-time test for a 'select' overload.
@Table
private struct ReminderRow {
  let reminder: Reminder
  let isPastDue: Bool
  @Column(as: [String].JSONRepresentation.self)
  let tags: [String]
}
private var remindersQuery: some Statement<ReminderRow> {
  Reminder
    .limit(1)
    .select {
      ReminderRow.Columns(
        reminder: $0,
        isPastDue: true,
        tags: #sql("[]")
      )
    }
}

@Table
private struct Foo {
  var id: Int
  var barId: Int?
}
@Table
private struct Bar {
  var id: Int
  var baz: String?
}
func dynamicMemberLookup() {
  _ = Foo.all
    .leftJoin(Bar.all) { $0.barId.eq($1.id) }
    .where { f, b in
      b.baz.is(nil)
    }
}

@Table
struct TableWithComments {
  /// The user's identifier.
  let id: /* TODO: UUID */ Int  // Primary key
  /// The user's email.
  var email: String? = ""  // TODO: Should this be non-optional?
  /// The user's age.
  var age: Int
}

@Table private struct StructTableWithManyFields {
  var a1: Foo?
  var a2: Foo?
  var a3: Foo?
  var a4: Foo?
  var a5: Foo?
  var a6: Foo?
  var a7: Foo?
  var a8: Foo?
  var a9: Foo?
  var a10: Foo?
  var a11: Foo?
  var a12: Foo?
}

@Selection private struct StructSelectionWithManyFields {
  var a1: Foo?
  var a2: Foo?
  var a3: Foo?
  var a4: Foo?
  var a5: Foo?
  var a6: Foo?
  var a7: Foo?
  var a8: Foo?
  var a9: Foo?
  var a10: Foo?
  var a11: Foo?
  var a12: Foo?
}

@DatabaseFunction
private func functionWithLotsOfArguments(
  a1: Foo?,
  a2: Foo?,
  a3: Foo?,
  a4: Foo?,
  a5: Foo?,
  a6: Foo?,
  a7: Foo?,
  a8: Foo?,
  a9: Foo?,
  a10: Foo?,
  a11: Foo?,
  a12: Foo?
) {
}

@Table
private struct TableWithNestedRepresentation {
  struct Nested: Codable, Equatable {
    var x = 0
  }

  enum Status: Int, QueryBindable {
    case active, archived
  }

  let id: Int

  @Column(as: Nested.JSONRepresentation.self)
  var nested: Nested

  @Column(as: Nested.JSONRepresentation.self)
  var nestedWithDefault = Nested(x: 1)

  var status: Status = .active
}
private func nestedRepresentationDraft() {
  _ = TableWithNestedRepresentation.Draft(nested: TableWithNestedRepresentation.Nested())
}
private enum Namespace {
  struct Sibling: Codable, Equatable {
    var y = 0
  }

  @Table
  struct TableWithSiblingRepresentation {
    let id: Int

    @Column(as: Sibling.JSONRepresentation.self)
    var sibling: Sibling
  }
}
private func siblingRepresentationDraft() {
  _ = Namespace.TableWithSiblingRepresentation.Draft(sibling: Namespace.Sibling())
}

// NB: Nested access control mismatch
@Table
private struct Item {
  @Selection
  struct Group {
    var a: Int
    var b: Int
  }
  var group: Group?
}

// NB: Unannotated columns of non-Sendable types must not produce shared witness storage
private final class NonSendableDefault {
  init() {}
}
extension NonSendableDefault: QueryBindable {
  var queryBinding: QueryBinding { .null }
}
extension NonSendableDefault: QueryDecodable {
  convenience init(decoder: inout some QueryDecoder) throws { self.init() }
}
@Selection
private struct NonSendableDefaultColumns {
  var handle = NonSendableDefault()
  var title: String
}

// NB: Witness inference must handle backticks, optional inference, and multiple columns
@Selection
private struct WitnessEdgeCases {
  var `class` = Date(timeIntervalSince1970: 0)
  var note = Optional("hi")
  var stamp = Date(timeIntervalSince1970: 1)
}
private func witnessEdgeCases() {
  _ = WitnessEdgeCases.Columns()
}

// NB: Witness defaults may reference static members of the enclosing type
@Selection
private struct WitnessSelfReference {
  static let epoch = Date(timeIntervalSince1970: 42)
  var startsAt = Self.epoch
  var title: String
}
private func witnessSelfReference() {
  _ = WitnessSelfReference.Columns(title: "ok")
}

// NB: Unannotated '@Column(as:)' primary keys must produce an optional draft column
@Table
private struct InferredRepresentationPrimaryKey {
  @Column(as: UUID.BytesRepresentation.self)
  var id = UUID()
  var title = ""
}
private func inferredRepresentationPrimaryKey() {
  let _: UUID? = InferredRepresentationPrimaryKey.Draft(title: "x").id
  _ = InferredRepresentationPrimaryKey.Draft.Columns(title: "x")
}

@Selection
private struct ReminderWithListTitle {
  let title: String
  let listTitle: String
}
private func joinedStatement<V: QueryRepresentable, From: Table, J: Table>(
  _ statement: Select<V, From, J>,
  by grouping: (From.TableColumns, J.TableColumns) -> some QueryExpression
) -> Select<V, From, J> {
  statement
}
private func joinedStatements() {
  _ = joinedStatement(
    Reminder
      .order(by: \.id)
      .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
      .select { ReminderWithListTitle.Columns(title: $0.title, listTitle: $1.title) },
    by: { $1.title }
  )
  _ = joinedStatement(
    Reminder
      .order(by: \.id)
      .leftJoin(RemindersList.all) { $0.remindersListID.eq($1.id) }
      .select { ReminderWithListTitle.Columns(title: $0.title, listTitle: $1.title ?? "") },
    by: { $1.title }
  )
  _ = joinedStatement(
    Reminder
      .order(by: \.id)
      .rightJoin(RemindersList.all) { $0.remindersListID.eq($1.id) }
      .select { ReminderWithListTitle.Columns(title: $0.title ?? "", listTitle: $1.title) },
    by: { $1.title }
  )
  _ = joinedStatement(
    Reminder
      .order(by: \.id)
      .fullJoin(RemindersList.all) { $0.remindersListID.eq($1.id) }
      .select { ReminderWithListTitle.Columns(title: $0.title ?? "", listTitle: $1.title ?? "") },
    by: { $1.title }
  )
}

// NB: 'eq', 'neq', 'is', and 'isNot' are the supported replacements for '==' and '!='
private enum EqualityOperators {
  @Table struct RemindersList {
    let id: Int
  }
  @Table struct Reminder {
    let id: Int
    var parentID: Int?
    var priority: Int?
    var remindersListID: Int
  }
  static func equalityOperators() {
    _ = Reminder.join(RemindersList.all) { $0.remindersListID.eq($1.id) }
    _ = Reminder.join(RemindersList.all) { $0.remindersListID.neq($1.id) }
    _ = Reminder.where { $0.id.eq(1) }
    _ = Reminder.where { $0.id.neq(1) }
    _ = Reminder.where { $0.id.is($0.parentID) }
    _ = Reminder.where { $0.id.isNot($0.parentID) }
    _ = Reminder.where { $0.priority.is(3) }
    _ = Reminder.where { $0.priority.isNot(3) }
    _ = Reminder.where { $0.priority.is(nil) }
    _ = Reminder.where { $0.priority.isNot(nil) }
    _ = Reminder.where { $0.parentID.eq($0.priority) }
    _ = Reminder.where { $0.parentID.neq($0.priority) }
  }
}

// NB: '#bind' and column group assignments in an update
private enum ColumnGroupUpdates {
  @Selection struct Coordinate {
    var latitude = 0.0
    var longitude = 0.0
  }
  @Selection struct Address {
    var street = ""
    var coordinate: Coordinate
    @Column(as: UUID.UppercasedRepresentation.self)
    var token: UUID
  }
  @Table struct Person {
    let id: Int
    var address: Address
    var previousAddress: Address?
    @Column(as: [String].JSONRepresentation.self)
    var tags: [String] = []
    @Column(as: UUID.UppercasedRepresentation.self)
    var token: UUID
  }
  static func columnGroupUpdates() {
    let address = Address(street: "", coordinate: Coordinate(), token: UUID())
    _ = Person.update { $0.tags = #bind(["home"]) }
    _ = Person.update { $0.token = #bind(UUID()) }
    _ = Person.update { $0.address = address }
    _ = Person.update { $0.previousAddress = address }
    _ = Person.update { $0.previousAddress = nil }
    _ = Person.update { $0.address.street = "1 Infinite Loop" }
    _ = Person.update { $0.address.street = $0.address.street.upper() }
    _ = Person.update { $0.address.token = #bind(UUID()) }
    _ = Person.update { $0.address.coordinate.latitude = 1 }
  }
}

#if CasePaths
  // NB: Entire enum cases can be assigned in an update
  private enum EnumCaseUpdates {
    @Selection struct Image {
      var caption = ""
      var url: URL
    }
    @Table enum Attachment {
      case image(Image)
      case link(URL)
      case note(String)
      @Column(as: Date.UnixTimeRepresentation.self)
      case timestamp(Date)
    }
    @Table struct Message {
      let id: Int
      var attachment: Attachment
    }
    static func enumCaseUpdates() {
      let url = URL(fileURLWithPath: "/")
      _ = Attachment.update { $0.image = Image(url: url) }
      _ = Attachment.update { $0.link = url }
      _ = Attachment.update { $0.note = "Hello" }
      _ = Attachment.update { $0.timestamp = #bind(Date()) }
      _ = Message.update { $0.attachment = .note("Hello") }
      _ = Message.update { $0.attachment.image = Image(url: url) }
      _ = Message.update { $0.attachment.link = #bind(url) }
      _ = Message.update { $0.attachment.note = "Hello" }
      _ = Message.update { $0.attachment.timestamp = #bind(Date()) }
    }
  }
#endif

// NB: Static helpers can be chained onto a 'Select' with supported columns and joins
private enum SelectStaticHelpers {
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
    static let listID =
      Self
      .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
      .select { _, remindersList in remindersList.id }
    static let withLists =
      Self
      .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
      .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
    static let summaryWithLists =
      Self
      .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
      .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
      .select { reminder, _, _ in
        (reminder.id, reminder.isCompleted, reminder.notes, reminder.position)
      }
  }
  static func selectStaticHelpers() {
    _ = Reminder.limit(1).incomplete
    _ = Reminder.limit(1).summary
    _ = Reminder.limit(1).listID
    _ = Reminder.limit(1).withLists
    _ = Reminder.limit(1).summaryWithLists
    _ = Reminder.limit(1).incomplete.summary
    _ = Reminder.limit(1).summary.incomplete
    _ = Reminder.limit(1).summary.summary
    _ = Reminder.limit(1).withLists.withLists
  }
}

// NB: Static helpers can be chained onto a 'Where' with any number of columns and joins
private enum WhereStaticHelpers {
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
    static let withList =
      Self
      .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
    static let withLists =
      Self
      .join(RemindersList.all) { $0.remindersListID.eq($1.id) }
      .join(RemindersList.all) { $0.remindersListID.eq($2.id) }
      .join(RemindersList.all) { $0.remindersListID.eq($3.id) }
  }
  static func whereStaticHelpers() {
    _ = Reminder.all.summary
    _ = Reminder.all.withList
    _ = Reminder.all.withLists
    _ = Reminder.incomplete.summary
    _ = Reminder.where(\.isCompleted).incomplete
    _ = Reminder.where(\.isCompleted).summary
    _ = Reminder.where(\.isCompleted).withList
    _ = Reminder.where(\.isCompleted).withLists
  }
}

// NB: Casting to a different type is not deprecated
private enum Casts {
  @Table struct Reminder {
    let id: Int
    var priority: Int?
    var title = ""
  }
  static func casts() {
    _ = Reminder.select { $0.id.cast(as: String.self) }
    _ = Reminder.select { $0.id.cast(as: String?.self) }
    _ = Reminder.select { $0.title.cast(as: Int.self) }
    _ = Reminder.select { $0.priority.cast(as: String.self) }
    _ = Reminder.select { $0.priority.cast(as: String?.self) }
    _ = Reminder.select { $0.priority.cast(as: Double.self).avg() }
    _ = Reminder.where { $0.title.cast().eq($0.id) }
  }
}

// NB: The replacements for deprecated APIs
private enum DeprecationReplacements {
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
  static func deprecationReplacements() {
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
  }
}
