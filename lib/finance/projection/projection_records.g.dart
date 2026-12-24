// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projection_records.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetProjectionIncomeCollection on Isar {
  IsarCollection<ProjectionIncome> get projectionIncomes => this.collection();
}

const ProjectionIncomeSchema = CollectionSchema(
  name: r'ProjectionIncome',
  id: -2697667432410351901,
  properties: {
    r'amount': PropertySchema(id: 0, name: r'amount', type: IsarType.long),
    r'necessitiesPrefilled': PropertySchema(
      id: 1,
      name: r'necessitiesPrefilled',
      type: IsarType.bool,
    ),
  },

  estimateSize: _projectionIncomeEstimateSize,
  serialize: _projectionIncomeSerialize,
  deserialize: _projectionIncomeDeserialize,
  deserializeProp: _projectionIncomeDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _projectionIncomeGetId,
  getLinks: _projectionIncomeGetLinks,
  attach: _projectionIncomeAttach,
  version: '3.4.1',
);

int _projectionIncomeEstimateSize(
  ProjectionIncome object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _projectionIncomeSerialize(
  ProjectionIncome object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.amount);
  writer.writeBool(offsets[1], object.necessitiesPrefilled);
}

ProjectionIncome _projectionIncomeDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ProjectionIncome();
  object.amount = reader.readLongOrNull(offsets[0]);
  object.id = id;
  object.necessitiesPrefilled = reader.readBool(offsets[1]);
  return object;
}

P _projectionIncomeDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _projectionIncomeGetId(ProjectionIncome object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _projectionIncomeGetLinks(ProjectionIncome object) {
  return [];
}

void _projectionIncomeAttach(
  IsarCollection<dynamic> col,
  Id id,
  ProjectionIncome object,
) {
  object.id = id;
}

extension ProjectionIncomeQueryWhereSort
    on QueryBuilder<ProjectionIncome, ProjectionIncome, QWhere> {
  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ProjectionIncomeQueryWhere
    on QueryBuilder<ProjectionIncome, ProjectionIncome, QWhereClause> {
  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension ProjectionIncomeQueryFilter
    on QueryBuilder<ProjectionIncome, ProjectionIncome, QFilterCondition> {
  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  amountIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'amount'),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  amountIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'amount'),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  amountEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'amount', value: value),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  amountGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'amount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  amountLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'amount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  amountBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'amount',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterFilterCondition>
  necessitiesPrefilledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'necessitiesPrefilled',
          value: value,
        ),
      );
    });
  }
}

extension ProjectionIncomeQueryObject
    on QueryBuilder<ProjectionIncome, ProjectionIncome, QFilterCondition> {}

extension ProjectionIncomeQueryLinks
    on QueryBuilder<ProjectionIncome, ProjectionIncome, QFilterCondition> {}

extension ProjectionIncomeQuerySortBy
    on QueryBuilder<ProjectionIncome, ProjectionIncome, QSortBy> {
  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterSortBy>
  sortByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterSortBy>
  sortByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterSortBy>
  sortByNecessitiesPrefilled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'necessitiesPrefilled', Sort.asc);
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterSortBy>
  sortByNecessitiesPrefilledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'necessitiesPrefilled', Sort.desc);
    });
  }
}

extension ProjectionIncomeQuerySortThenBy
    on QueryBuilder<ProjectionIncome, ProjectionIncome, QSortThenBy> {
  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterSortBy>
  thenByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterSortBy>
  thenByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterSortBy>
  thenByNecessitiesPrefilled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'necessitiesPrefilled', Sort.asc);
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QAfterSortBy>
  thenByNecessitiesPrefilledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'necessitiesPrefilled', Sort.desc);
    });
  }
}

extension ProjectionIncomeQueryWhereDistinct
    on QueryBuilder<ProjectionIncome, ProjectionIncome, QDistinct> {
  QueryBuilder<ProjectionIncome, ProjectionIncome, QDistinct>
  distinctByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'amount');
    });
  }

  QueryBuilder<ProjectionIncome, ProjectionIncome, QDistinct>
  distinctByNecessitiesPrefilled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'necessitiesPrefilled');
    });
  }
}

