import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';
import 'package:flutter/material.dart';

class PositionRow extends StatelessWidget {
  const PositionRow({super.key, required this.position});

  final Position position;

  @override
  Widget build(BuildContext context) {
    final instrument = position.instrument;
    final isGain = position.pnl >= 0;
    final pnlColor = isGain ? Colors.green : Colors.red;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    instrument.ticker,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${_signedMoney(position.pnl)} (${position.pnlPercentage.toStringAsFixed(2)}%)',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: pnlColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),

              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${instrument.currency} ',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    TextSpan(
                      text: instrument.lastTradedPrice.toStringAsFixed(2),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),

              Text(
                '${instrument.name}\n${instrument.exchange}',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${position.quantity} × ${position.averagePrice.toStringAsFixed(2)} = ${position.cost.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 13),
                  ),
                  Text(
                    position.marketValue.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(height: 2, color: Colors.grey.shade300),
      ],
    );
  }
}

String _signedMoney(double n) =>
    (n >= 0 ? '+${n.toStringAsFixed(2)}' : n.toStringAsFixed(2));
