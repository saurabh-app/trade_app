import 'package:equatable/equatable.dart';

class Stock extends Equatable {
  final String symbol;
  final String exchange;
  final double price;
  final double change;
  final double percentage;

  const Stock({
    required this.symbol,
    required this.exchange,
    required this.price,
    required this.change,
    required this.percentage,
  });

  @override
  List<Object?> get props => [symbol, exchange, price, change, percentage];

  Stock copyWith({
    double? price,
    double? change,
    double? percentage,
  }) {
    return Stock(
      symbol: symbol,
      exchange: exchange,
      price: price ?? this.price,
      change: change ?? this.change,
      percentage: percentage ?? this.percentage,
    );
  }
}