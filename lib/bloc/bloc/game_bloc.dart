import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tic_tac_toe/enums/player.dart';

part 'game_event.dart';
part 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc() : super(GameInitial()) {
    on<CellTapped>(_onCellTapped);
    on<RestartGame>(_onRestartGame);
  }

  void _onCellTapped(CellTapped event, Emitter<GameState> emit) {
    final currentState = state;

    List<Player?> board;
    Player currentPlayer;

    if (currentState is GameInProgress) {
      board = List<Player?>.from(currentState.board);
      currentPlayer = currentState.currentPlayer;
    } else if (currentState is GameInitial) {
      board = List<Player?>.filled(9, null);
      currentPlayer = currentState.currentPlayer;
    } else {
      return;
    }

    if (board[event.index] != null) return;

    board[event.index] = currentPlayer;

    final winnerLine = _checkWinner(board);
    if (winnerLine != null) {
      emit(
        GameWon(board: board, winner: currentPlayer, winningLine: winnerLine),
      );
    } else if (!board.contains(null)) {
      emit(GameDraw(board: board));
    } else {
      emit(
        GameInProgress(
          board: board,
          currentPlayer: currentPlayer == Player.X ? Player.O : Player.X,
        ),
      );
    }
  }

  void _onRestartGame(RestartGame event, Emitter<GameState> emit) {
    emit(GameInitial());
  }

  List<int>? _checkWinner(List<Player?> board) {
    const winningPositions = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (final combo in winningPositions) {
      final a = combo[0], b = combo[1], c = combo[2];
      if (board[a] != null && board[a] == board[b] && board[a] == board[c]) {
        return combo;
      }
    }
    return null;
  }
}