extension ProjectionIncomeQueryProperty
    on QueryBuilder<ProjectionIncome, ProjectionIncome, QQueryProperty> {
  QueryBuilder<ProjectionIncome, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ProjectionIncome, int?, QQueryOperations> amountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'amount');
    });
  }

  QueryBuilder<ProjectionIncome, bool, QQueryOperations>
  necessitiesPrefilledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'necessitiesPrefilled');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetPlannedExpenseCollection on Isar {
  IsarCollection<PlannedExpense> get plannedExpenses => this.collection();
}

const PlannedExpenseSchema = CollectionSchema(
  name: r'PlannedExpense',
  id: 9058854183257629413,
  properties: {
    r'amount': PropertySchema(id: 0, name: r'amount', type: IsarType.long),
    r'category': PropertySchema(
      id: 1,
      name: r'category',
      type: IsarType.string,
      enumMap: _PlannedExpensecategoryEnumValueMap,
    ),
    r'description': PropertySchema(
      id: 2,
      name: r'description',
      type: IsarType.string,
    ),
    r'done': PropertySchema(id: 3, name: r'done', type: IsarType.bool),
    r'month': PropertySchema(id: 4, name: r'month', type: IsarType.long),
  },

  estimateSize: _plannedExpenseEstimateSize,
  serialize: _plannedExpenseSerialize,
  deserialize: _plannedExpenseDeserialize,
  deserializeProp: _plannedExpenseDeserializeProp,
  idName: r'id',
  indexes: {
    r'month': IndexSchema(
      id: -3594385961712742690,
      name: r'month',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'month',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _plannedExpenseGetId,
  getLinks: _plannedExpenseGetLinks,
  attach: _plannedExpenseAttach,
  version: '3.4.1',
);

int _plannedExpenseEstimateSize(
  PlannedExpense object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.category.name.length * 3;
  bytesCount += 3 + object.description.length * 3;
  return bytesCount;
}

void _plannedExpenseSerialize(
  PlannedExpense object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.amount);
  writer.writeString(offsets[1], object.category.name);
  writer.writeString(offsets[2], object.description);
  writer.writeBool(offsets[3], object.done);
  writer.writeLong(offsets[4], object.month);
}

PlannedExpense _plannedExpenseDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PlannedExpense();
  object.amount = reader.readLong(offsets[0]);
  object.category =
      _PlannedExpensecategoryValueEnumMap[reader.readStringOrNull(
        offsets[1],
      )] ??
      ProjectionCategory.necessities;
  object.description = reader.readString(offsets[2]);
  object.done = reader.readBool(offsets[3]);
  object.id = id;
  object.month = reader.readLong(offsets[4]);
  return object;
}

P _plannedExpenseDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (_PlannedExpensecategoryValueEnumMap[reader.readStringOrNull(
                offset,
              )] ??
              ProjectionCategory.necessities)
          as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _PlannedExpensecategoryEnumValueMap = {
  r'necessities': r'necessities',
  r'savinvestments': r'savinvestments',
  r'discretionary': r'discretionary',
};
const _PlannedExpensecategoryValueEnumMap = {
  r'necessities': ProjectionCategory.necessities,
  r'savinvestments': ProjectionCategory.savinvestments,
  r'discretionary': ProjectionCategory.discretionary,
};

Id _plannedExpenseGetId(PlannedExpense object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _plannedExpenseGetLinks(PlannedExpense object) {
  return [];
}

void _plannedExpenseAttach(
  IsarCollection<dynamic> col,
  Id id,
  PlannedExpense object,
) {
  object.id = id;
}

extension PlannedExpenseQueryWhereSort
    on QueryBuilder<PlannedExpense, PlannedExpense, QWhere> {
  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhere> anyMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'month'),
      );
    });
  }
}

