import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class Block extends Equatable {
  const Block({required this.id, required this.shape, required this.color});

  final String id;
  final List<List<int>> shape;
  final Color color;

  int get cellCount => shape.fold<int>(0, (sum, row) => sum + row.where((cell) => cell == 1).length);
  int get rowCount => shape.length;
  int get columnCount => shape.isEmpty ? 0 : shape.map((row) => row.length).reduce((a, b) => a > b ? a : b);

  Iterable<GridPoint> occupiedCells() sync* {
    for (var row = 0; row < shape.length; row++) {
      for (var column = 0; column < shape[row].length; column++) {
        if (shape[row][column] == 1) yield GridPoint(row, column);
      }
    }
  }

  Block rotateClockwise() {
    final rows = rowCount;
    final columns = columnCount;
    final rotated = List.generate(columns, (_) => List.generate(rows, (_) => 0));
    for (var row = 0; row < rows; row++) {
      for (var column = 0; column < shape[row].length; column++) {
        rotated[column][rows - row - 1] = shape[row][column];
      }
    }
    return Block(id: '${id}_rotated', shape: rotated, color: color);
  }

  @override
  List<Object?> get props => <Object?>[id, shape, color.value];
}

class GridPoint extends Equatable {
  const GridPoint(this.row, this.column);
  final int row;
  final int column;
  @override
  List<Object?> get props => <Object?>[row, column];
}
