import 'dart:math';
import 'dart:ui';

import 'package:equatable/equatable.dart';

class CryptoModel extends Equatable {
  const CryptoModel({
    required this.symbol,
    required this.price,
    required this.color,
  });
  final String symbol;
  final String price;
  final Color color;

  factory CryptoModel.fromMap(Map<String, dynamic> json) {
    final symbol = (json['symbol'] ?? '').toString();
    final priceUsd = json['priceUsd'];

    String formatPrice(double value) {
      return value
          .toStringAsFixed(2)
          .replaceAllMapped(
            RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          );
    }

    String price;
    if (priceUsd == null) {
      price = '0.00';
    } else if (priceUsd is num) {
      price = formatPrice(priceUsd.toDouble());
    } else {
      final parsed = double.tryParse(priceUsd.toString());
      price = parsed != null ? formatPrice(parsed) : '0.00';
    }

    final random = Random();
    final color = Color.fromRGBO(
      random.nextInt(256),
      random.nextInt(256),
      random.nextInt(256),
      1.0,
    );

    return CryptoModel(symbol: symbol, price: price, color: color);
  }

  @override
  List<Object?> get props => [symbol, price];
}
