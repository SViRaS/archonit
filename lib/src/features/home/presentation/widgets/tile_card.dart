import 'package:flutter/material.dart';

class TileCard extends StatelessWidget {
  const TileCard({
    super.key,
    required this.color,
    required this.symbol,
    required this.price,
  });
  final Color color;
  final String symbol;
  final String price;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ListTile(
      leading: Container(
        height: 56,
        width: 56,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
      ),
      title: Text(symbol, style: textTheme.titleMedium),
      trailing: Text("\$$price", style: textTheme.titleMedium),
    );
  }
}
