import 'package:block_puzzle_mania/features/game/domain/entities/block.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('counts occupied cells', () {
    const block = Block(id: 'l', shape: <List<int>>[<int>[1, 0], <int>[1, 1]], color: Colors.red);
    expect(block.cellCount, 3);
  });

  test('rotates clockwise', () {
    const block = Block(id: 'line', shape: <List<int>>[<int>[1, 1, 1]], color: Colors.blue);
    expect(block.rotateClockwise().shape, <List<int>>[<int>[1], <int>[1], <int>[1]]);
  });
}
