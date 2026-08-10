enum HistoryEventType { solicitation, response, load, share, audit }

class HistoryEvent {
  final DateTime date;

  final HistoryEventType type;

  final Object data;

  const HistoryEvent({
    required this.date,
    required this.type,
    required this.data,
  });
}
