enum SolicitationStatus {
  pending('pending'),
  partial('partial'),
  approved('approved'),
  rejected('rejected'),
  cancelled('cancelled'),
  deleted('deleted');

  const SolicitationStatus(this.value);

  final String value;

  static SolicitationStatus fromValue(String value) {
    return SolicitationStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => SolicitationStatus.pending,
    );
  }

  bool get isPending => this == SolicitationStatus.pending;

  bool get isPartial => this == SolicitationStatus.partial;

  bool get isApproved => this == SolicitationStatus.approved;

  bool get isRejected => this == SolicitationStatus.rejected;

  bool get isCancelled => this == SolicitationStatus.cancelled;

  bool get isDeleted => this == SolicitationStatus.deleted;
}
