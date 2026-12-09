import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lar_em_dia/core/routing/app_router.dart';
import 'package:lar_em_dia/core/state/load_state.dart';
import 'package:lar_em_dia/core/widgets/money_text.dart';
import 'package:lar_em_dia/features/reserve/domain/reserve.dart';
import 'package:lar_em_dia/features/reserve/presentation/cubits/reserve_cubits.dart';
import 'package:lar_em_dia/features/reserve/presentation/pages/reserve_page.dart';
import 'package:lar_em_dia/features/reserve/presentation/widgets/reserve_labels.dart';
import 'package:lar_em_dia/l10n/gen/app_localizations.dart';

class FundsSection extends StatelessWidget {
  const new({this.padding = EdgeInsets.zero, super.key});

  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<FundsCubit, LoadState<FundSummary>>(
        builder: (context, state) => switch (state) {
          Loaded(:final value) => Padding(
            padding: padding,
            child: _FundsCard(summary: value),
          ),
          _ => const SizedBox.shrink(),
        },
      );
}

class _FundsCard extends StatelessWidget {
  const new({required this.summary});

  final FundSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      key: const Key('funds_card'),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.account_balance_outlined,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.fundsTitle,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                TextButton.icon(
                  key: const Key('funds_add'),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.fundsAdd),
                  onPressed: () =>
                      unawaited(openReserveForm(context, AppRoutes.fundForm)),
                ),
              ],
            ),
            if (summary.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 4, 8, 8),
                child: Text(l10n.fundsEmpty, style: theme.textTheme.bodyMedium),
              )
            else ...[
              Text(l10n.fundsTotal, style: theme.textTheme.labelMedium),
              MoneyText(
                summary.totals.netCents,
                style: theme.textTheme.titleLarge,
              ),
              for (final account in summary.accounts)
                ListTile(
                  key: Key('fund_${account.id}'),
                  contentPadding: const EdgeInsets.only(right: 8),
                  title: Text(account.name),
                  subtitle: Text(account.description(l10n)),
                  trailing: MoneyText(account.value.netCents),
                  onTap: () =>
                      unawaited(context.push<void>(AppRoutes.fund(account.id))),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
