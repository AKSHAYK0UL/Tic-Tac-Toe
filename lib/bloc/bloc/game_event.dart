part of 'game_bloc.dart';

sealed class GameEvent {}

final class CellTapped extends GameEvent {
  final int index;

  CellTapped(this.index);
}

final class RestartGame extends GameEvent {}
