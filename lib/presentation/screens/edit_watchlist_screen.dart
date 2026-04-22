import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_app/presentation/bloc/watchlist_bloc.dart';
import 'package:trade_app/presentation/bloc/watchlist_event.dart';
import 'package:trade_app/presentation/bloc/watchlist_state.dart';

class EditWatchlistScreen extends StatelessWidget {
  const EditWatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Watchlist 1")),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<WatchlistBloc, WatchlistState>(
              builder: (context, state) {
                return ReorderableListView.builder(
                  itemCount: state.stocks.length,
                  onReorder: (oldIndex, newIndex) {
                    context.read<WatchlistBloc>().add(
                          ReorderStocks(oldIndex, newIndex),
                        );
                  },
                  itemBuilder: (context, index) {
                    final stock = state.stocks[index];

                    return ListTile(
                      key: ValueKey(stock.symbol),
                      leading: const Icon(Icons.drag_handle),
                      title: Text(stock.symbol),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          context.read<WatchlistBloc>().add(
                                DeleteStock(index),
                              );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // 🔹 Buttons like UI
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                OutlinedButton(
                  onPressed: () {},
                  child: const Text("Edit other watchlists"),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Save Watchlist"),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}