extension PlannedExpenseQueryWhere
    on QueryBuilder<PlannedExpense, PlannedExpense, QWhereClause> {
  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhereClause> monthEqualTo(
    int month,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'month', value: [month]),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhereClause>
  monthNotEqualTo(int month) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'month',
                lower: [],
                upper: [month],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'month',
                lower: [month],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'month',
                lower: [month],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'month',
                lower: [],
                upper: [month],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhereClause>
  monthGreaterThan(int month, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'month',
          lower: [month],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhereClause> monthLessThan(
    int month, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'month',
          lower: [],
          upper: [month],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterWhereClause> monthBetween(
    int lowerMonth,
    int upperMonth, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'month',
          lower: [lowerMonth],
          includeLower: includeLower,
          upper: [upperMonth],
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension PlannedExpenseQueryFilter
    on QueryBuilder<PlannedExpense, PlannedExpense, QFilterCondition> {
  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  amountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'amount', value: value),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  amountGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'amount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  amountLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'amount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  amountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'amount',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  categoryEqualTo(ProjectionCategory value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  categoryGreaterThan(
    ProjectionCategory value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  categoryLessThan(
    ProjectionCategory value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  categoryBetween(
    ProjectionCategory lower,
    ProjectionCategory upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'category',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  categoryStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  categoryEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  categoryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  categoryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'category',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  categoryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'category', value: ''),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  categoryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'category', value: ''),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  descriptionEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  descriptionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  descriptionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  descriptionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'description',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  descriptionStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  descriptionEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  descriptionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  descriptionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'description',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  descriptionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'description', value: ''),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  descriptionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'description', value: ''),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  doneEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'done', value: value),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  monthEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'month', value: value),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  monthGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'month',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  monthLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'month',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterFilterCondition>
  monthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'month',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension PlannedExpenseQueryObject
    on QueryBuilder<PlannedExpense, PlannedExpense, QFilterCondition> {}

extension PlannedExpenseQueryLinks
    on QueryBuilder<PlannedExpense, PlannedExpense, QFilterCondition> {}

extension PlannedExpenseQuerySortBy
    on QueryBuilder<PlannedExpense, PlannedExpense, QSortBy> {
  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> sortByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy>
  sortByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> sortByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy>
  sortByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy>
  sortByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy>
  sortByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> sortByDone() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'done', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> sortByDoneDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'done', Sort.desc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> sortByMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'month', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> sortByMonthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'month', Sort.desc);
    });
  }
}

extension PlannedExpenseQuerySortThenBy
    on QueryBuilder<PlannedExpense, PlannedExpense, QSortThenBy> {
  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> thenByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy>
  thenByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> thenByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy>
  thenByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy>
  thenByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy>
  thenByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> thenByDone() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'done', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> thenByDoneDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'done', Sort.desc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> thenByMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'month', Sort.asc);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QAfterSortBy> thenByMonthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'month', Sort.desc);
    });
  }
}

extension PlannedExpenseQueryWhereDistinct
    on QueryBuilder<PlannedExpense, PlannedExpense, QDistinct> {
  QueryBuilder<PlannedExpense, PlannedExpense, QDistinct> distinctByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'amount');
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QDistinct> distinctByCategory({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'category', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QDistinct>
  distinctByDescription({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'description', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QDistinct> distinctByDone() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'done');
    });
  }

  QueryBuilder<PlannedExpense, PlannedExpense, QDistinct> distinctByMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'month');
    });
  }
}

extension PlannedExpenseQueryProperty
    on QueryBuilder<PlannedExpense, PlannedExpense, QQueryProperty> {
  QueryBuilder<PlannedExpense, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PlannedExpense, int, QQueryOperations> amountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'amount');
    });
  }

  QueryBuilder<PlannedExpense, ProjectionCategory, QQueryOperations>
  categoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'category');
    });
  }

  QueryBuilder<PlannedExpense, String, QQueryOperations> descriptionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'description');
    });
  }

  QueryBuilder<PlannedExpense, bool, QQueryOperations> doneProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'done');
    });
  }

  QueryBuilder<PlannedExpense, int, QQueryOperations> monthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'month');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetActiveProjectionCollection on Isar {
  IsarCollection<ActiveProjection> get activeProjections => this.collection();
}

