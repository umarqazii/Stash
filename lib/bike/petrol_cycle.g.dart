// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'petrol_cycle.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetPetrolCycleCollection on Isar {
  IsarCollection<PetrolCycle> get petrolCycles => this.collection();
}

const PetrolCycleSchema = CollectionSchema(
  name: r'PetrolCycle',
  id: 7607393612683599793,
  properties: {
    r'actualEnd': PropertySchema(
      id: 0,
      name: r'actualEnd',
      type: IsarType.double,
    ),
    r'averageOverride': PropertySchema(
      id: 1,
      name: r'averageOverride',
      type: IsarType.double,
    ),
    r'costOverride': PropertySchema(
      id: 2,
      name: r'costOverride',
      type: IsarType.double,
    ),
    r'costPerKmOverride': PropertySchema(
      id: 3,
      name: r'costPerKmOverride',
      type: IsarType.double,
    ),
    r'daysOverride': PropertySchema(
      id: 4,
      name: r'daysOverride',
      type: IsarType.double,
    ),
    r'estimateOverride': PropertySchema(
      id: 5,
      name: r'estimateOverride',
      type: IsarType.double,
    ),
    r'fillingDate': PropertySchema(
      id: 6,
      name: r'fillingDate',
      type: IsarType.dateTime,
    ),
    r'fillingKm': PropertySchema(
      id: 7,
      name: r'fillingKm',
      type: IsarType.double,
    ),
    r'litres': PropertySchema(id: 8, name: r'litres', type: IsarType.double),
    r'price': PropertySchema(id: 9, name: r'price', type: IsarType.double),
    r'remainingOverride': PropertySchema(
      id: 10,
      name: r'remainingOverride',
      type: IsarType.double,
    ),
    r'station': PropertySchema(id: 11, name: r'station', type: IsarType.string),
    r'syncId': PropertySchema(id: 12, name: r'syncId', type: IsarType.string),
    r'travelledOverride': PropertySchema(
      id: 13,
      name: r'travelledOverride',
      type: IsarType.double,
    ),
  },

  estimateSize: _petrolCycleEstimateSize,
  serialize: _petrolCycleSerialize,
  deserialize: _petrolCycleDeserialize,
  deserializeProp: _petrolCycleDeserializeProp,
  idName: r'id',
  indexes: {
    r'syncId': IndexSchema(
      id: 7538593479801827566,
      name: r'syncId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'syncId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _petrolCycleGetId,
  getLinks: _petrolCycleGetLinks,
  attach: _petrolCycleAttach,
  version: '3.4.1',
);

int _petrolCycleEstimateSize(
  PetrolCycle object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.station.length * 3;
  {
    final value = object.syncId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _petrolCycleSerialize(
  PetrolCycle object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.actualEnd);
  writer.writeDouble(offsets[1], object.averageOverride);
  writer.writeDouble(offsets[2], object.costOverride);
  writer.writeDouble(offsets[3], object.costPerKmOverride);
  writer.writeDouble(offsets[4], object.daysOverride);
  writer.writeDouble(offsets[5], object.estimateOverride);
  writer.writeDateTime(offsets[6], object.fillingDate);
  writer.writeDouble(offsets[7], object.fillingKm);
  writer.writeDouble(offsets[8], object.litres);
  writer.writeDouble(offsets[9], object.price);
  writer.writeDouble(offsets[10], object.remainingOverride);
  writer.writeString(offsets[11], object.station);
  writer.writeString(offsets[12], object.syncId);
  writer.writeDouble(offsets[13], object.travelledOverride);
}

PetrolCycle _petrolCycleDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PetrolCycle();
  object.actualEnd = reader.readDoubleOrNull(offsets[0]);
  object.averageOverride = reader.readDoubleOrNull(offsets[1]);
  object.costOverride = reader.readDoubleOrNull(offsets[2]);
  object.costPerKmOverride = reader.readDoubleOrNull(offsets[3]);
  object.daysOverride = reader.readDoubleOrNull(offsets[4]);
  object.estimateOverride = reader.readDoubleOrNull(offsets[5]);
  object.fillingDate = reader.readDateTime(offsets[6]);
  object.fillingKm = reader.readDouble(offsets[7]);
  object.id = id;
  object.litres = reader.readDouble(offsets[8]);
  object.price = reader.readDouble(offsets[9]);
  object.remainingOverride = reader.readDoubleOrNull(offsets[10]);
  object.station = reader.readString(offsets[11]);
  object.syncId = reader.readStringOrNull(offsets[12]);
  object.travelledOverride = reader.readDoubleOrNull(offsets[13]);
  return object;
}

P _petrolCycleDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDoubleOrNull(offset)) as P;
    case 1:
      return (reader.readDoubleOrNull(offset)) as P;
    case 2:
      return (reader.readDoubleOrNull(offset)) as P;
    case 3:
      return (reader.readDoubleOrNull(offset)) as P;
    case 4:
      return (reader.readDoubleOrNull(offset)) as P;
    case 5:
      return (reader.readDoubleOrNull(offset)) as P;
    case 6:
      return (reader.readDateTime(offset)) as P;
    case 7:
      return (reader.readDouble(offset)) as P;
    case 8:
      return (reader.readDouble(offset)) as P;
    case 9:
      return (reader.readDouble(offset)) as P;
    case 10:
      return (reader.readDoubleOrNull(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readStringOrNull(offset)) as P;
    case 13:
      return (reader.readDoubleOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _petrolCycleGetId(PetrolCycle object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _petrolCycleGetLinks(PetrolCycle object) {
  return [];
}

void _petrolCycleAttach(
  IsarCollection<dynamic> col,
  Id id,
  PetrolCycle object,
) {
  object.id = id;
}

extension PetrolCycleQueryWhereSort
    on QueryBuilder<PetrolCycle, PetrolCycle, QWhere> {
  QueryBuilder<PetrolCycle, PetrolCycle, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PetrolCycleQueryWhere
    on QueryBuilder<PetrolCycle, PetrolCycle, QWhereClause> {
  QueryBuilder<PetrolCycle, PetrolCycle, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterWhereClause> idBetween(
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

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterWhereClause> syncIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'syncId', value: [null]),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterWhereClause> syncIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'syncId',
          lower: [null],
          includeLower: false,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterWhereClause> syncIdEqualTo(
    String? syncId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'syncId', value: [syncId]),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterWhereClause> syncIdNotEqualTo(
    String? syncId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'syncId',
                lower: [],
                upper: [syncId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'syncId',
                lower: [syncId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'syncId',
                lower: [syncId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'syncId',
                lower: [],
                upper: [syncId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension PetrolCycleQueryFilter
    on QueryBuilder<PetrolCycle, PetrolCycle, QFilterCondition> {
  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  actualEndIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'actualEnd'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  actualEndIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'actualEnd'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  actualEndEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'actualEnd',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  actualEndGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'actualEnd',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  actualEndLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'actualEnd',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  actualEndBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'actualEnd',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  averageOverrideIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'averageOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  averageOverrideIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'averageOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  averageOverrideEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'averageOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  averageOverrideGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'averageOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  averageOverrideLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'averageOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  averageOverrideBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'averageOverride',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costOverrideIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'costOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costOverrideIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'costOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costOverrideEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'costOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costOverrideGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'costOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costOverrideLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'costOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costOverrideBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'costOverride',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costPerKmOverrideIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'costPerKmOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costPerKmOverrideIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'costPerKmOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costPerKmOverrideEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'costPerKmOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costPerKmOverrideGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'costPerKmOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costPerKmOverrideLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'costPerKmOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  costPerKmOverrideBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'costPerKmOverride',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  daysOverrideIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'daysOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  daysOverrideIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'daysOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  daysOverrideEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'daysOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  daysOverrideGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'daysOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  daysOverrideLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'daysOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  daysOverrideBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'daysOverride',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  estimateOverrideIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'estimateOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  estimateOverrideIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'estimateOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  estimateOverrideEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'estimateOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  estimateOverrideGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'estimateOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  estimateOverrideLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'estimateOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  estimateOverrideBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'estimateOverride',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  fillingDateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fillingDate', value: value),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  fillingDateGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'fillingDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  fillingDateLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'fillingDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  fillingDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'fillingDate',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  fillingKmEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'fillingKm',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  fillingKmGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'fillingKm',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  fillingKmLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'fillingKm',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  fillingKmBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'fillingKm',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> idBetween(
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

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> litresEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'litres',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  litresGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'litres',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> litresLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'litres',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> litresBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'litres',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> priceEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'price',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  priceGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'price',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> priceLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'price',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> priceBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'price',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  remainingOverrideIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'remainingOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  remainingOverrideIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'remainingOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  remainingOverrideEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'remainingOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  remainingOverrideGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'remainingOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  remainingOverrideLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'remainingOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  remainingOverrideBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'remainingOverride',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> stationEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'station',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  stationGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'station',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> stationLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'station',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> stationBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'station',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  stationStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'station',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> stationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'station',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> stationContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'station',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> stationMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'station',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  stationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'station', value: ''),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  stationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'station', value: ''),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> syncIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'syncId'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  syncIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'syncId'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> syncIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  syncIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> syncIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> syncIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  syncIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> syncIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> syncIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition> syncIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  syncIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncId', value: ''),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  syncIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncId', value: ''),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  travelledOverrideIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'travelledOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  travelledOverrideIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'travelledOverride'),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  travelledOverrideEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'travelledOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  travelledOverrideGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'travelledOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  travelledOverrideLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'travelledOverride',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterFilterCondition>
  travelledOverrideBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'travelledOverride',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }
}

extension PetrolCycleQueryObject
    on QueryBuilder<PetrolCycle, PetrolCycle, QFilterCondition> {}

extension PetrolCycleQueryLinks
    on QueryBuilder<PetrolCycle, PetrolCycle, QFilterCondition> {}

extension PetrolCycleQuerySortBy
    on QueryBuilder<PetrolCycle, PetrolCycle, QSortBy> {
  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByActualEnd() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualEnd', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByActualEndDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualEnd', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByAverageOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByAverageOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByCostOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByCostOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByCostPerKmOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costPerKmOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByCostPerKmOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costPerKmOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByDaysOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'daysOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByDaysOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'daysOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByEstimateOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estimateOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByEstimateOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estimateOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByFillingDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fillingDate', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByFillingDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fillingDate', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByFillingKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fillingKm', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByFillingKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fillingKm', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByLitres() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'litres', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByLitresDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'litres', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByRemainingOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByRemainingOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByStation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'station', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortByStationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'station', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortBySyncId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncId', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> sortBySyncIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncId', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByTravelledOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'travelledOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  sortByTravelledOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'travelledOverride', Sort.desc);
    });
  }
}

extension PetrolCycleQuerySortThenBy
    on QueryBuilder<PetrolCycle, PetrolCycle, QSortThenBy> {
  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByActualEnd() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualEnd', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByActualEndDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualEnd', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByAverageOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByAverageOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByCostOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByCostOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByCostPerKmOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costPerKmOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByCostPerKmOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'costPerKmOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByDaysOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'daysOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByDaysOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'daysOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByEstimateOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estimateOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByEstimateOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estimateOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByFillingDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fillingDate', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByFillingDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fillingDate', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByFillingKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fillingKm', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByFillingKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fillingKm', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByLitres() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'litres', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByLitresDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'litres', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByRemainingOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByRemainingOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingOverride', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByStation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'station', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenByStationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'station', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenBySyncId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncId', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy> thenBySyncIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncId', Sort.desc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByTravelledOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'travelledOverride', Sort.asc);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QAfterSortBy>
  thenByTravelledOverrideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'travelledOverride', Sort.desc);
    });
  }
}

