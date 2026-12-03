#if compiler(>=6.2) && canImport(CompilationTesting)
  import CompilationTesting
  import SnapshotTesting
  import Testing

  @Suite(
    .compilation(
      mode: .main,
      imports: ["StructuredQueriesSQLite"],
      record: .failed
    )
  )
  struct CompilationTests {}
#endif
