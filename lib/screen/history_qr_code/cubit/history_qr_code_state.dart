part of 'history_qr_code_cubit.dart';

enum HistoryStatus { loading, success, failure }

class HistoryState {
  final HistoryStatus status;
  final List<SaveQrEntity> items;
  final bool isSearching;
  final String query;
  final String? error;

  const HistoryState({
    this.status = HistoryStatus.loading,
    this.items = const [],
    this.isSearching=false,
    this.query = '',
    this.error,
  });

  List<SaveQrEntity> get filtered {
    if (query.isEmpty) return items;
    final q = query.toLowerCase();
    return items
        .where((e) =>
    e.qrTitle.toLowerCase().contains(q) ||
        e.qrContent.toLowerCase().contains(q))
        .toList();
  }

  HistoryState copyWith({
    HistoryStatus? status,
    List<SaveQrEntity>? items,
    String? query,
    String? error,
    bool? isSearching,
  }) {
    return HistoryState(
      status: status ?? this.status,
      items: items ?? this.items,
      query: query ?? this.query,
      error: error,
      isSearching: isSearching ?? this.isSearching,
    );
  }
}

