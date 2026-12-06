import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/money_formatter.dart';
import '../../domain/entities/metric_value.dart';

/// Renders whatever report metrics are registered. Adding a metric in the
/// domain needs no change here: tiles keep a minimum width and wrap onto
/// more rows instead of shrinking.
class MetricTiles extends StatelessWidget {
  const MetricTiles({super.key, required this.metrics});

  final List<MetricResult> metrics;

  static const minTileWidth = 88.0;

  @override
  Widget build(BuildContext context) {
    if (metrics.isEmpty) return const SizedBox.shrink();
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final perRow = (constraints.maxWidth ~/ minTileWidth).clamp(
              1,
              metrics.length,
            );
            final tileWidth = constraints.maxWidth / perRow;
            return Wrap(
              runSpacing: 12,
              children: [
                for (final metric in metrics)
                  SizedBox(
                    width: tileWidth,
                    child: _MetricTile(metric: metric),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.metric});

  final MetricResult metric;

  @override
  Widget build(BuildContext context) {
    final formatter = context.read<MoneyFormatter>();
    final theme = Theme.of(context);
    final (text, hint) = switch (metric.value) {
      MoneyMetric(:final amount) => (formatter.format(amount), null),
      RatioMetric(:final value) => ('${(value * 100).round()}%', null),
      CountMetric(:final value) => ('$value', null),
      NotAvailableMetric(:final reason) => ('–', reason),
    };
    return Tooltip(
      message: hint ?? '',
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(text, style: theme.textTheme.titleMedium),
          ),
          const SizedBox(height: 4),
          Text(
            metric.label,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