const ActiveProjectionSchema = CollectionSchema(
  name: r'ActiveProjection',
  id: -8756327060725483834,
  properties: {
    r'document': PropertySchema(
      id: 0,
      name: r'document',
      type: IsarType.string,
    ),
    r'initialDocument': PropertySchema(
      id: 1,
      name: r'initialDocument',
      type: IsarType.string,
    ),
    r'lastReadableDocument': PropertySchema(
      id: 2,
      name: r'lastReadableDocument',
      type: IsarType.string,
    ),
    r'owner': PropertySchema(id: 3, name: r'owner', type: IsarType.string),
    r'recoveredLocally': PropertySchema(
      id: 4,
      name: r'recoveredLocally',
      type: IsarType.bool,
    ),
    r'unreadableDocument': PropertySchema(
      id: 5,
      name: r'unreadableDocument',
      type: IsarType.string,
    ),
  },

  estimateSize: _activeProjectionEstimateSize,
  serialize: _activeProjectionSerialize,
  deserialize: _activeProjectionDeserialize,
  deserializeProp: _activeProjectionDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _activeProjectionGetId,
  getLinks: _activeProjectionGetLinks,
  attach: _activeProjectionAttach,
  version: '3.4.1',
);

int _activeProjectionEstimateSize(
  ActiveProjection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.document.length * 3;
  bytesCount += 3 + object.initialDocument.length * 3;
  {
    final value = object.lastReadableDocument;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.owner;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.unreadableDocument;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _activeProjectionSerialize(
  ActiveProjection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.document);
  writer.writeString(offsets[1], object.initialDocument);
  writer.writeString(offsets[2], object.lastReadableDocument);
  writer.writeString(offsets[3], object.owner);
  writer.writeBool(offsets[4], object.recoveredLocally);
  writer.writeString(offsets[5], object.unreadableDocument);
}

ActiveProjection _activeProjectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ActiveProjection();
  object.document = reader.readString(offsets[0]);
  object.id = id;
  object.initialDocument = reader.readString(offsets[1]);
  object.lastReadableDocument = reader.readStringOrNull(offsets[2]);
  object.owner = reader.readStringOrNull(offsets[3]);
  object.recoveredLocally = reader.readBool(offsets[4]);
  object.unreadableDocument = reader.readStringOrNull(offsets[5]);
  return object;
}

P _activeProjectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _activeProjectionGetId(ActiveProjection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _activeProjectionGetLinks(ActiveProjection object) {
  return [];
}

void _activeProjectionAttach(
  IsarCollection<dynamic> col,
  Id id,
  ActiveProjection object,
) {
  object.id = id;
}

extension ActiveProjectionQueryWhereSort
    on QueryBuilder<ActiveProjection, ActiveProjection, QWhere> {
  QueryBuilder<ActiveProjection, ActiveProjection, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ActiveProjectionQueryWhere
    on QueryBuilder<ActiveProjection, ActiveProjection, QWhereClause> {
  QueryBuilder<ActiveProjection, ActiveProjection, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension ActiveProjectionQueryFilter
    on QueryBuilder<ActiveProjection, ActiveProjection, QFilterCondition> {
  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  documentEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'document',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  documentGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'document',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  documentLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'document',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  documentBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'document',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  documentStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'document',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  documentEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'document',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  documentContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'document',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  documentMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'document',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  documentIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'document', value: ''),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  documentIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'document', value: ''),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  initialDocumentEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'initialDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  initialDocumentGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'initialDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  initialDocumentLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'initialDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  initialDocumentBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'initialDocument',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  initialDocumentStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'initialDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  initialDocumentEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'initialDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  initialDocumentContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'initialDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  initialDocumentMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'initialDocument',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  initialDocumentIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'initialDocument', value: ''),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  initialDocumentIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'initialDocument', value: ''),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lastReadableDocument'),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lastReadableDocument'),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'lastReadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastReadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastReadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastReadableDocument',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'lastReadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'lastReadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'lastReadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'lastReadableDocument',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastReadableDocument', value: ''),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  lastReadableDocumentIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          property: r'lastReadableDocument',
          value: '',
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'owner'),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'owner'),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'owner',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'owner',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'owner',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'owner',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'owner',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'owner',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'owner',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'owner',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'owner', value: ''),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  ownerIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'owner', value: ''),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  recoveredLocallyEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'recoveredLocally', value: value),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'unreadableDocument'),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'unreadableDocument'),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'unreadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'unreadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'unreadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'unreadableDocument',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'unreadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'unreadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'unreadableDocument',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'unreadableDocument',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'unreadableDocument', value: ''),
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterFilterCondition>
  unreadableDocumentIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'unreadableDocument', value: ''),
      );
    });
  }
}

