import 'package:flutter/material.dart';
import '../../../core/theme/chess_mind_colors.dart';

class EloCard extends StatelessWidget {
  final int currentElo;
  final int targetElo;
  final List<EloHistoryPoint> history;

  const EloCard({
    super.key,
    required this.currentElo,
    required this.targetElo,
    required this.history,
  });

  @override
  Widget build(BuildContext context) {
    final progress = ((currentElo - 1000) / (targetElo - 1000)).clamp(0.0, 1.0);
    final difference = targetElo - currentElo;

    return Container(
      decoration: BoxDecoration(
        gradient: ChessMindColors.primaryGradient,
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Elo',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: ChessMindColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    currentElo.toString(),
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: ChessMindColors.accentGold,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: ChessMindColors.accentGold.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Target: $targetElo',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: ChessMindColors.accentGold,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: ChessMindColors.glassWhite.withOpacity(0.1),
              valueColor: const AlwaysStoppedAnimation<Color>(ChessMindColors.accentGold),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${(progress * 100).toStringAsFixed(1)}% to target',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: ChessMindColors.textMuted,
                ),
              ),
              Text(
                '$difference points to go',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: ChessMindColors.textSecondary,
                ),
              ),
            ],
          ),
          if (history.isNotEmpty) ...[
            const SizedBox(height: 16),
            SizedBox(
              height: 60,
              child: _buildMiniChart(history),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMiniChart(List<EloHistoryPoint> history) {
    final recentHistory = history.takeLast(14).toList();
    
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;
        
        if (recentHistory.isEmpty) return const SizedBox.shrink();

        final minElo = recentHistory.map((e) => e.elo).min.toDouble();
        final maxElo = recentHistory.map((e) => e.elo).max.toDouble();
        final range = (maxElo - minElo).clamp(50, double.infinity);

        return CustomPaint(
          size: Size(width, height),
          painter: _ChartPainter(
            history: recentHistory,
            minElo: minElo,
            maxElo: maxElo,
            range: range,
          ),
        );
      },
    );
  }
}

class _ChartPainter extends CustomPainter {
  final List<EloHistoryPoint> history;
  final double minElo;
  final double maxElo;
  final double range;

  _ChartPainter({
    required this.history,
    required this.minElo,
    required this.maxElo,
    required this.range,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = ChessMindColors.accentGold
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    
    for (int i = 0; i < history.length; i++) {
      final x = (i / (history.length - 1)) * size.width;
      final y = size.height - ((history[i].elo - minElo) / range) * size.height;
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);

    // Draw gradient fill
    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          ChessMindColors.accentGold.withOpacity(0.3),
          ChessMindColors.accentGold.withOpacity(0.0),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final fillPath = Path.from(path);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant _ChartPainter oldDelegate) => true;
}

class EloHistoryPoint {
  final DateTime date;
  final int elo;

  const EloHistoryPoint({required this.date, required this.elo});
}
