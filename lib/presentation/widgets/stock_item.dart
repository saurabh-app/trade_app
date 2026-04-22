import 'package:flutter/material.dart';
import 'package:trade_app/data/models/stock_model.dart';

class StockItem extends StatelessWidget {
  final Stock stock;

  const StockItem({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    final isPositive = stock.change >= 0;

    return ListTile(
      title: Text(stock.symbol, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(stock.exchange),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text("₹${stock.price.toStringAsFixed(2)}"),
          Text(
            "${stock.change} (${stock.percentage}%)",
            style: TextStyle(
              color: isPositive ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}