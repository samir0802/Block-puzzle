import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/block.dart';

class GameBoardWidget extends StatelessWidget {
  const GameBoardWidget({super.key, required this.grid, required this.onBlockDropped, this.hint});
  final List<List<Color?>> grid;
  final void Function(Block block, int row, int column) onBlockDropped;
  final GridPoint? hint;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cellSize = constraints.maxWidth / AppConstants.gridColumns;
          return DragTarget<Block>(
            onAcceptWithDetails: (details) {
              final box = context.findRenderObject() as RenderBox?;
              if (box == null) return;
              final local = box.globalToLocal(details.offset);
              final row = (local.dy / cellSize).floor();
              final column = (local.dx / cellSize).floor();
              onBlockDropped(details.data, row, column);
            },
            builder: (context, _, __) => CustomPaint(
              painter: _BoardPainter(grid: grid, hint: hint, scheme: Theme.of(context).colorScheme),
              child: const SizedBox.expand(),
            ),
          );
        },
      ),
    );
  }
}

class _BoardPainter extends CustomPainter {
  const _BoardPainter({required this.grid, required this.scheme, this.hint});
  final List<List<Color?>> grid;
  final ColorScheme scheme;
  final GridPoint? hint;

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / AppConstants.gridColumns;
    final background = Paint()..color = scheme.surfaceContainerHighest.withOpacity(0.45);
    final border = Paint()
      ..color = scheme.outline.withOpacity(0.28)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final hintPaint = Paint()..color = scheme.primary.withOpacity(0.22);

    for (var row = 0; row < AppConstants.gridRows; row++) {
      for (var column = 0; column < AppConstants.gridColumns; column++) {
        final rect = Rect.fromLTWH(column * cell + 2, row * cell + 2, cell - 4, cell - 4);
        canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(8)), background);
        if (hint?.row == row && hint?.column == column) canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(8)), hintPaint);
        final color = grid[row][column];
        if (color != null) {
          final paint = Paint()..color = color;
          canvas.drawRRect(RRect.fromRectAndRadius(rect.deflate(2), const Radius.circular(8)), paint);
        }
        canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(8)), border);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BoardPainter oldDelegate) => oldDelegate.grid != grid || oldDelegate.hint != hint || oldDelegate.scheme != scheme;
}
