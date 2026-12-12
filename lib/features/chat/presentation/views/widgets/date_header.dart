import 'package:chat_app/core/resources/app_colors.dart';
import 'package:chat_app/core/utils/date_utils.dart';
import 'package:chat_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateHeader extends StatelessWidget {
  final DateTime date;
  final DateTime? now;
  const DateHeader({super.key, required this.date, this.now});

  String _label(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final current = now ?? DateTime.now();
    if (AppDateUtils.isSameDay(date, current)) return localizations.today;
    if (AppDateUtils.isYesterday(date, current)) return localizations.yesterday;
    final locale = Localizations.localeOf(context).toString();
    return DateFormat('d MMMM yyyy', locale).format(date.toLocal());
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 0.04 * width,
          vertical: 0.005 * height,
        ),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: AppColors.greyColor.withOpacity(0.15),
          borderRadius: BorderRadius.circular(0.05 * width),
        ),
        child: Text(
          _label(context),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13),
        ),
      ),
    );
  }
}
