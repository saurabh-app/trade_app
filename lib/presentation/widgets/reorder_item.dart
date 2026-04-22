import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_app/presentation/bloc/watchlist_bloc.dart';
import 'package:trade_app/presentation/bloc/watchlist_event.dart';
import '../../data/models/stock_model.dart';

class ReorderItem extends StatelessWidget {
  final Stock stock;
  final int index;

  const ReorderItem({
    super.key,
    required this.stock,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: ValueKey(stock.symbol),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.black12),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),

        // 🔹 Drag Handle (LEFT)
        leading: const Icon(
          Icons.drag_handle,
          color: Colors.grey,
        ),

        // 🔹 Stock Name
        title: Text(
          stock.symbol,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),

        // 🔹 Delete Button (RIGHT)
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: () {
            context.read<WatchlistBloc>().add(
                  DeleteStock(index),
                );
          },
        ),
      ),
    );
  }
}