import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tic_tac_toe/bloc/bloc/game_bloc.dart';
import 'package:tic_tac_toe/enums/player.dart';

class Board extends StatelessWidget {
  const Board({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: BlocBuilder<GameBloc, GameState>(
        builder: (context, state) {
          final board = state.board;
          final winningLine = state.winningLine;

          return AspectRatio(
            aspectRatio: 1,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 9,
              itemBuilder: (context, index) {
                final Player? cell = board[index];
                final isWinningCell = winningLine.contains(index);

                return GestureDetector(
                  onTap: () => context.read<GameBloc>().add(CellTapped(index)),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      color:
                          isWinningCell ? Colors.green.shade300 : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.grey.shade300,
                        width: 1.2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        cell == null ? '' : (cell == Player.X ? 'X' : 'O'),
                        style: TextStyle(
                          fontSize: 44,
                          fontWeight: FontWeight.bold,
                          color:
                              cell == Player.X
                                  ? Colors.deepPurple
                                  : Colors.orange,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