extension ActiveProjectionQueryObject
    on QueryBuilder<ActiveProjection, ActiveProjection, QFilterCondition> {}

extension ActiveProjectionQueryLinks
    on QueryBuilder<ActiveProjection, ActiveProjection, QFilterCondition> {}

extension ActiveProjectionQuerySortBy
    on QueryBuilder<ActiveProjection, ActiveProjection, QSortBy> {
  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByDocument() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'document', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByDocumentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'document', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByInitialDocument() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialDocument', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByInitialDocumentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialDocument', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByLastReadableDocument() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadableDocument', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByLastReadableDocumentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadableDocument', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy> sortByOwner() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'owner', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByOwnerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'owner', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByRecoveredLocally() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recoveredLocally', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByRecoveredLocallyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recoveredLocally', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByUnreadableDocument() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unreadableDocument', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  sortByUnreadableDocumentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unreadableDocument', Sort.desc);
    });
  }
}

extension ActiveProjectionQuerySortThenBy
    on QueryBuilder<ActiveProjection, ActiveProjection, QSortThenBy> {
  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByDocument() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'document', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByDocumentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'document', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByInitialDocument() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialDocument', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByInitialDocumentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialDocument', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByLastReadableDocument() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadableDocument', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByLastReadableDocumentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastReadableDocument', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy> thenByOwner() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'owner', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByOwnerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'owner', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByRecoveredLocally() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recoveredLocally', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByRecoveredLocallyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recoveredLocally', Sort.desc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByUnreadableDocument() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unreadableDocument', Sort.asc);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QAfterSortBy>
  thenByUnreadableDocumentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unreadableDocument', Sort.desc);
    });
  }
}

extension ActiveProjectionQueryWhereDistinct
    on QueryBuilder<ActiveProjection, ActiveProjection, QDistinct> {
  QueryBuilder<ActiveProjection, ActiveProjection, QDistinct>
  distinctByDocument({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'document', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QDistinct>
  distinctByInitialDocument({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'initialDocument',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QDistinct>
  distinctByLastReadableDocument({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'lastReadableDocument',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QDistinct> distinctByOwner({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'owner', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QDistinct>
  distinctByRecoveredLocally() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'recoveredLocally');
    });
  }

  QueryBuilder<ActiveProjection, ActiveProjection, QDistinct>
  distinctByUnreadableDocument({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'unreadableDocument',
        caseSensitive: caseSensitive,
      );
    });
  }
}

extension ActiveProjectionQueryProperty
    on QueryBuilder<ActiveProjection, ActiveProjection, QQueryProperty> {
  QueryBuilder<ActiveProjection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ActiveProjection, String, QQueryOperations> documentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'document');
    });
  }

  QueryBuilder<ActiveProjection, String, QQueryOperations>
  initialDocumentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'initialDocument');
    });
  }

  QueryBuilder<ActiveProjection, String?, QQueryOperations>
  lastReadableDocumentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastReadableDocument');
    });
  }

  QueryBuilder<ActiveProjection, String?, QQueryOperations> ownerProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'owner');
    });
  }

  QueryBuilder<ActiveProjection, bool, QQueryOperations>
  recoveredLocallyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'recoveredLocally');
    });
  }

  QueryBuilder<ActiveProjection, String?, QQueryOperations>
  unreadableDocumentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'unreadableDocument');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetProjectionMutationCollection on Isar {
  IsarCollection<ProjectionMutation> get projectionMutations =>
      this.collection();
}

const ProjectionMutationSchema = CollectionSchema(
  name: r'ProjectionMutation',
  id: 4762835957896273815,
  properties: {
    r'mutationId': PropertySchema(
      id: 0,
      name: r'mutationId',
      type: IsarType.string,
    ),
    r'patch': PropertySchema(id: 1, name: r'patch', type: IsarType.string),
  },

  estimateSize: _projectionMutationEstimateSize,
  serialize: _projectionMutationSerialize,
  deserialize: _projectionMutationDeserialize,
  deserializeProp: _projectionMutationDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _projectionMutationGetId,
  getLinks: _projectionMutationGetLinks,
  attach: _projectionMutationAttach,
  version: '3.4.1',
);