extension PetrolCycleQueryWhereDistinct
    on QueryBuilder<PetrolCycle, PetrolCycle, QDistinct> {
  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct> distinctByActualEnd() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actualEnd');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct>
  distinctByAverageOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'averageOverride');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct> distinctByCostOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'costOverride');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct>
  distinctByCostPerKmOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'costPerKmOverride');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct> distinctByDaysOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'daysOverride');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct>
  distinctByEstimateOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'estimateOverride');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct> distinctByFillingDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fillingDate');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct> distinctByFillingKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fillingKm');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct> distinctByLitres() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'litres');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct> distinctByPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'price');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct>
  distinctByRemainingOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remainingOverride');
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct> distinctByStation({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'station', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct> distinctBySyncId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PetrolCycle, PetrolCycle, QDistinct>
  distinctByTravelledOverride() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'travelledOverride');
    });
  }
}

extension PetrolCycleQueryProperty
    on QueryBuilder<PetrolCycle, PetrolCycle, QQueryProperty> {
  QueryBuilder<PetrolCycle, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PetrolCycle, double?, QQueryOperations> actualEndProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actualEnd');
    });
  }

  QueryBuilder<PetrolCycle, double?, QQueryOperations>
  averageOverrideProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'averageOverride');
    });
  }

  QueryBuilder<PetrolCycle, double?, QQueryOperations> costOverrideProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'costOverride');
    });
  }

  QueryBuilder<PetrolCycle, double?, QQueryOperations>
  costPerKmOverrideProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'costPerKmOverride');
    });
  }

  QueryBuilder<PetrolCycle, double?, QQueryOperations> daysOverrideProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'daysOverride');
    });
  }

  QueryBuilder<PetrolCycle, double?, QQueryOperations>
  estimateOverrideProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'estimateOverride');
    });
  }

  QueryBuilder<PetrolCycle, DateTime, QQueryOperations> fillingDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fillingDate');
    });
  }

  QueryBuilder<PetrolCycle, double, QQueryOperations> fillingKmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fillingKm');
    });
  }

  QueryBuilder<PetrolCycle, double, QQueryOperations> litresProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'litres');
    });
  }

  QueryBuilder<PetrolCycle, double, QQueryOperations> priceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'price');
    });
  }

  QueryBuilder<PetrolCycle, double?, QQueryOperations>
  remainingOverrideProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remainingOverride');
    });
  }

  QueryBuilder<PetrolCycle, String, QQueryOperations> stationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'station');
    });
  }

  QueryBuilder<PetrolCycle, String?, QQueryOperations> syncIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncId');
    });
  }

  QueryBuilder<PetrolCycle, double?, QQueryOperations>
  travelledOverrideProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'travelledOverride');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetBikeSyncStateCollection on Isar {
  IsarCollection<BikeSyncState> get bikeSyncStates => this.collection();
}

