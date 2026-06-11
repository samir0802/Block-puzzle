import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/color_utils.dart';
import '../../data/repositories/game_repository.dart';
import '../../domain/entities/block.dart';
import 'game_state.dart';

class GameCubit extends Cubit<GameState> {
  GameCubit({required GameRepository repository, Random? random})
      : _repository = repository,
        _random = random ?? Random(),
        super(GameState.initial());

  final GameRepository _repository;
  final Random _random;

  static const List<List<List<int>>> predefinedShapes = <List<List<int>>>[
    <List<int>>[<int>[1, 1]],
    <List<int>>[<int>[1], <int>[1]],
    <List<int>>[<int>[1, 0], <int>[1, 1]],
    <List<int>>[<int>[1, 1, 1]],
    <List<int>>[<int>[1, 1], <int>[1, 1]],
    <List<int>>[<int>[1, 1, 1], <int>[0, 1, 0]],
  ];

  void replaceStateForTesting(GameState nextState) => emit(nextState);

  Future<void> load() async {
    emit(state.copyWith(status: GameStatus.loading));
    final highScore = await _repository.loadHighScore();
    emit(GameState.initial(highScore: highScore));
  }

  Future<void> startGame() async {
    final highScore = await _repository.loadHighScore();
    emit(GameState.initial(highScore: highScore).copyWith(
      status: GameStatus.inProgress,
      trayBlocks: _generateTray(),
      message: null,
    ));
  }

  bool canPlace(Block block, int row, int column, [List<List<Color?>>? grid]) {
    final board = grid ?? state.grid;
    for (final cell in block.occupiedCells()) {
      final targetRow = row + cell.row;
      final targetColumn = column + cell.column;
      if (targetRow < 0 || targetColumn < 0 || targetRow >= AppConstants.gridRows || targetColumn >= AppConstants.gridColumns) return false;
      if (board[targetRow][targetColumn] != null) return false;
    }
    return true;
  }

  Future<void> placeBlock(Block block, int row, int column) async {
    if (state.status != GameStatus.inProgress) return;
    if (!state.trayBlocks.contains(block) || !canPlace(block, row, column)) {
      emit(state.copyWith(message: 'That block does not fit there.'));
      return;
    }

    final grid = _copyGrid(state.grid);
    for (final cell in block.occupiedCells()) {
      grid[row + cell.row][column + cell.column] = block.color;
    }

    final clearResult = _clearCompletedRows(grid);
    final placementPoints = block.cellCount * AppConstants.pointsPerCell;
    final rowBonus = clearResult.clearedRows * AppConstants.pointsPerClearedRow;
    final largeClearBonus = clearResult.clearedRows >= AppConstants.largeClearRowThreshold ? AppConstants.largeClearBonus : 0;
    final multiplier = state.isMultiplierActive ? 2 : 1;
    final score = state.score + ((placementPoints + rowBonus + largeClearBonus) * multiplier);
    final highScore = max(score, state.highScore);
    if (highScore > state.highScore) await _repository.saveHighScore(highScore);

    final tray = List<Block>.from(state.trayBlocks)..remove(block);
    if (tray.isEmpty) tray.addAll(_generateTray());
    final isOver = !_hasAnyValidPlacement(clearResult.grid, tray);

    emit(state.copyWith(
      status: isOver ? GameStatus.gameOver : GameStatus.inProgress,
      grid: clearResult.grid,
      trayBlocks: tray,
      score: score,
      highScore: highScore,
      hint: null,
      message: isOver ? 'Game over!' : null,
    ));
  }

  Future<void> reviveGame() async {
    if (state.status != GameStatus.gameOver || state.hasUsedRevive) return;
    final grid = _copyGrid(state.grid);
    for (var row = AppConstants.gridRows - 1; row >= AppConstants.gridRows - 2; row--) {
      grid[row] = List<Color?>.filled(AppConstants.gridColumns, null);
    }
    emit(state.copyWith(
      status: GameStatus.inProgress,
      grid: grid,
      hasUsedRevive: true,
      trayBlocks: state.trayBlocks.isEmpty ? _generateTray() : state.trayBlocks,
      message: 'Extra life used!',
    ));
  }

  void activateScoreMultiplier() {
    emit(state.copyWith(multiplierEndsAt: DateTime.now().add(const Duration(seconds: AppConstants.multiplierDurationSeconds)), message: '2x score is active!'));
  }

  GridPoint? findHint() {
    for (final block in state.trayBlocks) {
      for (var row = 0; row < AppConstants.gridRows; row++) {
        for (var column = 0; column < AppConstants.gridColumns; column++) {
          if (canPlace(block, row, column)) return GridPoint(row, column);
        }
      }
    }
    return null;
  }

  void revealHint() {
    emit(state.copyWith(hint: findHint(), message: 'Hint highlighted.'));
  }

  List<Block> _generateTray() => List.generate(AppConstants.trayBlockCount, (index) => _randomBlock(index));

  Block _randomBlock(int index) {
    final shape = predefinedShapes[_random.nextInt(predefinedShapes.length)];
    return Block(id: 'block_${DateTime.now().microsecondsSinceEpoch}_$index', shape: shape, color: ColorUtils.randomBlockColor(_random));
  }

  List<List<Color?>> _copyGrid(List<List<Color?>> source) => source.map((row) => List<Color?>.from(row)).toList();

  _ClearResult _clearCompletedRows(List<List<Color?>> grid) {
    final incomplete = grid.where((row) => row.any((cell) => cell == null)).map((row) => List<Color?>.from(row)).toList();
    final clearedRows = AppConstants.gridRows - incomplete.length;
    final emptyRows = List.generate(clearedRows, (_) => List<Color?>.filled(AppConstants.gridColumns, null));
    return _ClearResult(<List<Color?>>[...emptyRows, ...incomplete], clearedRows);
  }

  bool _hasAnyValidPlacement(List<List<Color?>> grid, List<Block> blocks) {
    for (final block in blocks) {
      for (var row = 0; row < AppConstants.gridRows; row++) {
        for (var column = 0; column < AppConstants.gridColumns; column++) {
          if (canPlace(block, row, column, grid)) return true;
        }
      }
    }
    return false;
  }
}

class _ClearResult {
  const _ClearResult(this.grid, this.clearedRows);
  final List<List<Color?>> grid;
  final int clearedRows;
}
