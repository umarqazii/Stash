import 'package:isar_community/isar.dart';

import '../services/local_database.dart';

part 'petrol_cycle.g.dart';

@collection
class PetrolCycle {
  Id id = Isar.autoIncrement;
  @Index()
  String? syncId;
  late DateTime fillingDate;
  late double fillingKm;
  late double litres;
  late double price;
  late String station;
  double? actualEnd;
  double? costOverride;
  double? daysOverride;
  double? estimateOverride;
  double? travelledOverride;
  double? averageOverride;
  double? costPerKmOverride;
  double? remainingOverride;
}

@collection
class BikeSyncState {
  Id id = 1;
  late String initialDocument;
  String? owner;
}

@collection
class BikeMutation {
  Id id = Isar.autoIncrement;
  late String mutationId;
  late String patch;
}

class CycleFigures {
  CycleFigures(PetrolCycle cycle, double previousAverage, DateTime endDate) {
    cost = cycle.costOverride ?? cycle.litres * cycle.price;
    final start = DateTime.utc(
      cycle.fillingDate.year,
      cycle.fillingDate.month,
      cycle.fillingDate.day,
    );
    final end = DateTime.utc(endDate.year, endDate.month, endDate.day);
    days = cycle.daysOverride ?? end.difference(start).inDays.toDouble();
    estimate =
        cycle.estimateOverride ?? cycle.fillingKm + 7.5 * previousAverage;
    travelled =
        cycle.travelledOverride ??
        (cycle.actualEnd == null ? null : cycle.actualEnd! - cycle.fillingKm);
    average =
        cycle.averageOverride ?? (travelled == null ? null : travelled! / 7.5);
    costPerKm =
        cycle.costPerKmOverride ??
        (travelled == null || travelled! <= 0 ? null : cost / travelled!);
    remaining =
        cycle.remainingOverride ??
        estimate - (cycle.actualEnd ?? cycle.fillingKm);
  }

  late final double cost;
  late final double days;
  late final double estimate;
  late final double? travelled;
  late final double? average;
  late final double? costPerKm;
  late final double remaining;
}

final _database = LocalDatabase('stash_bike', [
  PetrolCycleSchema,
  BikeSyncStateSchema,
  BikeMutationSchema,
]);

Future<Isar> openBike() => _database.open();
