import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/block.dart';

enum GameStatus { initial, loading, inProgress, gameOver }

class GameState extends Equatable {
  const GameState({
    required this.status,
    required this.grid,
    required this.trayBlocks,
    required this.score,
    required this.highScore,
    required this.hasUsedRevive,
    this.hint,
    this.multiplierEndsAt,
    this.message,
  });

  factory GameState.initial({int highScore = 0}) => GameState(
        status: GameStatus.initial,
        grid: emptyGrid(),
        trayBlocks: const <Block>[],
        score: 0,
        highScore: highScore,
        hasUsedRevive: false,
      );

  final GameStatus status;
  final List<List<Color?>> grid;
  final List<Block> trayBlocks;
  final int score;
  final int highScore;
  final bool hasUsedRevive;
  final GridPoint? hint;
  final DateTime? multiplierEndsAt;
  final String? message;

  bool get isMultiplierActive => multiplierEndsAt != null && multiplierEndsAt!.isAfter(DateTime.now());

  static List<List<Color?>> emptyGrid() => List.generate(8, (_) => List<Color?>.filled(8, null));

  GameState copyWith({
    GameStatus? status,
    List<List<Color?>>? grid,
    List<Block>? trayBlocks,
    int? score,
    int? highScore,
    bool? hasUsedRevive,
    Object? hint = _sentinel,
    Object? multiplierEndsAt = _sentinel,
    Object? message = _sentinel,
  }) {
    return GameState(
      status: status ?? this.status,
      grid: grid ?? this.grid,
      trayBlocks: trayBlocks ?? this.trayBlocks,
      score: score ?? this.score,
      highScore: highScore ?? this.highScore,
      hasUsedRevive: hasUsedRevive ?? this.hasUsedRevive,
      hint: identical(hint, _sentinel) ? this.hint : hint as GridPoint?,
      multiplierEndsAt: identical(multiplierEndsAt, _sentinel) ? this.multiplierEndsAt : multiplierEndsAt as DateTime?,
      message: identical(message, _sentinel) ? this.message : message as String?,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, grid, trayBlocks, score, highScore, hasUsedRevive, hint, multiplierEndsAt, message];
}

const Object _sentinel = Object();
