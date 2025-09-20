import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tic_tac_toe/bloc/bloc/game_bloc.dart';
import 'package:tic_tac_toe/enums/player.dart';
import 'package:tic_tac_toe/presentation/widgets/game_board.dart';
import 'package:tic_tac_toe/presentation/widgets/player_badge.dart';
import 'package:tic_tac_toe/presentation/widgets/restart_row.dart';

class GameView extends StatelessWidget {
  const GameView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        BlocBuilder<GameBloc, GameState>(
          builder: (context, state) {
            final statusText = () {
              if (state.winner != null) {
                return 'Winner: ${state.winner == Player.X ? 'Player 1' : 'Player 2'}';
              } else if (state.isDraw) {
                return 'Draw';
              } else {
                return 'Turn: ${state.currentPlayer == Player.X ? 'X' : 'O'}';
              }
            }();

            return Column(
              children: [
                Text(
                  statusText,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PlayerBadge(
                      player: Player.X,
                      active:
                          state.currentPlayer == Player.X &&
                          state.winner == null,
                    ),
                    const SizedBox(width: 12),
                    PlayerBadge(
                      player: Player.O,
                      active:
                          state.currentPlayer == Player.O &&
                          state.winner == null,
                    ),
                  ],
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        const Expanded(child: Board()),
        const SizedBox(height: 12),
        const RestartRow(),
        const SizedBox(height: 18),
      ],
    );
  }
}