int _projectionMutationEstimateSize(
  ProjectionMutation object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.mutationId.length * 3;
  bytesCount += 3 + object.patch.length * 3;
  return bytesCount;
}

void _projectionMutationSerialize(
  ProjectionMutation object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.mutationId);
  writer.writeString(offsets[1], object.patch);
}

ProjectionMutation _projectionMutationDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ProjectionMutation();
  object.id = id;
  object.mutationId = reader.readString(offsets[0]);
  object.patch = reader.readString(offsets[1]);
  return object;
}

P _projectionMutationDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _projectionMutationGetId(ProjectionMutation object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _projectionMutationGetLinks(
  ProjectionMutation object,
) {
  return [];
}

void _projectionMutationAttach(
  IsarCollection<dynamic> col,
  Id id,
  ProjectionMutation object,
) {
  object.id = id;
}

extension ProjectionMutationQueryWhereSort
    on QueryBuilder<ProjectionMutation, ProjectionMutation, QWhere> {
  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ProjectionMutationQueryWhere
    on QueryBuilder<ProjectionMutation, ProjectionMutation, QWhereClause> {
  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterWhereClause>
  idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension ProjectionMutationQueryFilter
    on QueryBuilder<ProjectionMutation, ProjectionMutation, QFilterCondition> {
  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  mutationIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'mutationId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  mutationIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'mutationId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  mutationIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'mutationId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  mutationIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'mutationId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  mutationIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'mutationId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  mutationIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'mutationId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  mutationIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'mutationId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  mutationIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'mutationId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  mutationIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'mutationId', value: ''),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  mutationIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'mutationId', value: ''),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  patchEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'patch',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  patchGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'patch',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  patchLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'patch',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  patchBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'patch',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  patchStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'patch',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  patchEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'patch',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  patchContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'patch',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  patchMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'patch',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  patchIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'patch', value: ''),
      );
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterFilterCondition>
  patchIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'patch', value: ''),
      );
    });
  }
}

extension ProjectionMutationQueryObject
    on QueryBuilder<ProjectionMutation, ProjectionMutation, QFilterCondition> {}

extension ProjectionMutationQueryLinks
    on QueryBuilder<ProjectionMutation, ProjectionMutation, QFilterCondition> {}

extension ProjectionMutationQuerySortBy
    on QueryBuilder<ProjectionMutation, ProjectionMutation, QSortBy> {
  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterSortBy>
  sortByMutationId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationId', Sort.asc);
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterSortBy>
  sortByMutationIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationId', Sort.desc);
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterSortBy>
  sortByPatch() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'patch', Sort.asc);
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterSortBy>
  sortByPatchDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'patch', Sort.desc);
    });
  }
}

extension ProjectionMutationQuerySortThenBy
    on QueryBuilder<ProjectionMutation, ProjectionMutation, QSortThenBy> {
  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterSortBy>
  thenByMutationId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationId', Sort.asc);
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterSortBy>
  thenByMutationIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationId', Sort.desc);
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterSortBy>
  thenByPatch() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'patch', Sort.asc);
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QAfterSortBy>
  thenByPatchDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'patch', Sort.desc);
    });
  }
}

extension ProjectionMutationQueryWhereDistinct
    on QueryBuilder<ProjectionMutation, ProjectionMutation, QDistinct> {
  QueryBuilder<ProjectionMutation, ProjectionMutation, QDistinct>
  distinctByMutationId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mutationId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProjectionMutation, ProjectionMutation, QDistinct>
  distinctByPatch({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'patch', caseSensitive: caseSensitive);
    });
  }
}

extension ProjectionMutationQueryProperty
    on QueryBuilder<ProjectionMutation, ProjectionMutation, QQueryProperty> {
  QueryBuilder<ProjectionMutation, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ProjectionMutation, String, QQueryOperations>
  mutationIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mutationId');
    });
  }

  QueryBuilder<ProjectionMutation, String, QQueryOperations> patchProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'patch');
    });
  }
}
