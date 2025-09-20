part of 'game_bloc.dart';

sealed class GameState {
  List<Player?> get board => List.filled(9, null);
  Player get currentPlayer => Player.X;
  Player? get winner => null;
  List<int> get winningLine => [];
  bool get isDraw => false;
}

final class GameInitial extends GameState {}

final class GameInProgress extends GameState {
  @override
  final List<Player?> board;
  @override
  final Player currentPlayer;

  GameInProgress({required this.board, required this.currentPlayer});
}

final class GameWon extends GameState {
  @override
  final List<Player?> board;
  @override
  final Player winner;
  @override
  final List<int> winningLine;

  GameWon({
    required this.board,
    required this.winner,
    required this.winningLine,
  });
}

final class GameDraw extends GameState {
  @override
  final List<Player?> board;

  GameDraw({required this.board});

  @override
  bool get isDraw => true;
}
