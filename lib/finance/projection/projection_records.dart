import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

part 'projection_records.g.dart';

enum ProjectionCategory {
  necessities('Necessities'),
  savinvestments('Savinvestments'),
  discretionary('Discretionary');

  const ProjectionCategory(this.label);
  final String label;
}

@collection
class ProjectionIncome {
  late Id id;
  int? amount;
  bool necessitiesPrefilled = false;
}

@collection
class PlannedExpense {
  Id id = Isar.autoIncrement;

  @Index()
  late int month;

  @Enumerated(EnumType.name)
  late ProjectionCategory category;

  late String description;
  late int amount;
  bool done = false;
}

Future<Isar>? _opening;

const defaultNecessities = [
  ('Ammi', 5000),
  ('Balance', 600),
  ('Elec Bill', 10000),
  ('Gas Bill', 5000),
  ('Petrol', 2500),
  ('Donation', 2000),
];

@collection
class ActiveProjection {
  Id id = 1;
  late String document;
  late String initialDocument;
  String? owner;
}

@collection
class ProjectionMutation {
  Id id = Isar.autoIncrement;
  late String mutationId;
  late String patch;
}

Future<Isar> openProjection() async {
  try {
    return await (_opening ??= _open());
  } catch (_) {
    _opening = null;
    rethrow;
  }
}

Future<Isar> _open() async {
  final directory = await getApplicationSupportDirectory();
  return Isar.open(
    [
      ProjectionIncomeSchema,
      PlannedExpenseSchema,
      ActiveProjectionSchema,
      ProjectionMutationSchema,
    ],
    directory: directory.path,
    name: 'stash_projection',
    inspector: false,
  );
}
