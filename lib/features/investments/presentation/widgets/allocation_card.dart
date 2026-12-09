import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:lar_em_dia/core/money/rates.dart';
import 'package:lar_em_dia/core/widgets/money_text.dart';
import 'package:lar_em_dia/features/investments/domain/net_worth.dart';
import 'package:lar_em_dia/features/investments/presentation/widgets/investment_labels.dart';
import 'package:lar_em_dia/l10n/gen/app_localizations.dart';

class AllocationCard extends StatelessWidget {
  const new({required this.allocation, super.key});

  final List<AllocationSlice> allocation;

  static Color colorOf(ColorScheme colors, AllocationGroup group) =>
      switch (group) {
        AllocationGroup.nationalStocks => colors.primary,
        AllocationGroup.fiis => Colors.amber.shade600,
        AllocationGroup.etfs => Colors.teal.shade400,
        AllocationGroup.internationalStocks => Colors.indigo.shade300,
        AllocationGroup.crypto => Colors.deepOrange.shade400,
        AllocationGroup.fixedIncome => Colors.green.shade500,
        AllocationGroup.pension => Colors.purple.shade300,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      key: const Key('investments_allocation'),
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.wealthAllocationTitle, style: theme.textTheme.titleSmall),
            Text(
              l10n.wealthAllocationSubtitle,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 24,
              runSpacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox.square(
                  dimension: 140,
                  child: Semantics(
                    label: l10n.wealthAllocationChart,
                    child: PieChart(
                      PieChartData(
                        centerSpaceRadius: 36,
                        sectionsSpace: 2,
                        sections: [
                          for (final slice in allocation)
                            PieChartSectionData(
                              value: slice.valueCents.toDouble(),
                              color: colorOf(theme.colorScheme, slice.group),
                              radius: 32,
                              showTitle: false,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final slice in allocation)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.circle,
                              size: 10,
                              color: colorOf(theme.colorScheme, slice.group),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${slice.group.label(l10n)} '
                              '${Rates.percentFromBps(slice.shareBps)} · ',
                            ),
                            MoneyText(slice.valueCents),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
