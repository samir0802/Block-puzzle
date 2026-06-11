import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../settings/presentation/screens/settings_screen.dart';
import '../cubit/game_cubit.dart';
import '../cubit/game_state.dart';
import '../widgets/block_tray_widget.dart';
import '../widgets/game_board_widget.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  static const routeName = '/game';

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<GameCubit>().startGame());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GameCubit, GameState>(
      listener: (context, state) {
        final message = state.message;
        if (message != null) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Block Puzzle Mania'),
            actions: <Widget>[
              IconButton(onPressed: () => context.read<GameCubit>().revealHint(), icon: const Icon(Icons.lightbulb_outline)),
              IconButton(onPressed: () => Navigator.of(context).pushNamed(SettingsScreen.routeName), icon: const Icon(Icons.settings)),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      _Score(label: 'Score', value: state.score),
                      _Score(label: 'Best', value: state.highScore),
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: GameBoardWidget(
                        grid: state.grid,
                        hint: state.hint,
                        onBlockDropped: (block, row, column) => context.read<GameCubit>().placeBlock(block, row, column),
                      ),
                    ),
                  ),
                ),
                if (state.status == GameStatus.gameOver)
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Wrap(spacing: 12, children: <Widget>[
                      FilledButton(onPressed: state.hasUsedRevive ? null : () => context.read<GameCubit>().reviveGame(), child: const Text('Extra Life')),
                      OutlinedButton(onPressed: () => context.read<GameCubit>().startGame(), child: const Text('New Game')),
                    ]),
                  ),
                BlockTrayWidget(blocks: state.trayBlocks),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Score extends StatelessWidget {
  const _Score({required this.label, required this.value});
  final String label;
  final int value;
  @override
  Widget build(BuildContext context) => Column(children: <Widget>[Text(label), Text('$value', style: Theme.of(context).textTheme.headlineMedium)]);
}
