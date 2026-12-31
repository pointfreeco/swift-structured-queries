import MacroTesting
import StructuredQueriesMacros
import Testing

extension SnapshotTests {
  @MainActor
  @Suite struct LazyInitializableTests {
    @Test func explicitLazyInitializable() {
      assertMacro {
        """
        @Table
        struct Place {
          let id: Int
          @Column(lazyInitializable: true)
          var latitude: Double
          @Column(lazyInitializable: true)
          var longitude: Double
        }
        """
      } expansion: {
        #"""
        struct Place {
          @StructuredQueries.ColumnCheck(Int.self)
          let id: Int
          @StructuredQueries.ColumnCheck(Double.self)
          var latitude: Double
          @StructuredQueries.ColumnCheck(Double.self)
          var longitude: Double

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = Place
            public typealias PrimaryKey = Int
            @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._ColumnDefinition public var latitude = StructuredQueriesCore._TableColumn<QueryValue, Double>.for("latitude", keyPath: \QueryValue.latitude)
            @StructuredQueries._ColumnDefinition public var longitude = StructuredQueriesCore._TableColumn<QueryValue, Double>.for("longitude", keyPath: \QueryValue.longitude)
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.latitude._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.longitude._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.latitude._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.longitude._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.id), \(self.latitude), \(self.longitude)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = Place
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              id: some StructuredQueriesCore.QueryExpression<Int>,
              latitude: some StructuredQueriesCore.QueryExpression<Double>,
              longitude: some StructuredQueriesCore.QueryExpression<Double>
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: id._allColumns)
              allColumns.append(contentsOf: latitude._allColumns)
              allColumns.append(contentsOf: longitude._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = Place
            @StructuredQueries.ColumnCheck(Int?.self)
            var id: Int?
            @StructuredQueries.ColumnCheck(Double?.self) var latitude: Double?
            @StructuredQueries.ColumnCheck(Double?.self) var longitude: Double?

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
              @StructuredQueries._ColumnDefinition public var latitude = StructuredQueriesCore._TableColumn<QueryValue, Double?>.for("latitude", keyPath: \QueryValue.latitude, default: nil)
              @StructuredQueries._ColumnDefinition public var longitude = StructuredQueriesCore._TableColumn<QueryValue, Double?>.for("longitude", keyPath: \QueryValue.longitude, default: nil)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.latitude._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.longitude._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.latitude._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.longitude._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.latitude), \(self.longitude)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                latitude: some StructuredQueriesCore.QueryExpression<Double?> = Optional<Double>(queryOutput: nil),
                longitude: some StructuredQueriesCore.QueryExpression<Double?> = Optional<Double>(queryOutput: nil)
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: latitude._allColumns)
                allColumns.append(contentsOf: longitude._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Optional<Int>._columnWidth
              columnWidth += Optional<Double>._columnWidth
              columnWidth += Optional<Double>._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Int._columnWidth
            columnWidth += Double._columnWidth
            columnWidth += Double._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "places"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            self.id = try decoder.decode(Self.columns.id)
            self.latitude = try decoder.decode(Self.columns.latitude)
            self.longitude = try decoder.decode(Self.columns.longitude)
          }
          nonisolated init(_ other: SourceTable) {
            self.id = other.id
            self.latitude = other.latitude
            self.longitude = other.longitude
          }
        }

