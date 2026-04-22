import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_app/presentation/screens/edit_watchlist_screen.dart';
import 'package:trade_app/presentation/widgets/stock_item.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Top Market Info
            _buildHeader(),

            // 🔹 Search
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search for instruments",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            // 🔹 Tabs
            _buildTabs(),

            // 🔹 List
            Expanded(
              child: BlocBuilder<WatchlistBloc, WatchlistState>(
                builder: (context, state) {
                  return ListView.builder(
  itemCount: state.stocks.length,
  itemBuilder: (context, index) {
    final stock = state.stocks[index];

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: context.read<WatchlistBloc>(),
              child: const EditWatchlistScreen(),
            ),
          ),
        );
      },
      child: StockItem(stock: stock),
    );
  },
);
                  // return ListView.builder(
                  //   itemCount: state.stocks.length,
                  //   itemBuilder: (context, index) {
                  //     final stock = state.stocks[index];
                  //     return StockItem(stock: stock);
                  //   },
                  // );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
Widget _buildTabs() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: Row(
      children: [
        // Active Tab
        Column(
          children: const [
            Text(
              "Watchlist 1",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            SizedBox(
              width: 80,
              child: Divider(thickness: 2, color: Colors.black),
            )
          ],
        ),

        const SizedBox(width: 20),

        const Text("Watchlist 5", style: TextStyle(color: Colors.grey)),
        const SizedBox(width: 20),
        const Text("Watchlist 6", style: TextStyle(color: Colors.grey)),

        const Spacer(),

        // 🔹 Sort Button
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: const [
              Icon(Icons.swap_vert, size: 18),
              SizedBox(width: 4),
              Text("Sort by"),
            ],
          ),
        )
      ],
    ),
  );
}

Widget _buildHeader() {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.black12)),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 🔹 SENSEX
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "SENSEX 18TH SEP",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Text(
                  "1,225.55",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 6),
                Text(
                  "+144.50 (13.3%)",
                  style: TextStyle(color: Colors.green),
                ),
              ],
            ),
          ],
        ),

        // 🔹 NIFTY BANK
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: const [
            Text(
              "NIFTY BANK",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Text(
                  "54,173.40",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 6),
                Text(
                  "-13.50 (-0.02%)",
                  style: TextStyle(color: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  );
}