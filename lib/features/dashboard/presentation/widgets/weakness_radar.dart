import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/chess_mind_colors.dart';
import '../../application/dashboard_provider.dart';

class WeaknessRadarWidget extends ConsumerWidget {
  const WeaknessRadarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weakness = ref.watch(weaknessRadarSelector);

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
          Text(
            'Weakness Analysis',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          if (weakness == null)
            const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          else
            AspectRatio(
              aspectRatio: 1,
              child: _RadarChart(weakness: weakness),
            ),
          const SizedBox(height: 16),
          _buildLegend(),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: [
        _LegendItem(color: ChessMindColors.info, label: 'Tactics'),
        _LegendItem(color: ChessMindColors.success, label: 'Strategy'),
        _LegendItem(color: ChessMindColors.warning, label: 'Endgame'),
        _LegendItem(color: ChessMindColors.accentGold, label: 'Opening'),
        _LegendItem(color: ChessMindColors.error, label: 'Calculation'),
        _LegendItem(color: ChessMindColors.blunder, label: 'Time Mgmt'),
      ],
    );
  }
}

class _RadarChart extends StatelessWidget {
  final WeaknessArea weakness;

  const _RadarChart({required this.weakness});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.infinite,
      painter: _RadarChartPainter(weakness: weakness),
    );
  }
}

class _RadarChartPainter extends CustomPainter {
  final WeaknessArea weakness;

  _RadarChartPainter({required this.weakness});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 40;

    // Draw grid circles
    final gridPaint = Paint()
      ..color = ChessMindColors.glassWhite.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = 1; i <= 4; i++) {
      canvas.drawCircle(center, radius * i / 4, gridPaint);
    }

    // Draw axes
    final axisPaint = Paint()
      ..color = ChessMindColors.glassWhite.withOpacity(0.2)
      ..strokeWidth = 1;

    final labels = ['Tactics', 'Strategy', 'Endgame', 'Opening', 'Calc', 'Time'];
    final values = [
      weakness.tactics / 100,
      weakness.strategy / 100,
      weakness.endgame / 100,
      weakness.opening / 100,
      weakness.calculation / 100,
      weakness.timeManagement / 100,
    ];

    final colors = [
      ChessMindColors.info,
      ChessMindColors.success,
      ChessMindColors.warning,
      ChessMindColors.accentGold,
      ChessMindColors.error,
      ChessMindColors.blunder,
    ];

    for (int i = 0; i < 6; i++) {
      final angle = (i * 60 - 90) * math.pi / 180;
      final endPoint = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      canvas.drawLine(center, endPoint, axisPaint);

      // Draw label
      final labelPoint = Offset(
        center.dx + (radius + 20) * math.cos(angle),
        center.dy + (radius + 20) * math.sin(angle),
      );
      
      // Draw data point
      final dataPoint = Offset(
        center.dx + radius * values[i] * math.cos(angle),
        center.dy + radius * values[i] * math.sin(angle),
      );

      canvas.drawCircle(dataPoint, 6, Paint()..color = colors[i]);
    }

    // Draw filled area
    final path = Path();
    for (int i = 0; i < 6; i++) {
      final angle = (i * 60 - 90) * math.pi / 180;
      final point = Offset(
        center.dx + radius * values[i] * math.cos(angle),
        center.dy + radius * values[i] * math.sin(angle),
      );
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    path.close();

    final fillPaint = Paint()
      ..color = ChessMindColors.accentGold.withOpacity(0.2)
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = ChessMindColors.accentGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _RadarChartPainter oldDelegate) => true;
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: ChessMindColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
