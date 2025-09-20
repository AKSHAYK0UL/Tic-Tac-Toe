import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tic_tac_toe/bloc/bloc/game_bloc.dart';

class RestartRow extends StatelessWidget {
  const RestartRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () => context.read<GameBloc>().add(RestartGame()),
              icon: const Icon(Icons.restart_alt),
              label: const Text('Restart'),
            ),
          ],
        );
      },
    );
  }
}
