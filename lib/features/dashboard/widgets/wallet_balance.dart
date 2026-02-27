import 'package:flutter/material.dart';

class WalletBalanceCard extends StatelessWidget {
  final String balance;

  const WalletBalanceCard({required this.balance});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            offset: const Offset(0, 4),
            color: Colors.black.withOpacity(0.08),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.account_balance_wallet_rounded, size: 20),
          const SizedBox(width: 6),
          Text(balance, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