const BikeSyncStateSchema = CollectionSchema(
  name: r'BikeSyncState',
  id: 7158810652077217112,
  properties: {
    r'initialDocument': PropertySchema(
      id: 0,
      name: r'initialDocument',
      type: IsarType.string,
    ),
    r'owner': PropertySchema(id: 1, name: r'owner', type: IsarType.string),
  },

  estimateSize: _bikeSyncStateEstimateSize,
  serialize: _bikeSyncStateSerialize,
  deserialize: _bikeSyncStateDeserialize,
  deserializeProp: _bikeSyncStateDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _bikeSyncStateGetId,
  getLinks: _bikeSyncStateGetLinks,
  attach: _bikeSyncStateAttach,
  version: '3.4.1',
);

int _bikeSyncStateEstimateSize(
  BikeSyncState object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.initialDocument.length * 3;
  {
    final value = object.owner;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _bikeSyncStateSerialize(
  BikeSyncState object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.initialDocument);
  writer.writeString(offsets[1], object.owner);
}

BikeSyncState _bikeSyncStateDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = BikeSyncState();
  object.id = id;
  object.initialDocument = reader.readString(offsets[0]);
  object.owner = reader.readStringOrNull(offsets[1]);
  return object;
}

P _bikeSyncStateDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _bikeSyncStateGetId(BikeSyncState object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _bikeSyncStateGetLinks(BikeSyncState object) {
  return [];
}

void _bikeSyncStateAttach(
  IsarCollection<dynamic> col,
  Id id,
  BikeSyncState object,
) {
  object.id = id;
}

extension BikeSyncStateQueryWhereSort
    on QueryBuilder<BikeSyncState, BikeSyncState, QWhere> {
  QueryBuilder<BikeSyncState, BikeSyncState, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension BikeSyncStateQueryWhere
    on QueryBuilder<BikeSyncState, BikeSyncState, QWhereClause> {
  QueryBuilder<BikeSyncState, BikeSyncState, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterWhereClause> idBetween(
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

extension BikeSyncStateQueryFilter
    on QueryBuilder<BikeSyncState, BikeSyncState, QFilterCondition> {
  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition> idBetween(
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
  initialDocumentIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'initialDocument', value: ''),
      );
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
  initialDocumentIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'initialDocument', value: ''),
      );
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
  ownerIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'owner'),
      );
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
  ownerIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'owner'),
      );
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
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

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
  ownerIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'owner', value: ''),
      );
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterFilterCondition>
  ownerIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'owner', value: ''),
      );
    });
  }
}

