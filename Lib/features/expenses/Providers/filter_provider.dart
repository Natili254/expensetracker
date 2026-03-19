import 'package:flutter_riverpod/flutter_riverpod.dart';

enum DateFilter { today, week, month, all }

final dateFilterProvider = StateProvider<DateFilter>((ref) => DateFilter.month);