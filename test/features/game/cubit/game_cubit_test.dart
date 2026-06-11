import 'package:block_puzzle_mania/features/game/data/repositories/game_repository.dart';
import 'package:block_puzzle_mania/features/game/domain/entities/block.dart';
import 'package:block_puzzle_mania/features/game/presentation/cubit/game_cubit.dart';
import 'package:block_puzzle_mania/features/game/presentation/cubit/game_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<GameCubit> buildCubit() async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final prefs = await SharedPreferences.getInstance();
  return GameCubit(repository: GameRepository(prefs));
}

void main() {
  test('places a block and scores ten points per cell', () async {
    final cubit = await buildCubit();
    const block = Block(id: 'two', shape: <List<int>>[<int>[1, 1]], color: Colors.red);
    cubit.replaceStateForTesting(GameState.initial().copyWith(status: GameStatus.inProgress, trayBlocks: <Block>[block]));
    await cubit.placeBlock(block, 0, 0);
    expect(cubit.state.score, 20);
    expect(cubit.state.grid[0][0], Colors.red);
    expect(cubit.state.grid[0][1], Colors.red);
  });

  test('rejects out of bounds placement', () async {
    final cubit = await buildCubit();
    const block = Block(id: 'line', shape: <List<int>>[<int>[1, 1, 1]], color: Colors.red);
    expect(cubit.canPlace(block, 0, 6), isFalse);
  });

  test('clears completed row and adds row bonus', () async {
    final cubit = await buildCubit();
    const block = Block(id: 'one', shape: <List<int>>[<int>[1]], color: Colors.red);
    final grid = GameState.emptyGrid();
    for (var column = 0; column < 7; column++) { grid[7][column] = Colors.blue; }
    cubit.replaceStateForTesting(GameState.initial().copyWith(status: GameStatus.inProgress, grid: grid, trayBlocks: <Block>[block]));
    await cubit.placeBlock(block, 7, 7);
    expect(cubit.state.score, 60);
    expect(cubit.state.grid[7].every((cell) => cell == null), isTrue);
  });

  test('revive clears bottom rows once', () async {
    final cubit = await buildCubit();
    final grid = List.generate(8, (_) => List<Color?>.filled(8, Colors.red));
    cubit.replaceStateForTesting(GameState.initial().copyWith(status: GameStatus.gameOver, grid: grid));
    await cubit.reviveGame();
    expect(cubit.state.status, GameStatus.inProgress);
    expect(cubit.state.hasUsedRevive, isTrue);
    expect(cubit.state.grid[7].every((cell) => cell == null), isTrue);
  });
}