        nonisolated extension Place: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let id = try decoder.decode(Self.columns.id)
            let latitude = try decoder.decode(Self.columns.latitude)
            let longitude = try decoder.decode(Self.columns.longitude)
            guard let id else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let latitude else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let longitude else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.id = id
            self.latitude = latitude
            self.longitude = longitude
          }
        }
        """#
      }
    }

    @Test func explicitLazyInitializableFalse() {
      assertMacro {
        """
        @Table
        struct Place {
          let id: Int
          @Column(lazyInitializable: false)
          var latitude: Double
        }
        """
      } expansion: {
        #"""
        struct Place {
          @StructuredQueries.ColumnCheck(Int.self)
          let id: Int
          @StructuredQueries.ColumnCheck(Double.self)
          var latitude: Double

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = Place
            public typealias PrimaryKey = Int
            @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._ColumnDefinition public var latitude = StructuredQueriesCore._TableColumn<QueryValue, Double>.for("latitude", keyPath: \QueryValue.latitude)
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.latitude._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.latitude._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.id), \(self.latitude)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = Place
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              id: some StructuredQueriesCore.QueryExpression<Int>,
              latitude: some StructuredQueriesCore.QueryExpression<Double>
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: id._allColumns)
              allColumns.append(contentsOf: latitude._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = Place
            @StructuredQueries.ColumnCheck(Int?.self)
            var id: Int?
            @StructuredQueries.ColumnCheck(Double.self) var latitude: Double

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
              @StructuredQueries._ColumnDefinition public var latitude = StructuredQueriesCore._TableColumn<QueryValue, Double>.for("latitude", keyPath: \QueryValue.latitude)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.latitude._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.latitude._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.latitude)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                latitude: some StructuredQueriesCore.QueryExpression<Double>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: latitude._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Optional<Int>._columnWidth
              columnWidth += Double._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Int._columnWidth
            columnWidth += Double._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "places"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            self.id = try decoder.decode(Self.columns.id)
            let latitude = try decoder.decode(Self.columns.latitude)
            guard let latitude else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.latitude = latitude
          }
          nonisolated init(_ other: SourceTable) {
            self.id = other.id
            self.latitude = other.latitude
          }
        }

        nonisolated extension Place: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let id = try decoder.decode(Self.columns.id)
            let latitude = try decoder.decode(Self.columns.latitude)
            guard let id else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let latitude else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.id = id
            self.latitude = latitude
          }
        }
        """#
      }
    }

    @Test func lazyInitializableWithRepresentation() {
      assertMacro {
        """
        @Table
        struct Event {
          let id: Int
          @Column(as: Date.ISO8601Representation.self, lazyInitializable: true)
          var startsAt: Date
        }
        """
      } expansion: {
        #"""
        struct Event {
          @StructuredQueries.ColumnCheck(Int.self)
          let id: Int
          @StructuredQueries.ColumnCheck(Date.ISO8601Representation.self)
          var startsAt: Date

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = Event
            public typealias PrimaryKey = Int
            @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._ColumnDefinition public var startsAt = StructuredQueriesCore._TableColumn<QueryValue, Date.ISO8601Representation>.for("startsAt", keyPath: \QueryValue.startsAt)
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.startsAt._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.startsAt._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.id), \(self.startsAt)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = Event
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              id: some StructuredQueriesCore.QueryExpression<Int>,
              startsAt: some StructuredQueriesCore.QueryExpression<Date.ISO8601Representation>
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: id._allColumns)
              allColumns.append(contentsOf: startsAt._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = Event
            @StructuredQueries.ColumnCheck(Int?.self)
            var id: Int?
            @StructuredQueries.ColumnCheck(Optional<Date.ISO8601Representation>.self) var startsAt: Date?

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
              @StructuredQueries._ColumnDefinition public var startsAt = StructuredQueriesCore._TableColumn<QueryValue, Optional<Date.ISO8601Representation>>.for("startsAt", keyPath: \QueryValue.startsAt, default: nil)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.startsAt._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.startsAt._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.startsAt)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                startsAt: some StructuredQueriesCore.QueryExpression<Optional<Date.ISO8601Representation>> = Optional<Date.ISO8601Representation>(queryOutput: nil)
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: startsAt._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Optional<Int>._columnWidth
              columnWidth += Optional<Date.ISO8601Representation>._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Int._columnWidth
            columnWidth += Date.ISO8601Representation._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "events"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            self.id = try decoder.decode(Self.columns.id)
            self.startsAt = try decoder.decode(Self.columns.startsAt)
          }
          nonisolated init(_ other: SourceTable) {
            self.id = other.id
            self.startsAt = other.startsAt
          }
        }

        nonisolated extension Event: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let id = try decoder.decode(Self.columns.id)
            let startsAt = try decoder.decode(Self.columns.startsAt)
            guard let id else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let startsAt else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.id = id
            self.startsAt = startsAt
          }
        }
        """#
      }
    }

    @Test func explicitLazyInitializableColumnGroup() {
      assertMacro {
        """
        @Table
        struct Place {
          let id: Int
          @Columns(lazyInitializable: true)
          var coordinate: Coordinate
        }
        """
      } expansion: {
        #"""
        struct Place {
          @StructuredQueries.ColumnCheck(Int.self)
          let id: Int
          @StructuredQueries.ColumnCheck(Coordinate.self)
          var coordinate: Coordinate

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = Place
            public typealias PrimaryKey = Int
            @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._ColumnDefinition public var coordinate = StructuredQueriesCore._TableColumn<QueryValue, Coordinate>.for("coordinate", keyPath: \QueryValue.coordinate)
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.coordinate._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.coordinate._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.id), \(self.coordinate)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = Place
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              id: some StructuredQueriesCore.QueryExpression<Int>,
              coordinate: some StructuredQueriesCore.QueryExpression<Coordinate>
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: id._allColumns)
              allColumns.append(contentsOf: coordinate._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = Place
            @StructuredQueries.ColumnCheck(Int?.self)
            var id: Int?
            @StructuredQueries.ColumnCheck(Coordinate?.self) var coordinate: Coordinate?

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
              @StructuredQueries._ColumnDefinition public var coordinate = StructuredQueriesCore._TableColumn<QueryValue, Coordinate?>.for("coordinate", keyPath: \QueryValue.coordinate, default: nil)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.coordinate._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.coordinate._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.coordinate)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                coordinate: some StructuredQueriesCore.QueryExpression<Coordinate?> = Optional<Coordinate>(queryOutput: nil)
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: coordinate._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Optional<Int>._columnWidth
              columnWidth += Optional<Coordinate>._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Int._columnWidth
            columnWidth += Coordinate._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "places"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            self.id = try decoder.decode(Self.columns.id)
            self.coordinate = try decoder.decode(Self.columns.coordinate)
          }
          nonisolated init(_ other: SourceTable) {
            self.id = other.id
            self.coordinate = other.coordinate
          }
        }

        nonisolated extension Place: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let id = try decoder.decode(Self.columns.id)
            let coordinate = try decoder.decode(Self.columns.coordinate)
            guard let id else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let coordinate else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.id = id
            self.coordinate = coordinate
          }
        }
        """#
      }
    }

    @Test func doesNotDoubleOptionalizeOptionalRepresentationColumns() {
      assertMacro {
        """
        @Table
        struct Record {
          let id: Int
          @Column(as: CKRecord?.SystemFieldsRepresentation.self)
          var systemFields: CKRecord?
        }
        """
      } expansion: {
        #"""
        struct Record {
          @StructuredQueries.ColumnCheck(Int.self)
          let id: Int
          @StructuredQueries.ColumnCheck(CKRecord?.SystemFieldsRepresentation.self)
          var systemFields: CKRecord?

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = Record
            public typealias PrimaryKey = Int
            @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._ColumnDefinition public var systemFields = StructuredQueriesCore._TableColumn<QueryValue, CKRecord?.SystemFieldsRepresentation>.for("systemFields", keyPath: \QueryValue.systemFields)
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.systemFields._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.systemFields._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.id), \(self.systemFields)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = Record
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              id: some StructuredQueriesCore.QueryExpression<Int>,
              systemFields: some StructuredQueriesCore.QueryExpression<CKRecord?.SystemFieldsRepresentation>
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: id._allColumns)
              allColumns.append(contentsOf: systemFields._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = Record
            @StructuredQueries.ColumnCheck(Int?.self)
            var id: Int?
            @StructuredQueries.ColumnCheck(CKRecord?.SystemFieldsRepresentation.self) var systemFields: CKRecord?

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
              @StructuredQueries._ColumnDefinition public var systemFields = StructuredQueriesCore._TableColumn<QueryValue, CKRecord?.SystemFieldsRepresentation>.for("systemFields", keyPath: \QueryValue.systemFields)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.systemFields._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.systemFields._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.systemFields)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                systemFields: some StructuredQueriesCore.QueryExpression<CKRecord?.SystemFieldsRepresentation>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: systemFields._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Optional<Int>._columnWidth
              columnWidth += CKRecord?.SystemFieldsRepresentation._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Int._columnWidth
            columnWidth += CKRecord?.SystemFieldsRepresentation._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "records"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            self.id = try decoder.decode(Self.columns.id)
            let systemFields = try decoder.decode(Self.columns.systemFields)
            guard let systemFields else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.systemFields = systemFields
          }
          nonisolated init(_ other: SourceTable) {
            self.id = other.id
            self.systemFields = other.systemFields
          }
        }

        nonisolated extension Record: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let id = try decoder.decode(Self.columns.id)
            let systemFields = try decoder.decode(Self.columns.systemFields)
            guard let id else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let systemFields else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.id = id
            self.systemFields = systemFields
          }
        }
        """#
      }
    }

    @Test func lazyInitializableOnOptionalColumnWarns() {
      assertMacro {
        """
        @Table
        struct Record {
          let id: Int
          @Column(lazyInitializable: true)
          var a: String?
          @Column(lazyInitializable: false)
          var b: Int?
          @Column(lazyInitializable: true)
          var c: Double
        }
        """
      } diagnostics: {
        """
        @Table
        struct Record {
          let id: Int
          @Column(lazyInitializable: true)
                  ┬──────────────────────
                  ╰─ ⚠️ Argument 'lazyInitializable' has no effect on optional column 'a'
                     ✏️ Remove 'lazyInitializable'
          var a: String?
          @Column(lazyInitializable: false)
                  ┬───────────────────────
                  ╰─ ⚠️ Argument 'lazyInitializable' has no effect on optional column 'b'
                     ✏️ Remove 'lazyInitializable'
          var b: Int?
          @Column(lazyInitializable: true)
          var c: Double
        }
        """
      } fixes: {
        """
        @Table
        struct Record {
          let id: Int
          @Column
          var a: String?
          @Column
          var b: Int?
          @Column(lazyInitializable: true)
          var c: Double
        }
        """
      } expansion: {
        #"""
        struct Record {
          @StructuredQueries.ColumnCheck(Int.self)
          let id: Int
          @StructuredQueries.ColumnCheck(String?.self)
          var a: String?
          @StructuredQueries.ColumnCheck(Int?.self)
          var b: Int?
          @StructuredQueries.ColumnCheck(Double.self)
          var c: Double

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = Record
            public typealias PrimaryKey = Int
            @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._ColumnDefinition public var a = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("a", keyPath: \QueryValue.a, default: nil)
            @StructuredQueries._ColumnDefinition public var b = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("b", keyPath: \QueryValue.b, default: nil)
            @StructuredQueries._ColumnDefinition public var c = StructuredQueriesCore._TableColumn<QueryValue, Double>.for("c", keyPath: \QueryValue.c)
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.a._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.b._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.c._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.a._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.b._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.c._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.id), \(self.a), \(self.b), \(self.c)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = Record
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              id: some StructuredQueriesCore.QueryExpression<Int>,
              a: some StructuredQueriesCore.QueryExpression<String?> = Optional<String>(queryOutput: nil),
              b: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
              c: some StructuredQueriesCore.QueryExpression<Double>
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: id._allColumns)
              allColumns.append(contentsOf: a._allColumns)
              allColumns.append(contentsOf: b._allColumns)
              allColumns.append(contentsOf: c._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = Record
            @StructuredQueries.ColumnCheck(Int?.self)
            var id: Int?
            @StructuredQueries.ColumnCheck(String?.self) var a: String?
            @StructuredQueries.ColumnCheck(Int?.self) var b: Int?
            @StructuredQueries.ColumnCheck(Double?.self) var c: Double?

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
              @StructuredQueries._ColumnDefinition public var a = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("a", keyPath: \QueryValue.a, default: nil)
              @StructuredQueries._ColumnDefinition public var b = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("b", keyPath: \QueryValue.b, default: nil)
              @StructuredQueries._ColumnDefinition public var c = StructuredQueriesCore._TableColumn<QueryValue, Double?>.for("c", keyPath: \QueryValue.c, default: nil)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.a._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.b._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.c._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.a._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.b._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.c._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.a), \(self.b), \(self.c)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                a: some StructuredQueriesCore.QueryExpression<String?> = Optional<String>(queryOutput: nil),
                b: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                c: some StructuredQueriesCore.QueryExpression<Double?> = Optional<Double>(queryOutput: nil)
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: a._allColumns)
                allColumns.append(contentsOf: b._allColumns)
                allColumns.append(contentsOf: c._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Optional<Int>._columnWidth
              columnWidth += Optional<String>._columnWidth
              columnWidth += Optional<Int>._columnWidth
              columnWidth += Optional<Double>._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Int._columnWidth
            columnWidth += Optional<String>._columnWidth
            columnWidth += Optional<Int>._columnWidth
            columnWidth += Double._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "records"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            self.id = try decoder.decode(Self.columns.id)
            self.a = try decoder.decode(Self.columns.a)
            self.b = try decoder.decode(Self.columns.b)
            self.c = try decoder.decode(Self.columns.c)
          }
          nonisolated init(_ other: SourceTable) {
            self.id = other.id
            self.a = other.a
            self.b = other.b
            self.c = other.c
          }
        }

        nonisolated extension Record: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let id = try decoder.decode(Self.columns.id)
            self.a = try decoder.decode(Self.columns.a)
            self.b = try decoder.decode(Self.columns.b)
            let c = try decoder.decode(Self.columns.c)
            guard let id else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let c else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.id = id
            self.c = c
          }
        }
        """#
      }
    }

    @Test func nonPrimaryKeyedTableWithLazyColumnGeneratesDraft() {
      assertMacro {
        """
        @Table
        struct Location {
          @Column(lazyInitializable: true)
          var latitude: Double
          @Column(lazyInitializable: true)
          var longitude: Double
          var name: String
        }
        """
      } expansion: {
        #"""
        struct Location {
          @StructuredQueries.ColumnCheck(Double.self)
          var latitude: Double
          @StructuredQueries.ColumnCheck(Double.self)
          var longitude: Double
          @StructuredQueries.ColumnCheck(String.self)
          var name: String

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
            public typealias QueryValue = Location
            @StructuredQueries._ColumnDefinition public var latitude = StructuredQueriesCore._TableColumn<QueryValue, Double>.for("latitude", keyPath: \QueryValue.latitude)
            @StructuredQueries._ColumnDefinition public var longitude = StructuredQueriesCore._TableColumn<QueryValue, Double>.for("longitude", keyPath: \QueryValue.longitude)
            @StructuredQueries._ColumnDefinition public var name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.latitude._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.longitude._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.latitude._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.longitude._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.latitude), \(self.longitude), \(self.name)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = Location
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              latitude: some StructuredQueriesCore.QueryExpression<Double>,
              longitude: some StructuredQueriesCore.QueryExpression<Double>,
              name: some StructuredQueriesCore.QueryExpression<String>
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: latitude._allColumns)
              allColumns.append(contentsOf: longitude._allColumns)
              allColumns.append(contentsOf: name._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = Location
            @StructuredQueries.ColumnCheck(Double?.self) var latitude: Double?
            @StructuredQueries.ColumnCheck(Double?.self) var longitude: Double?
            @StructuredQueries.ColumnCheck(String.self)
            var name: String

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var latitude = StructuredQueriesCore._TableColumn<QueryValue, Double?>.for("latitude", keyPath: \QueryValue.latitude, default: nil)
              @StructuredQueries._ColumnDefinition public var longitude = StructuredQueriesCore._TableColumn<QueryValue, Double?>.for("longitude", keyPath: \QueryValue.longitude, default: nil)
              @StructuredQueries._ColumnDefinition public var name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.latitude._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.longitude._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.latitude._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.longitude._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.latitude), \(self.longitude), \(self.name)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                latitude: some StructuredQueriesCore.QueryExpression<Double?> = Optional<Double>(queryOutput: nil),
                longitude: some StructuredQueriesCore.QueryExpression<Double?> = Optional<Double>(queryOutput: nil),
                name: some StructuredQueriesCore.QueryExpression<String>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: latitude._allColumns)
                allColumns.append(contentsOf: longitude._allColumns)
                allColumns.append(contentsOf: name._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Optional<Double>._columnWidth
              columnWidth += Optional<Double>._columnWidth
              columnWidth += String._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Double._columnWidth
            columnWidth += Double._columnWidth
            columnWidth += String._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "locations"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            self.latitude = try decoder.decode(Self.columns.latitude)
            self.longitude = try decoder.decode(Self.columns.longitude)
            let name = try decoder.decode(Self.columns.name)
            guard let name else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.name = name
          }
          nonisolated init(_ other: SourceTable) {
            self.latitude = other.latitude
            self.longitude = other.longitude
            self.name = other.name
          }
        }

        nonisolated extension Location: StructuredQueriesCore.Table, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let latitude = try decoder.decode(Self.columns.latitude)
            let longitude = try decoder.decode(Self.columns.longitude)
            let name = try decoder.decode(Self.columns.name)
            guard let latitude else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let longitude else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let name else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
          }
        }
        """#
      }
    }

    @Test func nonLazyInitializablePrimaryKey() {
      assertMacro {
        """
        @Table("notes_private")
        struct NotePrivate: Sendable {
          @Column(primaryKey: true, lazyInitializable: false) let noteID: Note.ID
          public var isPinned = false
        }
        """
      } expansion: {
        #"""
        struct NotePrivate: Sendable {
          @StructuredQueries.ColumnCheck(Note.ID.self) let noteID: Note.ID
          @StructuredQueries.ColumnCheck(Swift.Bool.self)
          public var isPinned = false

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = NotePrivate
            public typealias PrimaryKey = Note.ID
            @StructuredQueries._ColumnDefinition public var noteID = StructuredQueriesCore._TableColumn<QueryValue, Note.ID>.for("noteID", keyPath: \QueryValue.noteID)
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Note.ID>.for("noteID", keyPath: \QueryValue.noteID)
            @StructuredQueries._ColumnDefinition public var isPinned = StructuredQueriesCore._TableColumn<QueryValue, Swift.Bool>.for("isPinned", keyPath: \QueryValue.isPinned, default: false)
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.noteID._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.isPinned._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.noteID._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.isPinned._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.noteID), \(self.isPinned)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = NotePrivate
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              noteID: some StructuredQueriesCore.QueryExpression<Note.ID>,
              isPinned: some StructuredQueriesCore.QueryExpression<Swift.Bool> = Swift.Bool(queryOutput: false)
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: noteID._allColumns)
              allColumns.append(contentsOf: isPinned._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = NotePrivate
            @StructuredQueries.ColumnCheck(Note.ID.self) var noteID: Note.ID
            @StructuredQueries.ColumnCheck(Swift.Bool.self)
            public var isPinned = false

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var noteID = StructuredQueriesCore._TableColumn<QueryValue, Note.ID>.for("noteID", keyPath: \QueryValue.noteID)
              @StructuredQueries._ColumnDefinition public var isPinned = StructuredQueriesCore._TableColumn<QueryValue, Swift.Bool>.for("isPinned", keyPath: \QueryValue.isPinned, default: false)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.noteID._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.isPinned._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.noteID._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.isPinned._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.noteID), \(self.isPinned)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                noteID: some StructuredQueriesCore.QueryExpression<Note.ID>,
                isPinned: some StructuredQueriesCore.QueryExpression<Swift.Bool> = Swift.Bool(queryOutput: false)
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: noteID._allColumns)
                allColumns.append(contentsOf: isPinned._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Note.ID._columnWidth
              columnWidth += Swift.Bool._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Note.ID._columnWidth
            columnWidth += Swift.Bool._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "notes_private"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let noteID = try decoder.decode(Self.columns.noteID)
            let isPinned = try decoder.decode(Self.columns.isPinned)
            guard let noteID else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let isPinned else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.noteID = noteID
            self.isPinned = isPinned
          }
          nonisolated init(_ other: SourceTable) {
            self.noteID = other.noteID
            self.isPinned = other.isPinned
          }
        }

        nonisolated extension NotePrivate: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let noteID = try decoder.decode(Self.columns.noteID)
            let isPinned = try decoder.decode(Self.columns.isPinned)
            guard let noteID else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let isPinned else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.noteID = noteID
            self.isPinned = isPinned
          }
        }
        """#
      }
    }

    @Test func nonLazyInitializableImplicitPrimaryKey() {
      assertMacro {
        """
        @Table
        struct Note {
          @Column(lazyInitializable: false)
          let id: Int
          var title = ""
        }
        """
      } expansion: {
        #"""
        struct Note {
          @StructuredQueries.ColumnCheck(Int.self)
          let id: Int
          @StructuredQueries.ColumnCheck(Swift.String.self)
          var title = ""

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = Note
            public typealias PrimaryKey = Int
            @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
            @StructuredQueries._ColumnDefinition public var title = StructuredQueriesCore._TableColumn<QueryValue, Swift.String>.for("title", keyPath: \QueryValue.title, default: "")
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.title._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.title._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.id), \(self.title)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = Note
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              id: some StructuredQueriesCore.QueryExpression<Int>,
              title: some StructuredQueriesCore.QueryExpression<Swift.String> = Swift.String(queryOutput: "")
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: id._allColumns)
              allColumns.append(contentsOf: title._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = Note
            @StructuredQueries.ColumnCheck(Int.self) var id: Int
            @StructuredQueries.ColumnCheck(Swift.String.self)
            var title = ""

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._ColumnDefinition public var title = StructuredQueriesCore._TableColumn<QueryValue, Swift.String>.for("title", keyPath: \QueryValue.title, default: "")
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.title._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.title._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.title)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                title: some StructuredQueriesCore.QueryExpression<Swift.String> = Swift.String(queryOutput: "")
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: title._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += Swift.String._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Int._columnWidth
            columnWidth += Swift.String._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "notes"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let id = try decoder.decode(Self.columns.id)
            let title = try decoder.decode(Self.columns.title)
            guard let id else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let title else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.id = id
            self.title = title
          }
          nonisolated init(_ other: SourceTable) {
            self.id = other.id
            self.title = other.title
          }
        }

        nonisolated extension Note: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let id = try decoder.decode(Self.columns.id)
            let title = try decoder.decode(Self.columns.title)
            guard let id else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let title else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.id = id
            self.title = title
          }
        }
        """#
      }
    }

    @Test func nonLazyInitializablePrimaryKeyWithRepresentation() {
      assertMacro {
        """
        @Table
        struct Event {
          @Column(primaryKey: true, as: Date.ISO8601Representation.self, lazyInitializable: false)
          let timestamp: Date
          var title = ""
        }
        """
      } expansion: {
        #"""
        struct Event {
          @StructuredQueries.ColumnCheck(Date.ISO8601Representation.self)
          let timestamp: Date
          @StructuredQueries.ColumnCheck(Swift.String.self)
          var title = ""

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = Event
            public typealias PrimaryKey = Date.ISO8601Representation
            @StructuredQueries._ColumnDefinition public var timestamp = StructuredQueriesCore._TableColumn<QueryValue, Date.ISO8601Representation>.for("timestamp", keyPath: \QueryValue.timestamp)
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Date.ISO8601Representation>.for("timestamp", keyPath: \QueryValue.timestamp)
            @StructuredQueries._ColumnDefinition public var title = StructuredQueriesCore._TableColumn<QueryValue, Swift.String>.for("title", keyPath: \QueryValue.title, default: "")
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.timestamp._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.title._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.timestamp._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.title._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.timestamp), \(self.title)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = Event
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              timestamp: some StructuredQueriesCore.QueryExpression<Date.ISO8601Representation>,
              title: some StructuredQueriesCore.QueryExpression<Swift.String> = Swift.String(queryOutput: "")
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: timestamp._allColumns)
              allColumns.append(contentsOf: title._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = Event
            @StructuredQueries.ColumnCheck(Date.ISO8601Representation.self) var timestamp: Date
            @StructuredQueries.ColumnCheck(Swift.String.self)
            var title = ""

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var timestamp = StructuredQueriesCore._TableColumn<QueryValue, Date.ISO8601Representation>.for("timestamp", keyPath: \QueryValue.timestamp)
              @StructuredQueries._ColumnDefinition public var title = StructuredQueriesCore._TableColumn<QueryValue, Swift.String>.for("title", keyPath: \QueryValue.title, default: "")
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.timestamp._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.title._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.timestamp._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.title._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.timestamp), \(self.title)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                timestamp: some StructuredQueriesCore.QueryExpression<Date.ISO8601Representation>,
                title: some StructuredQueriesCore.QueryExpression<Swift.String> = Swift.String(queryOutput: "")
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: timestamp._allColumns)
                allColumns.append(contentsOf: title._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Date.ISO8601Representation._columnWidth
              columnWidth += Swift.String._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Date.ISO8601Representation._columnWidth
            columnWidth += Swift.String._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "events"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let timestamp = try decoder.decode(Self.columns.timestamp)
            let title = try decoder.decode(Self.columns.title)
            guard let timestamp else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let title else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.timestamp = timestamp
            self.title = title
          }
          nonisolated init(_ other: SourceTable) {
            self.timestamp = other.timestamp
            self.title = other.title
          }
        }

        nonisolated extension Event: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let timestamp = try decoder.decode(Self.columns.timestamp)
            let title = try decoder.decode(Self.columns.title)
            guard let timestamp else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let title else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.timestamp = timestamp
            self.title = title
          }
        }
        """#
      }
    }

    @Test func nonLazyInitializablePrimaryKeyWithDefaultValue() {
      assertMacro {
        """
        @Table
        struct Item {
          @Column(primaryKey: true, lazyInitializable: false)
          var id: UUID = UUID()
          var title = ""
        }
        """
      } expansion: {
        #"""
        struct Item {
          @StructuredQueries.ColumnCheck(UUID.self)
          var id: UUID = UUID()
          @StructuredQueries.ColumnCheck(Swift.String.self)
          var title = ""

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = Item
            public typealias PrimaryKey = UUID
            @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, UUID>.for("id", keyPath: \QueryValue.id, default: UUID())
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, UUID>.for("id", keyPath: \QueryValue.id, default: UUID())
            @StructuredQueries._ColumnDefinition public var title = StructuredQueriesCore._TableColumn<QueryValue, Swift.String>.for("title", keyPath: \QueryValue.title, default: "")
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.title._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.title._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.id), \(self.title)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = Item
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              id: some StructuredQueriesCore.QueryExpression<UUID> = UUID(queryOutput: UUID()),
              title: some StructuredQueriesCore.QueryExpression<Swift.String> = Swift.String(queryOutput: "")
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: id._allColumns)
              allColumns.append(contentsOf: title._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = Item
            @StructuredQueries.ColumnCheck(UUID.self) var id: UUID = UUID()
            @StructuredQueries.ColumnCheck(Swift.String.self)
            var title = ""

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, UUID>.for("id", keyPath: \QueryValue.id, default: UUID())
              @StructuredQueries._ColumnDefinition public var title = StructuredQueriesCore._TableColumn<QueryValue, Swift.String>.for("title", keyPath: \QueryValue.title, default: "")
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.title._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.title._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.title)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<UUID> = UUID(queryOutput: UUID()),
                title: some StructuredQueriesCore.QueryExpression<Swift.String> = Swift.String(queryOutput: "")
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: title._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += UUID._columnWidth
              columnWidth += Swift.String._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += UUID._columnWidth
            columnWidth += Swift.String._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "items"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let id = try decoder.decode(Self.columns.id)
            let title = try decoder.decode(Self.columns.title)
            guard let id else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let title else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.id = id
            self.title = title
          }
          nonisolated init(_ other: SourceTable) {
            self.id = other.id
            self.title = other.title
          }
        }

        nonisolated extension Item: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let id = try decoder.decode(Self.columns.id)
            let title = try decoder.decode(Self.columns.title)
            guard let id else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let title else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.id = id
            self.title = title
          }
        }
        """#
      }
    }

    @Test func lazyInitializablePrimaryKeyTrue() {
      assertMacro {
        """
        @Table("notes_private")
        struct NotePrivate: Sendable {
          @Column(primaryKey: true, lazyInitializable: true) let noteID: Note.ID
          public var isPinned = false
        }
        """
      } expansion: {
        #"""
        struct NotePrivate: Sendable {
          @StructuredQueries.ColumnCheck(Note.ID.self) let noteID: Note.ID
          @StructuredQueries.ColumnCheck(Swift.Bool.self)
          public var isPinned = false

          public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
            public typealias QueryValue = NotePrivate
            public typealias PrimaryKey = Note.ID
            @StructuredQueries._ColumnDefinition public var noteID = StructuredQueriesCore._TableColumn<QueryValue, Note.ID>.for("noteID", keyPath: \QueryValue.noteID)
            @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Note.ID>.for("noteID", keyPath: \QueryValue.noteID)
            @StructuredQueries._ColumnDefinition public var isPinned = StructuredQueriesCore._TableColumn<QueryValue, Swift.Bool>.for("isPinned", keyPath: \QueryValue.isPinned, default: false)
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
              var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
              allColumns.append(contentsOf: QueryValue.columns.noteID._allColumns)
              allColumns.append(contentsOf: QueryValue.columns.isPinned._allColumns)
              return allColumns
            }
            #if compiler(>=6.4)
            @_optimize(none)
            #endif
            public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
              var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
              writableColumns.append(contentsOf: QueryValue.columns.noteID._writableColumns)
              writableColumns.append(contentsOf: QueryValue.columns.isPinned._writableColumns)
              return writableColumns
            }
            public var queryFragment: QueryFragment {
              "\(self.noteID), \(self.isPinned)"
            }
          }

          public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
            public typealias QueryValue = NotePrivate
            public let allColumns: [any StructuredQueriesCore.QueryExpression]
            public init(
              noteID: some StructuredQueriesCore.QueryExpression<Note.ID>,
              isPinned: some StructuredQueriesCore.QueryExpression<Swift.Bool> = Swift.Bool(queryOutput: false)
            ) {
              var allColumns: [any StructuredQueriesCore.QueryExpression] = []
              allColumns.append(contentsOf: noteID._allColumns)
              allColumns.append(contentsOf: isPinned._allColumns)
              self.allColumns = allColumns
            }
          }
          struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
            public typealias SourceTable = NotePrivate
            @StructuredQueries.ColumnCheck(Note.ID?.self) var noteID: Note.ID?
            @StructuredQueries.ColumnCheck(Swift.Bool.self)
            public var isPinned = false

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
              public typealias QueryValue = Draft
              @StructuredQueries._ColumnDefinition public var noteID = StructuredQueriesCore._TableColumn<QueryValue, Note.ID?>.for("noteID", keyPath: \QueryValue.noteID, default: nil)
              @StructuredQueries._ColumnDefinition public var isPinned = StructuredQueriesCore._TableColumn<QueryValue, Swift.Bool>.for("isPinned", keyPath: \QueryValue.isPinned, default: false)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.noteID._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.isPinned._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.noteID._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.isPinned._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.noteID), \(self.isPinned)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Draft
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                noteID: some StructuredQueriesCore.QueryExpression<Note.ID?> = Optional<Note.ID>(queryOutput: nil),
                isPinned: some StructuredQueriesCore.QueryExpression<Swift.Bool> = Swift.Bool(queryOutput: false)
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: noteID._allColumns)
                allColumns.append(contentsOf: isPinned._allColumns)
                self.allColumns = allColumns
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Optional<Note.ID>._columnWidth
              columnWidth += Swift.Bool._columnWidth
              return columnWidth
            }
          }

          public typealias QueryValue = Self

          public typealias From = Swift.Never

          public nonisolated static var columns: TableColumns {
            TableColumns()
          }

          public nonisolated static var _columnWidth: Swift.Int {
            var columnWidth = 0
            columnWidth += Note.ID._columnWidth
            columnWidth += Swift.Bool._columnWidth
            return columnWidth
          }

          public nonisolated static var tableName: Swift.String {
            "notes_private"
          }
        }

        nonisolated extension Draft {
          nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            self.noteID = try decoder.decode(Self.columns.noteID)
            let isPinned = try decoder.decode(Self.columns.isPinned)
            guard let isPinned else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.isPinned = isPinned
          }
          nonisolated init(_ other: SourceTable) {
            self.noteID = other.noteID
            self.isPinned = other.isPinned
          }
        }

        nonisolated extension NotePrivate: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
          public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
            let noteID = try decoder.decode(Self.columns.noteID)
            let isPinned = try decoder.decode(Self.columns.isPinned)
            guard let noteID else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            guard let isPinned else {
              throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
            }
            self.noteID = noteID
            self.isPinned = isPinned
          }
        }
        """#
      }
    }

    #if LazyInitializableByDefault
      @Test func lazyInitializableHint() {
        assertMacro([
          "Table": TableMacro.self,
          "_Draft": TableMacro.self,
        ]) {
          """
          @Table
          struct Place {
            let id: Int
            var latitude: Double
            var name = ""
            var note: String?
          }
          """
        } expansion: {
          #"""
          struct Place {
            @Column("id", primaryKey: true) @StructuredQueries.ColumnCheck(Int.self)
            let id: Int
            @Column("latitude", lazyInitializable: true) @StructuredQueries.ColumnCheck(Double.self)
            var latitude: Double
            @Column("name") @StructuredQueries.ColumnCheck(Swift.String.self)
            var name = ""
            @Column("note") @StructuredQueries.ColumnCheck(String?.self)
            var note: String?

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = Place
              public typealias PrimaryKey = Int
              public let id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              public let latitude = StructuredQueriesCore._TableColumn<QueryValue, Double>.for("latitude", keyPath: \QueryValue.latitude)
              public let name = StructuredQueriesCore._TableColumn<QueryValue, Swift.String>.for("name", keyPath: \QueryValue.name, default: "")
              public let note = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("note", keyPath: \QueryValue.note, default: nil)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.latitude._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.note._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.latitude._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.note._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.latitude), \(self.name), \(self.note)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Place
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                latitude: some StructuredQueriesCore.QueryExpression<Double>,
                name: some StructuredQueriesCore.QueryExpression<Swift.String> = Swift.String(queryOutput: ""),
                note: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: nil)
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: latitude._allColumns)
                allColumns.append(contentsOf: name._allColumns)
                allColumns.append(contentsOf: note._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = Place
              @Column("id", primaryKey: true) @StructuredQueries.ColumnCheck(Int?.self)
              var id: Int?
              @Column("latitude") @StructuredQueries.ColumnCheck(Double?.self)
              var latitude: Double?
              @Column("name") @StructuredQueries.ColumnCheck(Swift.String.self)
              var name = ""
              @Column("note") @StructuredQueries.ColumnCheck(String?.self)
              var note: String?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                public let id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                public let latitude = StructuredQueriesCore._TableColumn<QueryValue, Double?>.for("latitude", keyPath: \QueryValue.latitude, default: nil)
                public let name = StructuredQueriesCore._TableColumn<QueryValue, Swift.String>.for("name", keyPath: \QueryValue.name, default: "")
                public let note = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("note", keyPath: \QueryValue.note, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.latitude._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.note._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.latitude._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.note._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.latitude), \(self.name), \(self.note)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Int?(queryOutput: nil),
                  latitude: some StructuredQueriesCore.QueryExpression<Double?> = Double?(queryOutput: nil),
                  name: some StructuredQueriesCore.QueryExpression<Swift.String> = Swift.String(queryOutput: ""),
                  note: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: latitude._allColumns)
                  allColumns.append(contentsOf: name._allColumns)
                  allColumns.append(contentsOf: note._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Int?._columnWidth
                columnWidth += Double?._columnWidth
                columnWidth += Swift.String._columnWidth
                columnWidth += String?._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += Double._columnWidth
              columnWidth += Swift.String._columnWidth
              columnWidth += String?._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "places"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              self.latitude = try decoder.decode(Self.columns.latitude)
              let name = try decoder.decode(Self.columns.name)
              self.note = try decoder.decode(Self.columns.note)
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.name = name
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.latitude = other.latitude
              self.name = other.name
              self.note = other.note
            }
          }

          nonisolated extension Place: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let latitude = try decoder.decode(Self.columns.latitude)
              let name = try decoder.decode(Self.columns.name)
              self.note = try decoder.decode(Self.columns.note)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let latitude else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.latitude = latitude
              self.name = name
            }
          }
          """#
        }
      }

      @Test func doesNotDoubleOptionalizeOptionalColumns() {
        assertMacro {
          """
          @Table
          struct Item {
            let id: Int
            var quantity: Int
            var note: String?
          }
          """
        } expansion: {
          #"""
          struct Item {
            @StructuredQueries.ColumnCheck(Int.self)
            let id: Int
            @StructuredQueries.ColumnCheck(Int.self)
            var quantity: Int
            @StructuredQueries.ColumnCheck(String?.self)
            var note: String?

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = Item
              public typealias PrimaryKey = Int
              public let id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              public let quantity = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("quantity", keyPath: \QueryValue.quantity)
              public let note = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("note", keyPath: \QueryValue.note, default: nil)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.quantity._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.note._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.quantity._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.note._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.quantity), \(self.note)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Item
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                quantity: some StructuredQueriesCore.QueryExpression<Int>,
                note: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: nil)
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: quantity._allColumns)
                allColumns.append(contentsOf: note._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = Item
              @StructuredQueries.ColumnCheck(Int?.self)
              var id: Int?
              @StructuredQueries.ColumnCheck(Int?.self)
              var quantity: Int?
              @StructuredQueries.ColumnCheck(String?.self)
              var note: String?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                public let id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                public let quantity = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("quantity", keyPath: \QueryValue.quantity, default: nil)
                public let note = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("note", keyPath: \QueryValue.note, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.quantity._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.note._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.quantity._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.note._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.quantity), \(self.note)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Int?(queryOutput: nil),
                  quantity: some StructuredQueriesCore.QueryExpression<Int?> = Int?(queryOutput: nil),
                  note: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: quantity._allColumns)
                  allColumns.append(contentsOf: note._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Int?._columnWidth
                columnWidth += Int?._columnWidth
                columnWidth += String?._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += Int._columnWidth
              columnWidth += String?._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "items"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              self.quantity = try decoder.decode(Self.columns.quantity)
              self.note = try decoder.decode(Self.columns.note)
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.quantity = other.quantity
              self.note = other.note
            }
          }

          nonisolated extension Item: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let quantity = try decoder.decode(Self.columns.quantity)
              self.note = try decoder.decode(Self.columns.note)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let quantity else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.quantity = quantity
            }
          }
          """#
        }
      }

      @Test func comment() {
        assertMacro {
          """
          @Table
          struct User {
            /// The user's identifier.
            let id: /* TODO: UUID */Int // Primary key
            /// The user's email.
            var email: String? = ""  // TODO: Should this be non-optional?
            /// The user's age.
            var age: Int
          }
          """
        } expansion: {
          #"""
          struct User {
            @StructuredQueries.ColumnCheck(Int.self)
            /// The user's identifier.
            let id: /* TODO: UUID */Int // Primary key
            @StructuredQueries.ColumnCheck(String?.self)
            /// The user's email.
            var email: String? = ""  // TODO: Should this be non-optional?
            @StructuredQueries.ColumnCheck(Int.self)
            /// The user's age.
            var age: Int

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = User
              public typealias PrimaryKey = Int
              public let id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              public let email = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("email", keyPath: \QueryValue.email, default: "")
              public let age = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("age", keyPath: \QueryValue.age)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.email._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.age._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.email._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.age._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.email), \(self.age)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = User
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                email: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: ""),
                age: some StructuredQueriesCore.QueryExpression<Int>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: email._allColumns)
                allColumns.append(contentsOf: age._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = User
              @StructuredQueries.ColumnCheck(Int?.self)
              var id: /* TODO: UUID */ Int? // Primary key
              @StructuredQueries.ColumnCheck(String?.self)
              var email: String? = ""
              @StructuredQueries.ColumnCheck(Int?.self)
              var age: Int?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                public let id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                public let email = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("email", keyPath: \QueryValue.email, default: "")
                public let age = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("age", keyPath: \QueryValue.age, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.email._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.age._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.email._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.age._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.email), \(self.age)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Int?(queryOutput: nil),
                  email: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: ""),
                  age: some StructuredQueriesCore.QueryExpression<Int?> = Int?(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: email._allColumns)
                  allColumns.append(contentsOf: age._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Int?._columnWidth
                columnWidth += String?._columnWidth
                columnWidth += Int?._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += String?._columnWidth
              columnWidth += Int._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "users"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              self.email = try decoder.decode(Self.columns.email)
              self.age = try decoder.decode(Self.columns.age)
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.email = other.email
              self.age = other.age
            }
          }

          nonisolated extension User: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              self.email = try decoder.decode(Self.columns.email)
              let age = try decoder.decode(Self.columns.age)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let age else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.age = age
            }
          }
          """#
        }
      }

      @Test func columnGeneratedPrimaryKeyedTable() throws {
        assertMacro {
          """
          @Table struct User {
            let id: Int
            var name: String
            @Column(generated: .stored)
            let generated: Int
          }
          """
        } expansion: {
          #"""
          struct User {
            @StructuredQueries.ColumnCheck(Int.self)
            let id: Int
            @StructuredQueries.ColumnCheck(String.self)
            var name: String
            @StructuredQueries.ColumnCheck(Int.self)
            let generated: Int

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = User
              public typealias PrimaryKey = Int
              public let id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              public let name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
              public let generated = StructuredQueriesCore.GeneratedColumn<QueryValue, Int>("generated", keyPath: \QueryValue.generated)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.generated._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.name), \(self.generated)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = User
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                name: some StructuredQueriesCore.QueryExpression<String>,
                generated: some StructuredQueriesCore.QueryExpression<Int>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: name._allColumns)
                allColumns.append(contentsOf: generated._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = User
              @StructuredQueries.ColumnCheck(Int?.self)
              var id: Int?
              @StructuredQueries.ColumnCheck(String?.self)
              var name: String?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                public let id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                public let name = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("name", keyPath: \QueryValue.name, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.name)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Int?(queryOutput: nil),
                  name: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: name._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Int?._columnWidth
                columnWidth += String?._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += String._columnWidth
              columnWidth += Int._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "users"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              self.name = try decoder.decode(Self.columns.name)
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.name = other.name
            }
          }

          nonisolated extension User: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let name = try decoder.decode(Self.columns.name)
              let generated = try decoder.decode(Self.columns.generated)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let generated else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.name = name
              self.generated = generated
            }
          }
          """#
        }
      }

      @Test func ephemeralFieldPrimaryKeyedTable() {
        assertMacro {
          """
          @Table struct SyncUp {
            let id: Int
            var name: String
            @Ephemeral
            var computed: Int
          }
          """
        } expansion: {
          #"""
          struct SyncUp {
            @StructuredQueries.ColumnCheck(Int.self)
            let id: Int
            @StructuredQueries.ColumnCheck(String.self)
            var name: String
            var computed: Int

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = SyncUp
              public typealias PrimaryKey = Int
              public let id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              public let name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.name)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = SyncUp
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                name: some StructuredQueriesCore.QueryExpression<String>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: name._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = SyncUp
              @StructuredQueries.ColumnCheck(Int?.self)
              var id: Int?
              @StructuredQueries.ColumnCheck(String?.self)
              var name: String?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                public let id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                public let name = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("name", keyPath: \QueryValue.name, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.name)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Int?(queryOutput: nil),
                  name: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: name._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Int?._columnWidth
                columnWidth += String?._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += String._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "syncUps"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              self.name = try decoder.decode(Self.columns.name)
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.name = other.name
            }
          }

          nonisolated extension SyncUp: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let name = try decoder.decode(Self.columns.name)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.name = name
            }
          }
          """#
        }
      }

      @Test func willSet() {
        assertMacro {
          """
          @Table
          struct Foo {
            var id: Int {
              willSet { print(newValue) }
            }
            var name: String {
              willSet { print(newValue) }
            }
          }
          """
        } expansion: {
          #"""
          struct Foo {
            @StructuredQueries.ColumnCheck(Int.self)
            var id: Int {
              willSet { print(newValue) }
            }
            @StructuredQueries.ColumnCheck(String.self)
            var name: String {
              willSet { print(newValue) }
            }

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = Foo
              public typealias PrimaryKey = Int
              public let id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              public let name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.name)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Foo
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                name: some StructuredQueriesCore.QueryExpression<String>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: name._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = Foo
              @StructuredQueries.ColumnCheck(Int?.self)
              var id: Int?
              @StructuredQueries.ColumnCheck(String?.self)
              var name: String?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                public let id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                public let name = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("name", keyPath: \QueryValue.name, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.name)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Int?(queryOutput: nil),
                  name: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: name._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Int?._columnWidth
                columnWidth += String?._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += String._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "foos"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              self.name = try decoder.decode(Self.columns.name)
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.name = other.name
            }
          }

          nonisolated extension Foo: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let name = try decoder.decode(Self.columns.name)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.name = name
            }
          }
          """#
        }
      }

      @Test func customPrimaryKey() {
        assertMacro {
          """
          @Table
          private struct ReminderWithList {
            @Column(primaryKey: true)
            let reminderID: Reminder.ID
            let reminderTitle: String
            let remindersListTitle: String
          }
          """
        } expansion: {
          #"""
          private struct ReminderWithList {
            @StructuredQueries.ColumnCheck(Reminder.ID.self)
            let reminderID: Reminder.ID
            @StructuredQueries.ColumnCheck(String.self)
            let reminderTitle: String
            @StructuredQueries.ColumnCheck(String.self)
            let remindersListTitle: String

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = ReminderWithList
              public typealias PrimaryKey = Reminder.ID
              public let reminderID = StructuredQueriesCore._TableColumn<QueryValue, Reminder.ID>.for("reminderID", keyPath: \QueryValue.reminderID)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Reminder.ID>.for("reminderID", keyPath: \QueryValue.reminderID)
              public let reminderTitle = StructuredQueriesCore._TableColumn<QueryValue, String>.for("reminderTitle", keyPath: \QueryValue.reminderTitle)
              public let remindersListTitle = StructuredQueriesCore._TableColumn<QueryValue, String>.for("remindersListTitle", keyPath: \QueryValue.remindersListTitle)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.reminderID._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.reminderTitle._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.remindersListTitle._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.reminderID._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.reminderTitle._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.remindersListTitle._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.reminderID), \(self.reminderTitle), \(self.remindersListTitle)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = ReminderWithList
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                reminderID: some StructuredQueriesCore.QueryExpression<Reminder.ID>,
                reminderTitle: some StructuredQueriesCore.QueryExpression<String>,
                remindersListTitle: some StructuredQueriesCore.QueryExpression<String>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: reminderID._allColumns)
                allColumns.append(contentsOf: reminderTitle._allColumns)
                allColumns.append(contentsOf: remindersListTitle._allColumns)
                self.allColumns = allColumns
              }
            }
            fileprivate struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = ReminderWithList
              @StructuredQueries.ColumnCheck(Reminder.ID?.self) var reminderID: Reminder.ID?
              @StructuredQueries.ColumnCheck(String?.self)
              var reminderTitle: String?
              @StructuredQueries.ColumnCheck(String?.self)
              var remindersListTitle: String?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                public let reminderID = StructuredQueriesCore._TableColumn<QueryValue, Reminder.ID?>.for("reminderID", keyPath: \QueryValue.reminderID, default: nil)
                public let reminderTitle = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("reminderTitle", keyPath: \QueryValue.reminderTitle, default: nil)
                public let remindersListTitle = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("remindersListTitle", keyPath: \QueryValue.remindersListTitle, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.reminderID._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.reminderTitle._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.remindersListTitle._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.reminderID._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.reminderTitle._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.remindersListTitle._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.reminderID), \(self.reminderTitle), \(self.remindersListTitle)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  reminderID: some StructuredQueriesCore.QueryExpression<Reminder.ID?> = Reminder.ID?(queryOutput: nil),
                  reminderTitle: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: nil),
                  remindersListTitle: some StructuredQueriesCore.QueryExpression<String?> = String?(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: reminderID._allColumns)
                  allColumns.append(contentsOf: reminderTitle._allColumns)
                  allColumns.append(contentsOf: remindersListTitle._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Reminder.ID?._columnWidth
                columnWidth += String?._columnWidth
                columnWidth += String?._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Reminder.ID._columnWidth
              columnWidth += String._columnWidth
              columnWidth += String._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "reminderWithLists"
            }
          }

          nonisolated extension Draft {
            fileprivate nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.reminderID = try decoder.decode(Self.columns.reminderID)
              self.reminderTitle = try decoder.decode(Self.columns.reminderTitle)
              self.remindersListTitle = try decoder.decode(Self.columns.remindersListTitle)
            }
            fileprivate nonisolated init(_ other: SourceTable) {
              self.reminderID = other.reminderID
              self.reminderTitle = other.reminderTitle
              self.remindersListTitle = other.remindersListTitle
            }
          }

          nonisolated extension ReminderWithList: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let reminderID = try decoder.decode(Self.columns.reminderID)
              let reminderTitle = try decoder.decode(Self.columns.reminderTitle)
              let remindersListTitle = try decoder.decode(Self.columns.remindersListTitle)
              guard let reminderID else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let reminderTitle else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let remindersListTitle else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.reminderID = reminderID
              self.reminderTitle = reminderTitle
              self.remindersListTitle = remindersListTitle
            }
          }
          """#
        }
      }

      @Test func composite() {
        assertMacro {
          """
          @Table
          private struct Metadata: Identifiable {
            let id: MetadataID
            var userModificationDate: Date
          }
          """
        } expansion: {
          #"""
          private struct Metadata: Identifiable {
            @StructuredQueries.ColumnCheck(MetadataID.self)
            let id: MetadataID
            @StructuredQueries.ColumnCheck(Date.self)
            var userModificationDate: Date

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = Metadata
              public typealias PrimaryKey = MetadataID
              public let id = StructuredQueriesCore._TableColumn<QueryValue, MetadataID>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, MetadataID>.for("id", keyPath: \QueryValue.id)
              public let userModificationDate = StructuredQueriesCore._TableColumn<QueryValue, Date>.for("userModificationDate", keyPath: \QueryValue.userModificationDate)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.userModificationDate._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.userModificationDate._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.userModificationDate)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Metadata
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<MetadataID>,
                userModificationDate: some StructuredQueriesCore.QueryExpression<Date>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: userModificationDate._allColumns)
                self.allColumns = allColumns
              }
            }
            fileprivate struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = Metadata
              @StructuredQueries.ColumnCheck(MetadataID?.self)
              var id: MetadataID?
              @StructuredQueries.ColumnCheck(Date?.self)
              var userModificationDate: Date?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                public let id = StructuredQueriesCore._TableColumn<QueryValue, MetadataID?>.for("id", keyPath: \QueryValue.id, default: nil)
                public let userModificationDate = StructuredQueriesCore._TableColumn<QueryValue, Date?>.for("userModificationDate", keyPath: \QueryValue.userModificationDate, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.userModificationDate._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.userModificationDate._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.userModificationDate)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<MetadataID?> = MetadataID?(queryOutput: nil),
                  userModificationDate: some StructuredQueriesCore.QueryExpression<Date?> = Date?(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: userModificationDate._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += MetadataID?._columnWidth
                columnWidth += Date?._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += MetadataID._columnWidth
              columnWidth += Date._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "metadatas"
            }
          }

          nonisolated extension Draft {
            fileprivate nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              self.userModificationDate = try decoder.decode(Self.columns.userModificationDate)
            }
            fileprivate nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.userModificationDate = other.userModificationDate
            }
          }

          nonisolated extension Metadata: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let userModificationDate = try decoder.decode(Self.columns.userModificationDate)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let userModificationDate else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.userModificationDate = userModificationDate
            }
          }
          """#
        }
      }
      @Test func nested() {
        assertMacro {
          """
          @Table
          private struct Row {
            let id: UUID
            @Columns
            var timestamps: Timestamps
          }
          """
        } expansion: {
          #"""
          private struct Row {
            @StructuredQueries.ColumnCheck(UUID.self)
            let id: UUID
            @StructuredQueries.ColumnCheck(Timestamps.self)
            var timestamps: Timestamps

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = Row
              public typealias PrimaryKey = UUID
              public let id = StructuredQueriesCore._TableColumn<QueryValue, UUID>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, UUID>.for("id", keyPath: \QueryValue.id)
              public let timestamps = StructuredQueriesCore._TableColumn<QueryValue, Timestamps>.for("timestamps", keyPath: \QueryValue.timestamps)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.timestamps._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.timestamps._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.timestamps)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Row
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<UUID>,
                timestamps: some StructuredQueriesCore.QueryExpression<Timestamps>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: timestamps._allColumns)
                self.allColumns = allColumns
              }
            }
            fileprivate struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = Row
              @StructuredQueries.ColumnCheck(UUID?.self)
              var id: UUID?
              @StructuredQueries.ColumnCheck(Timestamps?.self) var timestamps: Timestamps?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                public let id = StructuredQueriesCore._TableColumn<QueryValue, UUID?>.for("id", keyPath: \QueryValue.id, default: nil)
                public let timestamps = StructuredQueriesCore._TableColumn<QueryValue, Timestamps?>.for("timestamps", keyPath: \QueryValue.timestamps, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.timestamps._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.timestamps._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.timestamps)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<UUID?> = UUID?(queryOutput: nil),
                  timestamps: some StructuredQueriesCore.QueryExpression<Timestamps?> = Timestamps?(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: timestamps._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += UUID?._columnWidth
                columnWidth += Timestamps?._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += UUID._columnWidth
              columnWidth += Timestamps._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "rows"
            }
          }

          nonisolated extension Draft {
            fileprivate nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              self.timestamps = try decoder.decode(Self.columns.timestamps)
            }
            fileprivate nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.timestamps = other.timestamps
            }
          }

          nonisolated extension Row: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let timestamps = try decoder.decode(Self.columns.timestamps)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let timestamps else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.timestamps = timestamps
            }
          }
          """#
        }
      }
    #else
      @Test func lazyInitializableHint() {
        assertMacro([
          "Table": TableMacro.self,
          "_Draft": TableMacro.self,
        ]) {
          """
          @Table
          struct Place {
            let id: Int
            var latitude: Double
            var name = ""
            var note: String?
          }
          """
        } expansion: {
          #"""
          struct Place {
            @Column("id", primaryKey: true) @StructuredQueries.ColumnCheck(Int.self)
            let id: Int
            @Column("latitude") @StructuredQueries.ColumnCheck(Double.self)
            var latitude: Double
            @Column("name") @StructuredQueries.ColumnCheck(Swift.String.self)
            var name = ""
            @Column("note") @StructuredQueries.ColumnCheck(String?.self)
            var note: String?

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = Place
              public typealias PrimaryKey = Int
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._ColumnDefinition public var latitude = StructuredQueriesCore._TableColumn<QueryValue, Double>.for("latitude", keyPath: \QueryValue.latitude)
              @StructuredQueries._ColumnDefinition public var name = StructuredQueriesCore._TableColumn<QueryValue, Swift.String>.for("name", keyPath: \QueryValue.name, default: "")
              @StructuredQueries._ColumnDefinition public var note = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("note", keyPath: \QueryValue.note, default: nil)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.latitude._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.note._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.latitude._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.note._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.latitude), \(self.name), \(self.note)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Place
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                latitude: some StructuredQueriesCore.QueryExpression<Double>,
                name: some StructuredQueriesCore.QueryExpression<Swift.String> = Swift.String(queryOutput: ""),
                note: some StructuredQueriesCore.QueryExpression<String?> = Optional<String>(queryOutput: nil)
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: latitude._allColumns)
                allColumns.append(contentsOf: name._allColumns)
                allColumns.append(contentsOf: note._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = Place
              @Column("id", primaryKey: true) @StructuredQueries.ColumnCheck(Int?.self)
              var id: Int?
              @Column("latitude") @StructuredQueries.ColumnCheck(Double.self)
              var latitude: Double
              @Column("name") @StructuredQueries.ColumnCheck(Swift.String.self)
              var name = ""
              @Column("note") @StructuredQueries.ColumnCheck(String?.self)
              var note: String?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                @StructuredQueries._ColumnDefinition public var latitude = StructuredQueriesCore._TableColumn<QueryValue, Double>.for("latitude", keyPath: \QueryValue.latitude)
                @StructuredQueries._ColumnDefinition public var name = StructuredQueriesCore._TableColumn<QueryValue, Swift.String>.for("name", keyPath: \QueryValue.name, default: "")
                @StructuredQueries._ColumnDefinition public var note = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("note", keyPath: \QueryValue.note, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.latitude._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.note._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.latitude._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.note._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.latitude), \(self.name), \(self.note)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                  latitude: some StructuredQueriesCore.QueryExpression<Double>,
                  name: some StructuredQueriesCore.QueryExpression<Swift.String> = Swift.String(queryOutput: ""),
                  note: some StructuredQueriesCore.QueryExpression<String?> = Optional<String>(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: latitude._allColumns)
                  allColumns.append(contentsOf: name._allColumns)
                  allColumns.append(contentsOf: note._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Optional<Int>._columnWidth
                columnWidth += Double._columnWidth
                columnWidth += Swift.String._columnWidth
                columnWidth += Optional<String>._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += Double._columnWidth
              columnWidth += Swift.String._columnWidth
              columnWidth += Optional<String>._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "places"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              let latitude = try decoder.decode(Self.columns.latitude)
              let name = try decoder.decode(Self.columns.name)
              self.note = try decoder.decode(Self.columns.note)
              guard let latitude else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.latitude = latitude
              self.name = name
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.latitude = other.latitude
              self.name = other.name
              self.note = other.note
            }
          }

          nonisolated extension Place: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let latitude = try decoder.decode(Self.columns.latitude)
              let name = try decoder.decode(Self.columns.name)
              self.note = try decoder.decode(Self.columns.note)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let latitude else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.latitude = latitude
              self.name = name
            }
          }
          """#
        }
      }

      @Test func doesNotDoubleOptionalizeOptionalColumns() {
        assertMacro {
          """
          @Table
          struct Item {
            let id: Int
            var quantity: Int
            var note: String?
          }
          """
        } expansion: {
          #"""
          struct Item {
            @StructuredQueries.ColumnCheck(Int.self)
            let id: Int
            @StructuredQueries.ColumnCheck(Int.self)
            var quantity: Int
            @StructuredQueries.ColumnCheck(String?.self)
            var note: String?

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = Item
              public typealias PrimaryKey = Int
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._ColumnDefinition public var quantity = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("quantity", keyPath: \QueryValue.quantity)
              @StructuredQueries._ColumnDefinition public var note = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("note", keyPath: \QueryValue.note, default: nil)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.quantity._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.note._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.quantity._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.note._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.quantity), \(self.note)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Item
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                quantity: some StructuredQueriesCore.QueryExpression<Int>,
                note: some StructuredQueriesCore.QueryExpression<String?> = Optional<String>(queryOutput: nil)
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: quantity._allColumns)
                allColumns.append(contentsOf: note._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = Item
              @StructuredQueries.ColumnCheck(Int?.self)
              var id: Int?
              @StructuredQueries.ColumnCheck(Int.self)
              var quantity: Int
              @StructuredQueries.ColumnCheck(String?.self)
              var note: String?

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                @StructuredQueries._ColumnDefinition public var quantity = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("quantity", keyPath: \QueryValue.quantity)
                @StructuredQueries._ColumnDefinition public var note = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("note", keyPath: \QueryValue.note, default: nil)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.quantity._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.note._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.quantity._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.note._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.quantity), \(self.note)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                  quantity: some StructuredQueriesCore.QueryExpression<Int>,
                  note: some StructuredQueriesCore.QueryExpression<String?> = Optional<String>(queryOutput: nil)
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: quantity._allColumns)
                  allColumns.append(contentsOf: note._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Optional<Int>._columnWidth
                columnWidth += Int._columnWidth
                columnWidth += Optional<String>._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += Int._columnWidth
              columnWidth += Optional<String>._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "items"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              let quantity = try decoder.decode(Self.columns.quantity)
              self.note = try decoder.decode(Self.columns.note)
              guard let quantity else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.quantity = quantity
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.quantity = other.quantity
              self.note = other.note
            }
          }

          nonisolated extension Item: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let quantity = try decoder.decode(Self.columns.quantity)
              self.note = try decoder.decode(Self.columns.note)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let quantity else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.quantity = quantity
            }
          }
          """#
        }
      }

      @Test func comment() {
        assertMacro {
          """
          @Table
          struct User {
            /// The user's identifier.
            let id: /* TODO: UUID */Int // Primary key
            /// The user's email.
            var email: String? = ""  // TODO: Should this be non-optional?
            /// The user's age.
            var age: Int
          }
          """
        } expansion: {
          #"""
          struct User {
            @StructuredQueries.ColumnCheck(Int.self)
            /// The user's identifier.
            let id: /* TODO: UUID */Int // Primary key
            @StructuredQueries.ColumnCheck(String?.self)
            /// The user's email.
            var email: String? = ""  // TODO: Should this be non-optional?
            @StructuredQueries.ColumnCheck(Int.self)
            /// The user's age.
            var age: Int

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = User
              public typealias PrimaryKey = Int
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._ColumnDefinition public var email = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("email", keyPath: \QueryValue.email, default: "")
              @StructuredQueries._ColumnDefinition public var age = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("age", keyPath: \QueryValue.age)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.email._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.age._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.email._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.age._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.email), \(self.age)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = User
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                email: some StructuredQueriesCore.QueryExpression<String?> = Optional<String>(queryOutput: ""),
                age: some StructuredQueriesCore.QueryExpression<Int>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: email._allColumns)
                allColumns.append(contentsOf: age._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = User
              @StructuredQueries.ColumnCheck(Int?.self)
              var id: /* TODO: UUID */ Int? // Primary key
              @StructuredQueries.ColumnCheck(String?.self)
              var email: String? = ""
              @StructuredQueries.ColumnCheck(Int.self)
              var age: Int

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                @StructuredQueries._ColumnDefinition public var email = StructuredQueriesCore._TableColumn<QueryValue, String?>.for("email", keyPath: \QueryValue.email, default: "")
                @StructuredQueries._ColumnDefinition public var age = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("age", keyPath: \QueryValue.age)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.email._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.age._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.email._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.age._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.email), \(self.age)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                  email: some StructuredQueriesCore.QueryExpression<String?> = Optional<String>(queryOutput: ""),
                  age: some StructuredQueriesCore.QueryExpression<Int>
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: email._allColumns)
                  allColumns.append(contentsOf: age._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Optional<Int>._columnWidth
                columnWidth += Optional<String>._columnWidth
                columnWidth += Int._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += Optional<String>._columnWidth
              columnWidth += Int._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "users"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              self.email = try decoder.decode(Self.columns.email)
              let age = try decoder.decode(Self.columns.age)
              guard let age else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.age = age
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.email = other.email
              self.age = other.age
            }
          }

          nonisolated extension User: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              self.email = try decoder.decode(Self.columns.email)
              let age = try decoder.decode(Self.columns.age)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let age else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.age = age
            }
          }
          """#
        }
      }

      @Test func columnGeneratedPrimaryKeyedTable() throws {
        assertMacro {
          """
          @Table struct User {
            let id: Int
            var name: String
            @Column(generated: .stored)
            let generated: Int
          }
          """
        } expansion: {
          #"""
          struct User {
            @StructuredQueries.ColumnCheck(Int.self)
            let id: Int
            @StructuredQueries.ColumnCheck(String.self)
            var name: String
            @StructuredQueries.ColumnCheck(Int.self)
            let generated: Int

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = User
              public typealias PrimaryKey = Int
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._ColumnDefinition public var name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
              @StructuredQueries._ColumnDefinition public var generated = StructuredQueriesCore.GeneratedColumn<QueryValue, Int>("generated", keyPath: \QueryValue.generated)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.generated._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.name), \(self.generated)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = User
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                name: some StructuredQueriesCore.QueryExpression<String>,
                generated: some StructuredQueriesCore.QueryExpression<Int>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: name._allColumns)
                allColumns.append(contentsOf: generated._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = User
              @StructuredQueries.ColumnCheck(Int?.self)
              var id: Int?
              @StructuredQueries.ColumnCheck(String.self)
              var name: String

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                @StructuredQueries._ColumnDefinition public var name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.name)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                  name: some StructuredQueriesCore.QueryExpression<String>
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: name._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Optional<Int>._columnWidth
                columnWidth += String._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += String._columnWidth
              columnWidth += Int._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "users"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              let name = try decoder.decode(Self.columns.name)
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.name = name
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.name = other.name
            }
          }

          nonisolated extension User: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let name = try decoder.decode(Self.columns.name)
              let generated = try decoder.decode(Self.columns.generated)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let generated else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.name = name
              self.generated = generated
            }
          }
          """#
        }
      }

      @Test func ephemeralFieldPrimaryKeyedTable() {
        assertMacro {
          """
          @Table struct SyncUp {
            let id: Int
            var name: String
            @Ephemeral
            var computed: Int
          }
          """
        } expansion: {
          #"""
          struct SyncUp {
            @StructuredQueries.ColumnCheck(Int.self)
            let id: Int
            @StructuredQueries.ColumnCheck(String.self)
            var name: String
            var computed: Int

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = SyncUp
              public typealias PrimaryKey = Int
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._ColumnDefinition public var name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.name)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = SyncUp
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                name: some StructuredQueriesCore.QueryExpression<String>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: name._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = SyncUp
              @StructuredQueries.ColumnCheck(Int?.self)
              var id: Int?
              @StructuredQueries.ColumnCheck(String.self)
              var name: String

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                @StructuredQueries._ColumnDefinition public var name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.name)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                  name: some StructuredQueriesCore.QueryExpression<String>
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: name._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Optional<Int>._columnWidth
                columnWidth += String._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += String._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "syncUps"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              let name = try decoder.decode(Self.columns.name)
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.name = name
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.name = other.name
            }
          }

          nonisolated extension SyncUp: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let name = try decoder.decode(Self.columns.name)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.name = name
            }
          }
          """#
        }
      }

      @Test func willSet() {
        assertMacro {
          """
          @Table
          struct Foo {
            var id: Int {
              willSet { print(newValue) }
            }
            var name: String {
              willSet { print(newValue) }
            }
          }
          """
        } expansion: {
          #"""
          struct Foo {
            @StructuredQueries.ColumnCheck(Int.self)
            var id: Int {
              willSet { print(newValue) }
            }
            @StructuredQueries.ColumnCheck(String.self)
            var name: String {
              willSet { print(newValue) }
            }

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = Foo
              public typealias PrimaryKey = Int
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Int>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._ColumnDefinition public var name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.name)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Foo
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<Int>,
                name: some StructuredQueriesCore.QueryExpression<String>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: name._allColumns)
                self.allColumns = allColumns
              }
            }
            struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = Foo
              @StructuredQueries.ColumnCheck(Int?.self)
              var id: Int?
              @StructuredQueries.ColumnCheck(String.self)
              var name: String

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, Int?>.for("id", keyPath: \QueryValue.id, default: nil)
                @StructuredQueries._ColumnDefinition public var name = StructuredQueriesCore._TableColumn<QueryValue, String>.for("name", keyPath: \QueryValue.name)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.name._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.name._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.name)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<Int?> = Optional<Int>(queryOutput: nil),
                  name: some StructuredQueriesCore.QueryExpression<String>
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: name._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Optional<Int>._columnWidth
                columnWidth += String._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Int._columnWidth
              columnWidth += String._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "foos"
            }
          }

          nonisolated extension Draft {
            nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              let name = try decoder.decode(Self.columns.name)
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.name = name
            }
            nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.name = other.name
            }
          }

          nonisolated extension Foo: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let name = try decoder.decode(Self.columns.name)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let name else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.name = name
            }
          }
          """#
        }
      }

      @Test func customPrimaryKey() {
        assertMacro {
          """
          @Table
          private struct ReminderWithList {
            @Column(primaryKey: true)
            let reminderID: Reminder.ID
            let reminderTitle: String
            let remindersListTitle: String
          }
          """
        } expansion: {
          #"""
          private struct ReminderWithList {
            @StructuredQueries.ColumnCheck(Reminder.ID.self)
            let reminderID: Reminder.ID
            @StructuredQueries.ColumnCheck(String.self)
            let reminderTitle: String
            @StructuredQueries.ColumnCheck(String.self)
            let remindersListTitle: String

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = ReminderWithList
              public typealias PrimaryKey = Reminder.ID
              @StructuredQueries._ColumnDefinition public var reminderID = StructuredQueriesCore._TableColumn<QueryValue, Reminder.ID>.for("reminderID", keyPath: \QueryValue.reminderID)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, Reminder.ID>.for("reminderID", keyPath: \QueryValue.reminderID)
              @StructuredQueries._ColumnDefinition public var reminderTitle = StructuredQueriesCore._TableColumn<QueryValue, String>.for("reminderTitle", keyPath: \QueryValue.reminderTitle)
              @StructuredQueries._ColumnDefinition public var remindersListTitle = StructuredQueriesCore._TableColumn<QueryValue, String>.for("remindersListTitle", keyPath: \QueryValue.remindersListTitle)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.reminderID._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.reminderTitle._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.remindersListTitle._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.reminderID._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.reminderTitle._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.remindersListTitle._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.reminderID), \(self.reminderTitle), \(self.remindersListTitle)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = ReminderWithList
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                reminderID: some StructuredQueriesCore.QueryExpression<Reminder.ID>,
                reminderTitle: some StructuredQueriesCore.QueryExpression<String>,
                remindersListTitle: some StructuredQueriesCore.QueryExpression<String>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: reminderID._allColumns)
                allColumns.append(contentsOf: reminderTitle._allColumns)
                allColumns.append(contentsOf: remindersListTitle._allColumns)
                self.allColumns = allColumns
              }
            }
            fileprivate struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = ReminderWithList
              @StructuredQueries.ColumnCheck(Reminder.ID?.self) var reminderID: Reminder.ID?
              @StructuredQueries.ColumnCheck(String.self)
              let reminderTitle: String
              @StructuredQueries.ColumnCheck(String.self)
              let remindersListTitle: String

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                @StructuredQueries._ColumnDefinition public var reminderID = StructuredQueriesCore._TableColumn<QueryValue, Reminder.ID?>.for("reminderID", keyPath: \QueryValue.reminderID, default: nil)
                @StructuredQueries._ColumnDefinition public var reminderTitle = StructuredQueriesCore._TableColumn<QueryValue, String>.for("reminderTitle", keyPath: \QueryValue.reminderTitle)
                @StructuredQueries._ColumnDefinition public var remindersListTitle = StructuredQueriesCore._TableColumn<QueryValue, String>.for("remindersListTitle", keyPath: \QueryValue.remindersListTitle)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.reminderID._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.reminderTitle._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.remindersListTitle._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.reminderID._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.reminderTitle._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.remindersListTitle._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.reminderID), \(self.reminderTitle), \(self.remindersListTitle)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  reminderID: some StructuredQueriesCore.QueryExpression<Reminder.ID?> = Optional<Reminder.ID>(queryOutput: nil),
                  reminderTitle: some StructuredQueriesCore.QueryExpression<String>,
                  remindersListTitle: some StructuredQueriesCore.QueryExpression<String>
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: reminderID._allColumns)
                  allColumns.append(contentsOf: reminderTitle._allColumns)
                  allColumns.append(contentsOf: remindersListTitle._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Optional<Reminder.ID>._columnWidth
                columnWidth += String._columnWidth
                columnWidth += String._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += Reminder.ID._columnWidth
              columnWidth += String._columnWidth
              columnWidth += String._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "reminderWithLists"
            }
          }

          nonisolated extension Draft {
            fileprivate nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.reminderID = try decoder.decode(Self.columns.reminderID)
              let reminderTitle = try decoder.decode(Self.columns.reminderTitle)
              let remindersListTitle = try decoder.decode(Self.columns.remindersListTitle)
              guard let reminderTitle else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let remindersListTitle else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.reminderTitle = reminderTitle
              self.remindersListTitle = remindersListTitle
            }
            fileprivate nonisolated init(_ other: SourceTable) {
              self.reminderID = other.reminderID
              self.reminderTitle = other.reminderTitle
              self.remindersListTitle = other.remindersListTitle
            }
          }

          nonisolated extension ReminderWithList: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let reminderID = try decoder.decode(Self.columns.reminderID)
              let reminderTitle = try decoder.decode(Self.columns.reminderTitle)
              let remindersListTitle = try decoder.decode(Self.columns.remindersListTitle)
              guard let reminderID else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let reminderTitle else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let remindersListTitle else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.reminderID = reminderID
              self.reminderTitle = reminderTitle
              self.remindersListTitle = remindersListTitle
            }
          }
          """#
        }
      }

      @Test func composite() {
        assertMacro {
          """
          @Table
          private struct Metadata: Identifiable {
            let id: MetadataID
            var userModificationDate: Date
          }
          """
        } expansion: {
          #"""
          private struct Metadata: Identifiable {
            @StructuredQueries.ColumnCheck(MetadataID.self)
            let id: MetadataID
            @StructuredQueries.ColumnCheck(Date.self)
            var userModificationDate: Date

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = Metadata
              public typealias PrimaryKey = MetadataID
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, MetadataID>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, MetadataID>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._ColumnDefinition public var userModificationDate = StructuredQueriesCore._TableColumn<QueryValue, Date>.for("userModificationDate", keyPath: \QueryValue.userModificationDate)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.userModificationDate._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.userModificationDate._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.userModificationDate)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Metadata
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<MetadataID>,
                userModificationDate: some StructuredQueriesCore.QueryExpression<Date>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: userModificationDate._allColumns)
                self.allColumns = allColumns
              }
            }
            fileprivate struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = Metadata
              @StructuredQueries.ColumnCheck(MetadataID?.self)
              var id: MetadataID?
              @StructuredQueries.ColumnCheck(Date.self)
              var userModificationDate: Date

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, MetadataID?>.for("id", keyPath: \QueryValue.id, default: nil)
                @StructuredQueries._ColumnDefinition public var userModificationDate = StructuredQueriesCore._TableColumn<QueryValue, Date>.for("userModificationDate", keyPath: \QueryValue.userModificationDate)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.userModificationDate._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.userModificationDate._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.userModificationDate)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<MetadataID?> = Optional<MetadataID>(queryOutput: nil),
                  userModificationDate: some StructuredQueriesCore.QueryExpression<Date>
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: userModificationDate._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Optional<MetadataID>._columnWidth
                columnWidth += Date._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += MetadataID._columnWidth
              columnWidth += Date._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "metadatas"
            }
          }

          nonisolated extension Draft {
            fileprivate nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              let userModificationDate = try decoder.decode(Self.columns.userModificationDate)
              guard let userModificationDate else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.userModificationDate = userModificationDate
            }
            fileprivate nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.userModificationDate = other.userModificationDate
            }
          }

          nonisolated extension Metadata: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let userModificationDate = try decoder.decode(Self.columns.userModificationDate)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let userModificationDate else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.userModificationDate = userModificationDate
            }
          }
          """#
        }
      }
      @Test func nested() {
        assertMacro {
          """
          @Table
          private struct Row {
            let id: UUID
            @Columns
            var timestamps: Timestamps
          }
          """
        } expansion: {
          #"""
          private struct Row {
            @StructuredQueries.ColumnCheck(UUID.self)
            let id: UUID
            @StructuredQueries.ColumnCheck(Timestamps.self)
            var timestamps: Timestamps

            public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition, StructuredQueriesCore.PrimaryKeyedTableDefinition {
              public typealias QueryValue = Row
              public typealias PrimaryKey = UUID
              @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, UUID>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._PrimaryKeyDefault public var primaryKey = StructuredQueriesCore._TableColumn<QueryValue, UUID>.for("id", keyPath: \QueryValue.id)
              @StructuredQueries._ColumnDefinition public var timestamps = StructuredQueriesCore._TableColumn<QueryValue, Timestamps>.for("timestamps", keyPath: \QueryValue.timestamps)
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                allColumns.append(contentsOf: QueryValue.columns.timestamps._allColumns)
                return allColumns
              }
              #if compiler(>=6.4)
              @_optimize(none)
              #endif
              public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                writableColumns.append(contentsOf: QueryValue.columns.timestamps._writableColumns)
                return writableColumns
              }
              public var queryFragment: QueryFragment {
                "\(self.id), \(self.timestamps)"
              }
            }

            public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
              public typealias QueryValue = Row
              public let allColumns: [any StructuredQueriesCore.QueryExpression]
              public init(
                id: some StructuredQueriesCore.QueryExpression<UUID>,
                timestamps: some StructuredQueriesCore.QueryExpression<Timestamps>
              ) {
                var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                allColumns.append(contentsOf: id._allColumns)
                allColumns.append(contentsOf: timestamps._allColumns)
                self.allColumns = allColumns
              }
            }
            fileprivate struct Draft: StructuredQueriesCore.TableDraft, StructuredQueriesCore.PartialSelectStatement {
              public typealias SourceTable = Row
              @StructuredQueries.ColumnCheck(UUID?.self)
              var id: UUID?
              @StructuredQueries.ColumnCheck(Timestamps.self) var timestamps: Timestamps

              public nonisolated struct TableColumns: StructuredQueriesCore.TableDefinition {
                public typealias QueryValue = Draft
                @StructuredQueries._ColumnDefinition public var id = StructuredQueriesCore._TableColumn<QueryValue, UUID?>.for("id", keyPath: \QueryValue.id, default: nil)
                @StructuredQueries._ColumnDefinition public var timestamps = StructuredQueriesCore._TableColumn<QueryValue, Timestamps>.for("timestamps", keyPath: \QueryValue.timestamps)
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var allColumns: [any StructuredQueriesCore.TableColumnExpression] {
                  var allColumns: [any StructuredQueriesCore.TableColumnExpression] = []
                  allColumns.append(contentsOf: QueryValue.columns.id._allColumns)
                  allColumns.append(contentsOf: QueryValue.columns.timestamps._allColumns)
                  return allColumns
                }
                #if compiler(>=6.4)
                @_optimize(none)
                #endif
                public static var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] {
                  var writableColumns: [any StructuredQueriesCore.WritableTableColumnExpression] = []
                  writableColumns.append(contentsOf: QueryValue.columns.id._writableColumns)
                  writableColumns.append(contentsOf: QueryValue.columns.timestamps._writableColumns)
                  return writableColumns
                }
                public var queryFragment: QueryFragment {
                  "\(self.id), \(self.timestamps)"
                }
              }

              public nonisolated struct Selection: StructuredQueriesCore.TableExpression {
                public typealias QueryValue = Draft
                public let allColumns: [any StructuredQueriesCore.QueryExpression]
                public init(
                  id: some StructuredQueriesCore.QueryExpression<UUID?> = Optional<UUID>(queryOutput: nil),
                  timestamps: some StructuredQueriesCore.QueryExpression<Timestamps>
                ) {
                  var allColumns: [any StructuredQueriesCore.QueryExpression] = []
                  allColumns.append(contentsOf: id._allColumns)
                  allColumns.append(contentsOf: timestamps._allColumns)
                  self.allColumns = allColumns
                }
              }

              public typealias QueryValue = Self

              public typealias From = Swift.Never

              public nonisolated static var columns: TableColumns {
                TableColumns()
              }

              public nonisolated static var _columnWidth: Swift.Int {
                var columnWidth = 0
                columnWidth += Optional<UUID>._columnWidth
                columnWidth += Timestamps._columnWidth
                return columnWidth
              }
            }

            public typealias QueryValue = Self

            public typealias From = Swift.Never

            public nonisolated static var columns: TableColumns {
              TableColumns()
            }

            public nonisolated static var _columnWidth: Swift.Int {
              var columnWidth = 0
              columnWidth += UUID._columnWidth
              columnWidth += Timestamps._columnWidth
              return columnWidth
            }

            public nonisolated static var tableName: Swift.String {
              "rows"
            }
          }

          nonisolated extension Draft {
            fileprivate nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              self.id = try decoder.decode(Self.columns.id)
              let timestamps = try decoder.decode(Self.columns.timestamps)
              guard let timestamps else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.timestamps = timestamps
            }
            fileprivate nonisolated init(_ other: SourceTable) {
              self.id = other.id
              self.timestamps = other.timestamps
            }
          }

          nonisolated extension Row: StructuredQueriesCore.Table, StructuredQueriesCore.PrimaryKeyedTable, StructuredQueriesCore.PartialSelectStatement {
            public nonisolated init(decoder: inout some StructuredQueriesCore.QueryDecoder) throws {
              let id = try decoder.decode(Self.columns.id)
              let timestamps = try decoder.decode(Self.columns.timestamps)
              guard let id else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              guard let timestamps else {
                throw StructuredQueriesCore.QueryDecodingError.missingRequiredColumn
              }
              self.id = id
              self.timestamps = timestamps
            }
          }
          """#
        }
      }
    #endif
  }
}
