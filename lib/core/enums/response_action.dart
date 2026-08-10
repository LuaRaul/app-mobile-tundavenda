enum ResponseAction {
  approve('approve'),
  reject('reject'),
  partialLoad('partial_load');

  const ResponseAction(this.value);

  final String value;

  static ResponseAction fromValue(String value) {
    return ResponseAction.values.firstWhere(
      (e) => e.value == value,
      orElse: () => ResponseAction.approve,
    );
  }

  bool get isApprove => this == ResponseAction.approve;

  bool get isReject => this == ResponseAction.reject;

  bool get isPartialLoad => this == ResponseAction.partialLoad;
}
