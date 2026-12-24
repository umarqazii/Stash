import 'package:flutter_test/flutter_test.dart';
import 'package:stash/bike/petrol_cycle.dart';

void main() {
  test('cycle estimates and overrides propagate into mileage and cost', () {
    final row = PetrolCycle()
      ..fillingDate = DateTime(2026, 1, 1)
      ..fillingKm = 1000
      ..litres = 8
      ..price = 250
      ..station = 'Station';
    var stats = CycleFigures(row, 45, DateTime(2026, 1, 12));
    expect(stats.estimate, 1337.5);
    expect(stats.cost, 2000);
    expect(stats.days, 11);
    expect(stats.average, isNull);
    row.actualEnd = 1300;
    stats = CycleFigures(row, 45, DateTime(2026, 1, 12));
    expect(stats.travelled, 300);
    expect(stats.average, 40);
    expect(stats.remaining, 37.5);
    expect(stats.costPerKm, closeTo(2000 / 300, .0001));
    row.costOverride = 1500;
    row.travelledOverride = 375;
    row.estimateOverride = 1400;
    stats = CycleFigures(row, 45, DateTime(2026, 1, 12));
    expect(stats.average, 50);
    expect(stats.costPerKm, 4);
    expect(stats.remaining, 100);
    final next = PetrolCycle()
      ..fillingDate = DateTime(2026, 1, 12)
      ..fillingKm = 1300
      ..litres = 8
      ..price = 250;
    expect(CycleFigures(next, stats.average!, DateTime(2026, 1, 14)).estimate, 1675);
  });
}