extension BikeSyncStateQueryObject
    on QueryBuilder<BikeSyncState, BikeSyncState, QFilterCondition> {}

extension BikeSyncStateQueryLinks
    on QueryBuilder<BikeSyncState, BikeSyncState, QFilterCondition> {}

extension BikeSyncStateQuerySortBy
    on QueryBuilder<BikeSyncState, BikeSyncState, QSortBy> {
  QueryBuilder<BikeSyncState, BikeSyncState, QAfterSortBy>
  sortByInitialDocument() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialDocument', Sort.asc);
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterSortBy>
  sortByInitialDocumentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialDocument', Sort.desc);
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterSortBy> sortByOwner() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'owner', Sort.asc);
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterSortBy> sortByOwnerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'owner', Sort.desc);
    });
  }
}

extension BikeSyncStateQuerySortThenBy
    on QueryBuilder<BikeSyncState, BikeSyncState, QSortThenBy> {
  QueryBuilder<BikeSyncState, BikeSyncState, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterSortBy>
  thenByInitialDocument() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialDocument', Sort.asc);
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterSortBy>
  thenByInitialDocumentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialDocument', Sort.desc);
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterSortBy> thenByOwner() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'owner', Sort.asc);
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QAfterSortBy> thenByOwnerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'owner', Sort.desc);
    });
  }
}

