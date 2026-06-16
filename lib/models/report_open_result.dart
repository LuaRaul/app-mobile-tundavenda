enum ReportOpenAction { created, draftFound, submittedFound, validatedFound }

class ReportOpenResult {
  final int reportId;

  final ReportOpenAction action;

  const ReportOpenResult({required this.reportId, required this.action});
}
