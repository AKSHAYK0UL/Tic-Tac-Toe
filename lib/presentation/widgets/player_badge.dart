import 'package:flutter/material.dart';
import 'package:tic_tac_toe/enums/player.dart';

class PlayerBadge extends StatelessWidget {
  final Player player;
  final bool active;

  const PlayerBadge({super.key, required this.player, required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: active ? Colors.deepPurple.shade100 : Colors.grey.shade200,
      ),
      child: Row(
        children: [
          Text(
            player == Player.X ? 'X' : 'O',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 8),
          Text(player == Player.X ? 'Player 1' : 'Player 2'),
        ],
      ),
    );
  }
}
