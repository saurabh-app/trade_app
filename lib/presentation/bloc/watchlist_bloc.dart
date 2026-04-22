import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_app/data/datasources/local/watchlist_data.dart';
import 'package:trade_app/data/models/stock_model.dart';
import 'package:trade_app/presentation/bloc/watchlist_event.dart';
import 'package:trade_app/presentation/bloc/watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(const WatchlistState([])) {

    // 🔹 Load Data
    on<LoadWatchlist>((event, emit) {
      emit(WatchlistState(List<Stock>.from(dummyStocks)));
    });

    // 🔹 Reorder
    on<ReorderStocks>((event, emit) {
      final list = List<Stock>.from(state.stocks);

      int newIndex = event.newIndex;
      if (newIndex > event.oldIndex) newIndex--;

      final item = list.removeAt(event.oldIndex);
      list.insert(newIndex, item);

      emit(WatchlistState(list));
    });

    // 🔹 Delete
    on<DeleteStock>((event, emit) {
      final list = List<Stock>.from(state.stocks);
      list.removeAt(event.index);
      emit(WatchlistState(list));
    });
  }
}