extension BikeSyncStateQueryWhereDistinct
    on QueryBuilder<BikeSyncState, BikeSyncState, QDistinct> {
  QueryBuilder<BikeSyncState, BikeSyncState, QDistinct>
  distinctByInitialDocument({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'initialDocument',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<BikeSyncState, BikeSyncState, QDistinct> distinctByOwner({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'owner', caseSensitive: caseSensitive);
    });
  }
}

extension BikeSyncStateQueryProperty
    on QueryBuilder<BikeSyncState, BikeSyncState, QQueryProperty> {
  QueryBuilder<BikeSyncState, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<BikeSyncState, String, QQueryOperations>
  initialDocumentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'initialDocument');
    });
  }

  QueryBuilder<BikeSyncState, String?, QQueryOperations> ownerProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'owner');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetBikeMutationCollection on Isar {
  IsarCollection<BikeMutation> get bikeMutations => this.collection();
}

const BikeMutationSchema = CollectionSchema(
  name: r'BikeMutation',
  id: -2864817660338888183,
  properties: {
    r'mutationId': PropertySchema(
      id: 0,
      name: r'mutationId',
      type: IsarType.string,
    ),
    r'patch': PropertySchema(id: 1, name: r'patch', type: IsarType.string),
  },

  estimateSize: _bikeMutationEstimateSize,
  serialize: _bikeMutationSerialize,
  deserialize: _bikeMutationDeserialize,
  deserializeProp: _bikeMutationDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _bikeMutationGetId,
  getLinks: _bikeMutationGetLinks,
  attach: _bikeMutationAttach,
  version: '3.4.1',
);

