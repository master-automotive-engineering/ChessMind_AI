import 'package:flutter/material.dart';
import '../../../../core/theme/chess_mind_colors.dart';
import '../../domain/models/user_stats.dart';

class RecentGamesWidget extends StatelessWidget {
  final List<RecentGame> games;

  const RecentGamesWidget({super.key, required this.games});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ChessMindColors.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: ChessMindColors.glassWhite.withOpacity(0.1),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Games',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (games.isEmpty)
            const _EmptyGames()
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: games.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                return _GameTile(game: games[index]);
              },
            ),
        ],
      ),
    );
  }
}

class _GameTile extends StatelessWidget {
  final RecentGame game;

  const _GameTile({required this.game});

  @override
  Widget build(BuildContext context) {
    Color resultColor;
    String resultText;
    IconData resultIcon;

    switch (game.result) {
      case GameResult.win:
        resultColor = ChessMindColors.success;
        resultText = 'Win';
        resultIcon = Icons.check_circle;
        break;
      case GameResult.loss:
        resultColor = ChessMindColors.error;
        resultText = 'Loss';
        resultIcon = Icons.cancel;
        break;
      case GameResult.draw:
        resultColor = ChessMindColors.warning;
        resultText = 'Draw';
        resultIcon = Icons.remove_circle;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ChessMindColors.surfaceElevated,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Result indicator
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: resultColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          // Piece color indicator
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: game.isWhite ? Colors.white : Colors.black,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ChessMindColors.glassWhite.withOpacity(0.2)),
            ),
            child: Icon(
              Icons.chess_pawn,
              size: 20,
              color: game.isWhite ? Colors.black : Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          // Game info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      game.opponent,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: ChessMindColors.glassWhite.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '${game.opponentElo}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: ChessMindColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  game.opening,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: ChessMindColors.textMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          // Accuracy and result
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    resultIcon,
                    size: 16,
                    color: resultColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    resultText,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: resultColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${game.accuracy}% acc',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: _getAccuracyColor(game.accuracy),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getAccuracyColor(int accuracy) {
    if (accuracy >= 90) return ChessMindColors.excellent;
    if (accuracy >= 80) return ChessMindColors.good;
    if (accuracy >= 70) return ChessMindColors.interesting;
    if (accuracy >= 60) return ChessMindColors.dubious;
    return ChessMindColors.mistake;
  }
}

class _EmptyGames extends StatelessWidget {
  const _EmptyGames();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Icon(
            Icons.chess,
            size: 48,
            color: ChessMindColors.textMuted,
          ),
          const SizedBox(height: 12),
          Text(
            'No recent games',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: ChessMindColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.play_arrow),
            label: const Text('Play a Game'),
          ),
        ],
      ),
    );
  }
}