int _bikeMutationEstimateSize(
  BikeMutation object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.mutationId.length * 3;
  bytesCount += 3 + object.patch.length * 3;
  return bytesCount;
}

void _bikeMutationSerialize(
  BikeMutation object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.mutationId);
  writer.writeString(offsets[1], object.patch);
}

BikeMutation _bikeMutationDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = BikeMutation();
  object.id = id;
  object.mutationId = reader.readString(offsets[0]);
  object.patch = reader.readString(offsets[1]);
  return object;
}

P _bikeMutationDeserializeProp<P>(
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

Id _bikeMutationGetId(BikeMutation object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _bikeMutationGetLinks(BikeMutation object) {
  return [];
}

void _bikeMutationAttach(
  IsarCollection<dynamic> col,
  Id id,
  BikeMutation object,
) {
  object.id = id;
}

extension BikeMutationQueryWhereSort
    on QueryBuilder<BikeMutation, BikeMutation, QWhere> {
  QueryBuilder<BikeMutation, BikeMutation, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension BikeMutationQueryWhere
    on QueryBuilder<BikeMutation, BikeMutation, QWhereClause> {
  QueryBuilder<BikeMutation, BikeMutation, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterWhereClause> idBetween(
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

extension BikeMutationQueryFilter
    on QueryBuilder<BikeMutation, BikeMutation, QFilterCondition> {
  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition> idBetween(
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
  mutationIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'mutationId', value: ''),
      );
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
  mutationIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'mutationId', value: ''),
      );
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition> patchEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition> patchLessThan(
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition> patchBetween(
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition> patchEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition> patchContains(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition> patchMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
  patchIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'patch', value: ''),
      );
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterFilterCondition>
  patchIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'patch', value: ''),
      );
    });
  }
}

extension BikeMutationQueryObject
    on QueryBuilder<BikeMutation, BikeMutation, QFilterCondition> {}

extension BikeMutationQueryLinks
    on QueryBuilder<BikeMutation, BikeMutation, QFilterCondition> {}

extension BikeMutationQuerySortBy
    on QueryBuilder<BikeMutation, BikeMutation, QSortBy> {
  QueryBuilder<BikeMutation, BikeMutation, QAfterSortBy> sortByMutationId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationId', Sort.asc);
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterSortBy>
  sortByMutationIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationId', Sort.desc);
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterSortBy> sortByPatch() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'patch', Sort.asc);
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterSortBy> sortByPatchDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'patch', Sort.desc);
    });
  }
}

extension BikeMutationQuerySortThenBy
    on QueryBuilder<BikeMutation, BikeMutation, QSortThenBy> {
  QueryBuilder<BikeMutation, BikeMutation, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterSortBy> thenByMutationId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationId', Sort.asc);
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterSortBy>
  thenByMutationIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationId', Sort.desc);
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterSortBy> thenByPatch() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'patch', Sort.asc);
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QAfterSortBy> thenByPatchDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'patch', Sort.desc);
    });
  }
}

extension BikeMutationQueryWhereDistinct
    on QueryBuilder<BikeMutation, BikeMutation, QDistinct> {
  QueryBuilder<BikeMutation, BikeMutation, QDistinct> distinctByMutationId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mutationId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<BikeMutation, BikeMutation, QDistinct> distinctByPatch({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'patch', caseSensitive: caseSensitive);
    });
  }
}

extension BikeMutationQueryProperty
    on QueryBuilder<BikeMutation, BikeMutation, QQueryProperty> {
  QueryBuilder<BikeMutation, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<BikeMutation, String, QQueryOperations> mutationIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mutationId');
    });
  }

  QueryBuilder<BikeMutation, String, QQueryOperations> patchProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'patch');
    });
  }
}
