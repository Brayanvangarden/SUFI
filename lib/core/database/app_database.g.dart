// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProductsTable extends Products with TableInfo<$ProductsTable, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expirationDateMeta = const VerificationMeta(
    'expirationDate',
  );
  @override
  late final GeneratedColumn<DateTime> expirationDate =
      GeneratedColumn<DateTime>(
        'expiration_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentQuantityMeta = const VerificationMeta(
    'currentQuantity',
  );
  @override
  late final GeneratedColumn<double> currentQuantity = GeneratedColumn<double>(
    'current_quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _optimalQuantityMeta = const VerificationMeta(
    'optimalQuantity',
  );
  @override
  late final GeneratedColumn<double> optimalQuantity = GeneratedColumn<double>(
    'optimal_quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minimumQuantityMeta = const VerificationMeta(
    'minimumQuantity',
  );
  @override
  late final GeneratedColumn<double> minimumQuantity = GeneratedColumn<double>(
    'minimum_quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 30,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    brand,
    expirationDate,
    categoryId,
    currentQuantity,
    optimalQuantity,
    minimumQuantity,
    price,
    unit,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(
    Insertable<Product> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('expiration_date')) {
      context.handle(
        _expirationDateMeta,
        expirationDate.isAcceptableOrUnknown(
          data['expiration_date']!,
          _expirationDateMeta,
        ),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('current_quantity')) {
      context.handle(
        _currentQuantityMeta,
        currentQuantity.isAcceptableOrUnknown(
          data['current_quantity']!,
          _currentQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentQuantityMeta);
    }
    if (data.containsKey('optimal_quantity')) {
      context.handle(
        _optimalQuantityMeta,
        optimalQuantity.isAcceptableOrUnknown(
          data['optimal_quantity']!,
          _optimalQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_optimalQuantityMeta);
    }
    if (data.containsKey('minimum_quantity')) {
      context.handle(
        _minimumQuantityMeta,
        minimumQuantity.isAcceptableOrUnknown(
          data['minimum_quantity']!,
          _minimumQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_minimumQuantityMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      ),
      expirationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiration_date'],
      ),
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      ),
      currentQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_quantity'],
      )!,
      optimalQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}optimal_quantity'],
      )!,
      minimumQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}minimum_quantity'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final int id;
  final String name;
  final String? description;
  final String? brand;
  final DateTime? expirationDate;
  final int? categoryId;
  final double currentQuantity;
  final double optimalQuantity;
  final double minimumQuantity;
  final int price;
  final String unit;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Product({
    required this.id,
    required this.name,
    this.description,
    this.brand,
    this.expirationDate,
    this.categoryId,
    required this.currentQuantity,
    required this.optimalQuantity,
    required this.minimumQuantity,
    required this.price,
    required this.unit,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    if (!nullToAbsent || expirationDate != null) {
      map['expiration_date'] = Variable<DateTime>(expirationDate);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    map['current_quantity'] = Variable<double>(currentQuantity);
    map['optimal_quantity'] = Variable<double>(optimalQuantity);
    map['minimum_quantity'] = Variable<double>(minimumQuantity);
    map['price'] = Variable<int>(price);
    map['unit'] = Variable<String>(unit);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      brand: brand == null && nullToAbsent
          ? const Value.absent()
          : Value(brand),
      expirationDate: expirationDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expirationDate),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      currentQuantity: Value(currentQuantity),
      optimalQuantity: Value(optimalQuantity),
      minimumQuantity: Value(minimumQuantity),
      price: Value(price),
      unit: Value(unit),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Product.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      brand: serializer.fromJson<String?>(json['brand']),
      expirationDate: serializer.fromJson<DateTime?>(json['expirationDate']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      currentQuantity: serializer.fromJson<double>(json['currentQuantity']),
      optimalQuantity: serializer.fromJson<double>(json['optimalQuantity']),
      minimumQuantity: serializer.fromJson<double>(json['minimumQuantity']),
      price: serializer.fromJson<int>(json['price']),
      unit: serializer.fromJson<String>(json['unit']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'brand': serializer.toJson<String?>(brand),
      'expirationDate': serializer.toJson<DateTime?>(expirationDate),
      'categoryId': serializer.toJson<int?>(categoryId),
      'currentQuantity': serializer.toJson<double>(currentQuantity),
      'optimalQuantity': serializer.toJson<double>(optimalQuantity),
      'minimumQuantity': serializer.toJson<double>(minimumQuantity),
      'price': serializer.toJson<int>(price),
      'unit': serializer.toJson<String>(unit),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Product copyWith({
    int? id,
    String? name,
    Value<String?> description = const Value.absent(),
    Value<String?> brand = const Value.absent(),
    Value<DateTime?> expirationDate = const Value.absent(),
    Value<int?> categoryId = const Value.absent(),
    double? currentQuantity,
    double? optimalQuantity,
    double? minimumQuantity,
    int? price,
    String? unit,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Product(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    brand: brand.present ? brand.value : this.brand,
    expirationDate: expirationDate.present
        ? expirationDate.value
        : this.expirationDate,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    currentQuantity: currentQuantity ?? this.currentQuantity,
    optimalQuantity: optimalQuantity ?? this.optimalQuantity,
    minimumQuantity: minimumQuantity ?? this.minimumQuantity,
    price: price ?? this.price,
    unit: unit ?? this.unit,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      brand: data.brand.present ? data.brand.value : this.brand,
      expirationDate: data.expirationDate.present
          ? data.expirationDate.value
          : this.expirationDate,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      currentQuantity: data.currentQuantity.present
          ? data.currentQuantity.value
          : this.currentQuantity,
      optimalQuantity: data.optimalQuantity.present
          ? data.optimalQuantity.value
          : this.optimalQuantity,
      minimumQuantity: data.minimumQuantity.present
          ? data.minimumQuantity.value
          : this.minimumQuantity,
      price: data.price.present ? data.price.value : this.price,
      unit: data.unit.present ? data.unit.value : this.unit,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('brand: $brand, ')
          ..write('expirationDate: $expirationDate, ')
          ..write('categoryId: $categoryId, ')
          ..write('currentQuantity: $currentQuantity, ')
          ..write('optimalQuantity: $optimalQuantity, ')
          ..write('minimumQuantity: $minimumQuantity, ')
          ..write('price: $price, ')
          ..write('unit: $unit, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    brand,
    expirationDate,
    categoryId,
    currentQuantity,
    optimalQuantity,
    minimumQuantity,
    price,
    unit,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.brand == this.brand &&
          other.expirationDate == this.expirationDate &&
          other.categoryId == this.categoryId &&
          other.currentQuantity == this.currentQuantity &&
          other.optimalQuantity == this.optimalQuantity &&
          other.minimumQuantity == this.minimumQuantity &&
          other.price == this.price &&
          other.unit == this.unit &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> brand;
  final Value<DateTime?> expirationDate;
  final Value<int?> categoryId;
  final Value<double> currentQuantity;
  final Value<double> optimalQuantity;
  final Value<double> minimumQuantity;
  final Value<int> price;
  final Value<String> unit;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.brand = const Value.absent(),
    this.expirationDate = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.currentQuantity = const Value.absent(),
    this.optimalQuantity = const Value.absent(),
    this.minimumQuantity = const Value.absent(),
    this.price = const Value.absent(),
    this.unit = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProductsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.brand = const Value.absent(),
    this.expirationDate = const Value.absent(),
    this.categoryId = const Value.absent(),
    required double currentQuantity,
    required double optimalQuantity,
    required double minimumQuantity,
    required int price,
    required String unit,
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       currentQuantity = Value(currentQuantity),
       optimalQuantity = Value(optimalQuantity),
       minimumQuantity = Value(minimumQuantity),
       price = Value(price),
       unit = Value(unit),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Product> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? brand,
    Expression<DateTime>? expirationDate,
    Expression<int>? categoryId,
    Expression<double>? currentQuantity,
    Expression<double>? optimalQuantity,
    Expression<double>? minimumQuantity,
    Expression<int>? price,
    Expression<String>? unit,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (brand != null) 'brand': brand,
      if (expirationDate != null) 'expiration_date': expirationDate,
      if (categoryId != null) 'category_id': categoryId,
      if (currentQuantity != null) 'current_quantity': currentQuantity,
      if (optimalQuantity != null) 'optimal_quantity': optimalQuantity,
      if (minimumQuantity != null) 'minimum_quantity': minimumQuantity,
      if (price != null) 'price': price,
      if (unit != null) 'unit': unit,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProductsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<String?>? brand,
    Value<DateTime?>? expirationDate,
    Value<int?>? categoryId,
    Value<double>? currentQuantity,
    Value<double>? optimalQuantity,
    Value<double>? minimumQuantity,
    Value<int>? price,
    Value<String>? unit,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      brand: brand ?? this.brand,
      expirationDate: expirationDate ?? this.expirationDate,
      categoryId: categoryId ?? this.categoryId,
      currentQuantity: currentQuantity ?? this.currentQuantity,
      optimalQuantity: optimalQuantity ?? this.optimalQuantity,
      minimumQuantity: minimumQuantity ?? this.minimumQuantity,
      price: price ?? this.price,
      unit: unit ?? this.unit,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (expirationDate.present) {
      map['expiration_date'] = Variable<DateTime>(expirationDate.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (currentQuantity.present) {
      map['current_quantity'] = Variable<double>(currentQuantity.value);
    }
    if (optimalQuantity.present) {
      map['optimal_quantity'] = Variable<double>(optimalQuantity.value);
    }
    if (minimumQuantity.present) {
      map['minimum_quantity'] = Variable<double>(minimumQuantity.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('brand: $brand, ')
          ..write('expirationDate: $expirationDate, ')
          ..write('categoryId: $categoryId, ')
          ..write('currentQuantity: $currentQuantity, ')
          ..write('optimalQuantity: $optimalQuantity, ')
          ..write('minimumQuantity: $minimumQuantity, ')
          ..write('price: $price, ')
          ..write('unit: $unit, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $InventoryMovementsTable extends InventoryMovements
    with TableInfo<$InventoryMovementsTable, InventoryMovement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryMovementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _movementTypeMeta = const VerificationMeta(
    'movementType',
  );
  @override
  late final GeneratedColumn<String> movementType = GeneratedColumn<String>(
    'movement_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousStockMeta = const VerificationMeta(
    'previousStock',
  );
  @override
  late final GeneratedColumn<double> previousStock = GeneratedColumn<double>(
    'previous_stock',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _newStockMeta = const VerificationMeta(
    'newStock',
  );
  @override
  late final GeneratedColumn<double> newStock = GeneratedColumn<double>(
    'new_stock',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    productId,
    movementType,
    quantity,
    previousStock,
    newStock,
    description,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_movements';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryMovement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('movement_type')) {
      context.handle(
        _movementTypeMeta,
        movementType.isAcceptableOrUnknown(
          data['movement_type']!,
          _movementTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movementTypeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('previous_stock')) {
      context.handle(
        _previousStockMeta,
        previousStock.isAcceptableOrUnknown(
          data['previous_stock']!,
          _previousStockMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_previousStockMeta);
    }
    if (data.containsKey('new_stock')) {
      context.handle(
        _newStockMeta,
        newStock.isAcceptableOrUnknown(data['new_stock']!, _newStockMeta),
      );
    } else if (isInserting) {
      context.missing(_newStockMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryMovement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryMovement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      movementType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}movement_type'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      previousStock: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}previous_stock'],
      )!,
      newStock: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}new_stock'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InventoryMovementsTable createAlias(String alias) {
    return $InventoryMovementsTable(attachedDatabase, alias);
  }
}

class InventoryMovement extends DataClass
    implements Insertable<InventoryMovement> {
  final int id;
  final int productId;
  final String movementType;
  final double quantity;
  final double previousStock;
  final double newStock;
  final String? description;
  final DateTime createdAt;
  const InventoryMovement({
    required this.id,
    required this.productId,
    required this.movementType,
    required this.quantity,
    required this.previousStock,
    required this.newStock,
    this.description,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['product_id'] = Variable<int>(productId);
    map['movement_type'] = Variable<String>(movementType);
    map['quantity'] = Variable<double>(quantity);
    map['previous_stock'] = Variable<double>(previousStock);
    map['new_stock'] = Variable<double>(newStock);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InventoryMovementsCompanion toCompanion(bool nullToAbsent) {
    return InventoryMovementsCompanion(
      id: Value(id),
      productId: Value(productId),
      movementType: Value(movementType),
      quantity: Value(quantity),
      previousStock: Value(previousStock),
      newStock: Value(newStock),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
    );
  }

  factory InventoryMovement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryMovement(
      id: serializer.fromJson<int>(json['id']),
      productId: serializer.fromJson<int>(json['productId']),
      movementType: serializer.fromJson<String>(json['movementType']),
      quantity: serializer.fromJson<double>(json['quantity']),
      previousStock: serializer.fromJson<double>(json['previousStock']),
      newStock: serializer.fromJson<double>(json['newStock']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'productId': serializer.toJson<int>(productId),
      'movementType': serializer.toJson<String>(movementType),
      'quantity': serializer.toJson<double>(quantity),
      'previousStock': serializer.toJson<double>(previousStock),
      'newStock': serializer.toJson<double>(newStock),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  InventoryMovement copyWith({
    int? id,
    int? productId,
    String? movementType,
    double? quantity,
    double? previousStock,
    double? newStock,
    Value<String?> description = const Value.absent(),
    DateTime? createdAt,
  }) => InventoryMovement(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    movementType: movementType ?? this.movementType,
    quantity: quantity ?? this.quantity,
    previousStock: previousStock ?? this.previousStock,
    newStock: newStock ?? this.newStock,
    description: description.present ? description.value : this.description,
    createdAt: createdAt ?? this.createdAt,
  );
  InventoryMovement copyWithCompanion(InventoryMovementsCompanion data) {
    return InventoryMovement(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      movementType: data.movementType.present
          ? data.movementType.value
          : this.movementType,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      previousStock: data.previousStock.present
          ? data.previousStock.value
          : this.previousStock,
      newStock: data.newStock.present ? data.newStock.value : this.newStock,
      description: data.description.present
          ? data.description.value
          : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryMovement(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('movementType: $movementType, ')
          ..write('quantity: $quantity, ')
          ..write('previousStock: $previousStock, ')
          ..write('newStock: $newStock, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    movementType,
    quantity,
    previousStock,
    newStock,
    description,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryMovement &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.movementType == this.movementType &&
          other.quantity == this.quantity &&
          other.previousStock == this.previousStock &&
          other.newStock == this.newStock &&
          other.description == this.description &&
          other.createdAt == this.createdAt);
}

class InventoryMovementsCompanion extends UpdateCompanion<InventoryMovement> {
  final Value<int> id;
  final Value<int> productId;
  final Value<String> movementType;
  final Value<double> quantity;
  final Value<double> previousStock;
  final Value<double> newStock;
  final Value<String?> description;
  final Value<DateTime> createdAt;
  const InventoryMovementsCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.movementType = const Value.absent(),
    this.quantity = const Value.absent(),
    this.previousStock = const Value.absent(),
    this.newStock = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  InventoryMovementsCompanion.insert({
    this.id = const Value.absent(),
    required int productId,
    required String movementType,
    required double quantity,
    required double previousStock,
    required double newStock,
    this.description = const Value.absent(),
    required DateTime createdAt,
  }) : productId = Value(productId),
       movementType = Value(movementType),
       quantity = Value(quantity),
       previousStock = Value(previousStock),
       newStock = Value(newStock),
       createdAt = Value(createdAt);
  static Insertable<InventoryMovement> custom({
    Expression<int>? id,
    Expression<int>? productId,
    Expression<String>? movementType,
    Expression<double>? quantity,
    Expression<double>? previousStock,
    Expression<double>? newStock,
    Expression<String>? description,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'product_id': productId,
      if (movementType != null) 'movement_type': movementType,
      if (quantity != null) 'quantity': quantity,
      if (previousStock != null) 'previous_stock': previousStock,
      if (newStock != null) 'new_stock': newStock,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  InventoryMovementsCompanion copyWith({
    Value<int>? id,
    Value<int>? productId,
    Value<String>? movementType,
    Value<double>? quantity,
    Value<double>? previousStock,
    Value<double>? newStock,
    Value<String?>? description,
    Value<DateTime>? createdAt,
  }) {
    return InventoryMovementsCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      movementType: movementType ?? this.movementType,
      quantity: quantity ?? this.quantity,
      previousStock: previousStock ?? this.previousStock,
      newStock: newStock ?? this.newStock,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (movementType.present) {
      map['movement_type'] = Variable<String>(movementType.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (previousStock.present) {
      map['previous_stock'] = Variable<double>(previousStock.value);
    }
    if (newStock.present) {
      map['new_stock'] = Variable<double>(newStock.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryMovementsCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('movementType: $movementType, ')
          ..write('quantity: $quantity, ')
          ..write('previousStock: $previousStock, ')
          ..write('newStock: $newStock, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, StoredAppSettings> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _homeNameMeta = const VerificationMeta(
    'homeName',
  );
  @override
  late final GeneratedColumn<String> homeName = GeneratedColumn<String>(
    'home_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Mi hogar'),
  );
  static const VerificationMeta _preferredUnitMeta = const VerificationMeta(
    'preferredUnit',
  );
  @override
  late final GeneratedColumn<String> preferredUnit = GeneratedColumn<String>(
    'preferred_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unidad'),
  );
  static const VerificationMeta _dateFormatMeta = const VerificationMeta(
    'dateFormat',
  );
  @override
  late final GeneratedColumn<String> dateFormat = GeneratedColumn<String>(
    'date_format',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('dd/MM/yyyy'),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _inventoryAlertsEnabledMeta =
      const VerificationMeta('inventoryAlertsEnabled');
  @override
  late final GeneratedColumn<bool> inventoryAlertsEnabled =
      GeneratedColumn<bool>(
        'inventory_alerts_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("inventory_alerts_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _lowStockPercentMeta = const VerificationMeta(
    'lowStockPercent',
  );
  @override
  late final GeneratedColumn<int> lowStockPercent = GeneratedColumn<int>(
    'low_stock_percent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(60),
  );
  static const VerificationMeta _criticalStockPercentMeta =
      const VerificationMeta('criticalStockPercent');
  @override
  late final GeneratedColumn<int> criticalStockPercent = GeneratedColumn<int>(
    'critical_stock_percent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(25),
  );
  static const VerificationMeta _outOfStockFirstMeta = const VerificationMeta(
    'outOfStockFirst',
  );
  @override
  late final GeneratedColumn<bool> outOfStockFirst = GeneratedColumn<bool>(
    'out_of_stock_first',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("out_of_stock_first" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _allowDecimalQuantitiesMeta =
      const VerificationMeta('allowDecimalQuantities');
  @override
  late final GeneratedColumn<bool> allowDecimalQuantities =
      GeneratedColumn<bool>(
        'allow_decimal_quantities',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("allow_decimal_quantities" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _notifyOutOfStockProductsMeta =
      const VerificationMeta('notifyOutOfStockProducts');
  @override
  late final GeneratedColumn<bool> notifyOutOfStockProducts =
      GeneratedColumn<bool>(
        'notify_out_of_stock_products',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("notify_out_of_stock_products" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _notifyBelowMinimumProductsMeta =
      const VerificationMeta('notifyBelowMinimumProducts');
  @override
  late final GeneratedColumn<bool> notifyBelowMinimumProducts =
      GeneratedColumn<bool>(
        'notify_below_minimum_products',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("notify_below_minimum_products" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _shoppingListReminderMeta =
      const VerificationMeta('shoppingListReminder');
  @override
  late final GeneratedColumn<bool> shoppingListReminder = GeneratedColumn<bool>(
    'shopping_list_reminder',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shopping_list_reminder" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _periodicRestockSummaryMeta =
      const VerificationMeta('periodicRestockSummary');
  @override
  late final GeneratedColumn<bool> periodicRestockSummary =
      GeneratedColumn<bool>(
        'periodic_restock_summary',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("periodic_restock_summary" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta(
    'lastBackupAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastBackupAt = GeneratedColumn<DateTime>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastBackupNameMeta = const VerificationMeta(
    'lastBackupName',
  );
  @override
  late final GeneratedColumn<String> lastBackupName = GeneratedColumn<String>(
    'last_backup_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastBackupSizeBytesMeta =
      const VerificationMeta('lastBackupSizeBytes');
  @override
  late final GeneratedColumn<int> lastBackupSizeBytes = GeneratedColumn<int>(
    'last_backup_size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    homeName,
    preferredUnit,
    dateFormat,
    themeMode,
    inventoryAlertsEnabled,
    lowStockPercent,
    criticalStockPercent,
    outOfStockFirst,
    allowDecimalQuantities,
    notifyOutOfStockProducts,
    notifyBelowMinimumProducts,
    shoppingListReminder,
    periodicRestockSummary,
    lastBackupAt,
    lastBackupName,
    lastBackupSizeBytes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<StoredAppSettings> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('home_name')) {
      context.handle(
        _homeNameMeta,
        homeName.isAcceptableOrUnknown(data['home_name']!, _homeNameMeta),
      );
    }
    if (data.containsKey('preferred_unit')) {
      context.handle(
        _preferredUnitMeta,
        preferredUnit.isAcceptableOrUnknown(
          data['preferred_unit']!,
          _preferredUnitMeta,
        ),
      );
    }
    if (data.containsKey('date_format')) {
      context.handle(
        _dateFormatMeta,
        dateFormat.isAcceptableOrUnknown(data['date_format']!, _dateFormatMeta),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('inventory_alerts_enabled')) {
      context.handle(
        _inventoryAlertsEnabledMeta,
        inventoryAlertsEnabled.isAcceptableOrUnknown(
          data['inventory_alerts_enabled']!,
          _inventoryAlertsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('low_stock_percent')) {
      context.handle(
        _lowStockPercentMeta,
        lowStockPercent.isAcceptableOrUnknown(
          data['low_stock_percent']!,
          _lowStockPercentMeta,
        ),
      );
    }
    if (data.containsKey('critical_stock_percent')) {
      context.handle(
        _criticalStockPercentMeta,
        criticalStockPercent.isAcceptableOrUnknown(
          data['critical_stock_percent']!,
          _criticalStockPercentMeta,
        ),
      );
    }
    if (data.containsKey('out_of_stock_first')) {
      context.handle(
        _outOfStockFirstMeta,
        outOfStockFirst.isAcceptableOrUnknown(
          data['out_of_stock_first']!,
          _outOfStockFirstMeta,
        ),
      );
    }
    if (data.containsKey('allow_decimal_quantities')) {
      context.handle(
        _allowDecimalQuantitiesMeta,
        allowDecimalQuantities.isAcceptableOrUnknown(
          data['allow_decimal_quantities']!,
          _allowDecimalQuantitiesMeta,
        ),
      );
    }
    if (data.containsKey('notify_out_of_stock_products')) {
      context.handle(
        _notifyOutOfStockProductsMeta,
        notifyOutOfStockProducts.isAcceptableOrUnknown(
          data['notify_out_of_stock_products']!,
          _notifyOutOfStockProductsMeta,
        ),
      );
    }
    if (data.containsKey('notify_below_minimum_products')) {
      context.handle(
        _notifyBelowMinimumProductsMeta,
        notifyBelowMinimumProducts.isAcceptableOrUnknown(
          data['notify_below_minimum_products']!,
          _notifyBelowMinimumProductsMeta,
        ),
      );
    }
    if (data.containsKey('shopping_list_reminder')) {
      context.handle(
        _shoppingListReminderMeta,
        shoppingListReminder.isAcceptableOrUnknown(
          data['shopping_list_reminder']!,
          _shoppingListReminderMeta,
        ),
      );
    }
    if (data.containsKey('periodic_restock_summary')) {
      context.handle(
        _periodicRestockSummaryMeta,
        periodicRestockSummary.isAcceptableOrUnknown(
          data['periodic_restock_summary']!,
          _periodicRestockSummaryMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(
        _lastBackupAtMeta,
        lastBackupAt.isAcceptableOrUnknown(
          data['last_backup_at']!,
          _lastBackupAtMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_name')) {
      context.handle(
        _lastBackupNameMeta,
        lastBackupName.isAcceptableOrUnknown(
          data['last_backup_name']!,
          _lastBackupNameMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_size_bytes')) {
      context.handle(
        _lastBackupSizeBytesMeta,
        lastBackupSizeBytes.isAcceptableOrUnknown(
          data['last_backup_size_bytes']!,
          _lastBackupSizeBytesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StoredAppSettings map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StoredAppSettings(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      homeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}home_name'],
      )!,
      preferredUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_unit'],
      )!,
      dateFormat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_format'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      inventoryAlertsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}inventory_alerts_enabled'],
      )!,
      lowStockPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}low_stock_percent'],
      )!,
      criticalStockPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}critical_stock_percent'],
      )!,
      outOfStockFirst: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}out_of_stock_first'],
      )!,
      allowDecimalQuantities: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_decimal_quantities'],
      )!,
      notifyOutOfStockProducts: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_out_of_stock_products'],
      )!,
      notifyBelowMinimumProducts: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_below_minimum_products'],
      )!,
      shoppingListReminder: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shopping_list_reminder'],
      )!,
      periodicRestockSummary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}periodic_restock_summary'],
      )!,
      lastBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_backup_at'],
      ),
      lastBackupName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_backup_name'],
      ),
      lastBackupSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_backup_size_bytes'],
      ),
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class StoredAppSettings extends DataClass
    implements Insertable<StoredAppSettings> {
  final int id;
  final String homeName;
  final String preferredUnit;
  final String dateFormat;
  final String themeMode;
  final bool inventoryAlertsEnabled;
  final int lowStockPercent;
  final int criticalStockPercent;
  final bool outOfStockFirst;
  final bool allowDecimalQuantities;
  final bool notifyOutOfStockProducts;
  final bool notifyBelowMinimumProducts;
  final bool shoppingListReminder;
  final bool periodicRestockSummary;
  final DateTime? lastBackupAt;
  final String? lastBackupName;
  final int? lastBackupSizeBytes;
  const StoredAppSettings({
    required this.id,
    required this.homeName,
    required this.preferredUnit,
    required this.dateFormat,
    required this.themeMode,
    required this.inventoryAlertsEnabled,
    required this.lowStockPercent,
    required this.criticalStockPercent,
    required this.outOfStockFirst,
    required this.allowDecimalQuantities,
    required this.notifyOutOfStockProducts,
    required this.notifyBelowMinimumProducts,
    required this.shoppingListReminder,
    required this.periodicRestockSummary,
    this.lastBackupAt,
    this.lastBackupName,
    this.lastBackupSizeBytes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['home_name'] = Variable<String>(homeName);
    map['preferred_unit'] = Variable<String>(preferredUnit);
    map['date_format'] = Variable<String>(dateFormat);
    map['theme_mode'] = Variable<String>(themeMode);
    map['inventory_alerts_enabled'] = Variable<bool>(inventoryAlertsEnabled);
    map['low_stock_percent'] = Variable<int>(lowStockPercent);
    map['critical_stock_percent'] = Variable<int>(criticalStockPercent);
    map['out_of_stock_first'] = Variable<bool>(outOfStockFirst);
    map['allow_decimal_quantities'] = Variable<bool>(allowDecimalQuantities);
    map['notify_out_of_stock_products'] = Variable<bool>(
      notifyOutOfStockProducts,
    );
    map['notify_below_minimum_products'] = Variable<bool>(
      notifyBelowMinimumProducts,
    );
    map['shopping_list_reminder'] = Variable<bool>(shoppingListReminder);
    map['periodic_restock_summary'] = Variable<bool>(periodicRestockSummary);
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt);
    }
    if (!nullToAbsent || lastBackupName != null) {
      map['last_backup_name'] = Variable<String>(lastBackupName);
    }
    if (!nullToAbsent || lastBackupSizeBytes != null) {
      map['last_backup_size_bytes'] = Variable<int>(lastBackupSizeBytes);
    }
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      homeName: Value(homeName),
      preferredUnit: Value(preferredUnit),
      dateFormat: Value(dateFormat),
      themeMode: Value(themeMode),
      inventoryAlertsEnabled: Value(inventoryAlertsEnabled),
      lowStockPercent: Value(lowStockPercent),
      criticalStockPercent: Value(criticalStockPercent),
      outOfStockFirst: Value(outOfStockFirst),
      allowDecimalQuantities: Value(allowDecimalQuantities),
      notifyOutOfStockProducts: Value(notifyOutOfStockProducts),
      notifyBelowMinimumProducts: Value(notifyBelowMinimumProducts),
      shoppingListReminder: Value(shoppingListReminder),
      periodicRestockSummary: Value(periodicRestockSummary),
      lastBackupAt: lastBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupAt),
      lastBackupName: lastBackupName == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupName),
      lastBackupSizeBytes: lastBackupSizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupSizeBytes),
    );
  }

  factory StoredAppSettings.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StoredAppSettings(
      id: serializer.fromJson<int>(json['id']),
      homeName: serializer.fromJson<String>(json['homeName']),
      preferredUnit: serializer.fromJson<String>(json['preferredUnit']),
      dateFormat: serializer.fromJson<String>(json['dateFormat']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      inventoryAlertsEnabled: serializer.fromJson<bool>(
        json['inventoryAlertsEnabled'],
      ),
      lowStockPercent: serializer.fromJson<int>(json['lowStockPercent']),
      criticalStockPercent: serializer.fromJson<int>(
        json['criticalStockPercent'],
      ),
      outOfStockFirst: serializer.fromJson<bool>(json['outOfStockFirst']),
      allowDecimalQuantities: serializer.fromJson<bool>(
        json['allowDecimalQuantities'],
      ),
      notifyOutOfStockProducts: serializer.fromJson<bool>(
        json['notifyOutOfStockProducts'],
      ),
      notifyBelowMinimumProducts: serializer.fromJson<bool>(
        json['notifyBelowMinimumProducts'],
      ),
      shoppingListReminder: serializer.fromJson<bool>(
        json['shoppingListReminder'],
      ),
      periodicRestockSummary: serializer.fromJson<bool>(
        json['periodicRestockSummary'],
      ),
      lastBackupAt: serializer.fromJson<DateTime?>(json['lastBackupAt']),
      lastBackupName: serializer.fromJson<String?>(json['lastBackupName']),
      lastBackupSizeBytes: serializer.fromJson<int?>(
        json['lastBackupSizeBytes'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'homeName': serializer.toJson<String>(homeName),
      'preferredUnit': serializer.toJson<String>(preferredUnit),
      'dateFormat': serializer.toJson<String>(dateFormat),
      'themeMode': serializer.toJson<String>(themeMode),
      'inventoryAlertsEnabled': serializer.toJson<bool>(inventoryAlertsEnabled),
      'lowStockPercent': serializer.toJson<int>(lowStockPercent),
      'criticalStockPercent': serializer.toJson<int>(criticalStockPercent),
      'outOfStockFirst': serializer.toJson<bool>(outOfStockFirst),
      'allowDecimalQuantities': serializer.toJson<bool>(allowDecimalQuantities),
      'notifyOutOfStockProducts': serializer.toJson<bool>(
        notifyOutOfStockProducts,
      ),
      'notifyBelowMinimumProducts': serializer.toJson<bool>(
        notifyBelowMinimumProducts,
      ),
      'shoppingListReminder': serializer.toJson<bool>(shoppingListReminder),
      'periodicRestockSummary': serializer.toJson<bool>(periodicRestockSummary),
      'lastBackupAt': serializer.toJson<DateTime?>(lastBackupAt),
      'lastBackupName': serializer.toJson<String?>(lastBackupName),
      'lastBackupSizeBytes': serializer.toJson<int?>(lastBackupSizeBytes),
    };
  }

  StoredAppSettings copyWith({
    int? id,
    String? homeName,
    String? preferredUnit,
    String? dateFormat,
    String? themeMode,
    bool? inventoryAlertsEnabled,
    int? lowStockPercent,
    int? criticalStockPercent,
    bool? outOfStockFirst,
    bool? allowDecimalQuantities,
    bool? notifyOutOfStockProducts,
    bool? notifyBelowMinimumProducts,
    bool? shoppingListReminder,
    bool? periodicRestockSummary,
    Value<DateTime?> lastBackupAt = const Value.absent(),
    Value<String?> lastBackupName = const Value.absent(),
    Value<int?> lastBackupSizeBytes = const Value.absent(),
  }) => StoredAppSettings(
    id: id ?? this.id,
    homeName: homeName ?? this.homeName,
    preferredUnit: preferredUnit ?? this.preferredUnit,
    dateFormat: dateFormat ?? this.dateFormat,
    themeMode: themeMode ?? this.themeMode,
    inventoryAlertsEnabled:
        inventoryAlertsEnabled ?? this.inventoryAlertsEnabled,
    lowStockPercent: lowStockPercent ?? this.lowStockPercent,
    criticalStockPercent: criticalStockPercent ?? this.criticalStockPercent,
    outOfStockFirst: outOfStockFirst ?? this.outOfStockFirst,
    allowDecimalQuantities:
        allowDecimalQuantities ?? this.allowDecimalQuantities,
    notifyOutOfStockProducts:
        notifyOutOfStockProducts ?? this.notifyOutOfStockProducts,
    notifyBelowMinimumProducts:
        notifyBelowMinimumProducts ?? this.notifyBelowMinimumProducts,
    shoppingListReminder: shoppingListReminder ?? this.shoppingListReminder,
    periodicRestockSummary:
        periodicRestockSummary ?? this.periodicRestockSummary,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
    lastBackupName: lastBackupName.present
        ? lastBackupName.value
        : this.lastBackupName,
    lastBackupSizeBytes: lastBackupSizeBytes.present
        ? lastBackupSizeBytes.value
        : this.lastBackupSizeBytes,
  );
  StoredAppSettings copyWithCompanion(AppSettingsCompanion data) {
    return StoredAppSettings(
      id: data.id.present ? data.id.value : this.id,
      homeName: data.homeName.present ? data.homeName.value : this.homeName,
      preferredUnit: data.preferredUnit.present
          ? data.preferredUnit.value
          : this.preferredUnit,
      dateFormat: data.dateFormat.present
          ? data.dateFormat.value
          : this.dateFormat,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      inventoryAlertsEnabled: data.inventoryAlertsEnabled.present
          ? data.inventoryAlertsEnabled.value
          : this.inventoryAlertsEnabled,
      lowStockPercent: data.lowStockPercent.present
          ? data.lowStockPercent.value
          : this.lowStockPercent,
      criticalStockPercent: data.criticalStockPercent.present
          ? data.criticalStockPercent.value
          : this.criticalStockPercent,
      outOfStockFirst: data.outOfStockFirst.present
          ? data.outOfStockFirst.value
          : this.outOfStockFirst,
      allowDecimalQuantities: data.allowDecimalQuantities.present
          ? data.allowDecimalQuantities.value
          : this.allowDecimalQuantities,
      notifyOutOfStockProducts: data.notifyOutOfStockProducts.present
          ? data.notifyOutOfStockProducts.value
          : this.notifyOutOfStockProducts,
      notifyBelowMinimumProducts: data.notifyBelowMinimumProducts.present
          ? data.notifyBelowMinimumProducts.value
          : this.notifyBelowMinimumProducts,
      shoppingListReminder: data.shoppingListReminder.present
          ? data.shoppingListReminder.value
          : this.shoppingListReminder,
      periodicRestockSummary: data.periodicRestockSummary.present
          ? data.periodicRestockSummary.value
          : this.periodicRestockSummary,
      lastBackupAt: data.lastBackupAt.present
          ? data.lastBackupAt.value
          : this.lastBackupAt,
      lastBackupName: data.lastBackupName.present
          ? data.lastBackupName.value
          : this.lastBackupName,
      lastBackupSizeBytes: data.lastBackupSizeBytes.present
          ? data.lastBackupSizeBytes.value
          : this.lastBackupSizeBytes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StoredAppSettings(')
          ..write('id: $id, ')
          ..write('homeName: $homeName, ')
          ..write('preferredUnit: $preferredUnit, ')
          ..write('dateFormat: $dateFormat, ')
          ..write('themeMode: $themeMode, ')
          ..write('inventoryAlertsEnabled: $inventoryAlertsEnabled, ')
          ..write('lowStockPercent: $lowStockPercent, ')
          ..write('criticalStockPercent: $criticalStockPercent, ')
          ..write('outOfStockFirst: $outOfStockFirst, ')
          ..write('allowDecimalQuantities: $allowDecimalQuantities, ')
          ..write('notifyOutOfStockProducts: $notifyOutOfStockProducts, ')
          ..write('notifyBelowMinimumProducts: $notifyBelowMinimumProducts, ')
          ..write('shoppingListReminder: $shoppingListReminder, ')
          ..write('periodicRestockSummary: $periodicRestockSummary, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('lastBackupName: $lastBackupName, ')
          ..write('lastBackupSizeBytes: $lastBackupSizeBytes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    homeName,
    preferredUnit,
    dateFormat,
    themeMode,
    inventoryAlertsEnabled,
    lowStockPercent,
    criticalStockPercent,
    outOfStockFirst,
    allowDecimalQuantities,
    notifyOutOfStockProducts,
    notifyBelowMinimumProducts,
    shoppingListReminder,
    periodicRestockSummary,
    lastBackupAt,
    lastBackupName,
    lastBackupSizeBytes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StoredAppSettings &&
          other.id == this.id &&
          other.homeName == this.homeName &&
          other.preferredUnit == this.preferredUnit &&
          other.dateFormat == this.dateFormat &&
          other.themeMode == this.themeMode &&
          other.inventoryAlertsEnabled == this.inventoryAlertsEnabled &&
          other.lowStockPercent == this.lowStockPercent &&
          other.criticalStockPercent == this.criticalStockPercent &&
          other.outOfStockFirst == this.outOfStockFirst &&
          other.allowDecimalQuantities == this.allowDecimalQuantities &&
          other.notifyOutOfStockProducts == this.notifyOutOfStockProducts &&
          other.notifyBelowMinimumProducts == this.notifyBelowMinimumProducts &&
          other.shoppingListReminder == this.shoppingListReminder &&
          other.periodicRestockSummary == this.periodicRestockSummary &&
          other.lastBackupAt == this.lastBackupAt &&
          other.lastBackupName == this.lastBackupName &&
          other.lastBackupSizeBytes == this.lastBackupSizeBytes);
}

class AppSettingsCompanion extends UpdateCompanion<StoredAppSettings> {
  final Value<int> id;
  final Value<String> homeName;
  final Value<String> preferredUnit;
  final Value<String> dateFormat;
  final Value<String> themeMode;
  final Value<bool> inventoryAlertsEnabled;
  final Value<int> lowStockPercent;
  final Value<int> criticalStockPercent;
  final Value<bool> outOfStockFirst;
  final Value<bool> allowDecimalQuantities;
  final Value<bool> notifyOutOfStockProducts;
  final Value<bool> notifyBelowMinimumProducts;
  final Value<bool> shoppingListReminder;
  final Value<bool> periodicRestockSummary;
  final Value<DateTime?> lastBackupAt;
  final Value<String?> lastBackupName;
  final Value<int?> lastBackupSizeBytes;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.homeName = const Value.absent(),
    this.preferredUnit = const Value.absent(),
    this.dateFormat = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.inventoryAlertsEnabled = const Value.absent(),
    this.lowStockPercent = const Value.absent(),
    this.criticalStockPercent = const Value.absent(),
    this.outOfStockFirst = const Value.absent(),
    this.allowDecimalQuantities = const Value.absent(),
    this.notifyOutOfStockProducts = const Value.absent(),
    this.notifyBelowMinimumProducts = const Value.absent(),
    this.shoppingListReminder = const Value.absent(),
    this.periodicRestockSummary = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.lastBackupName = const Value.absent(),
    this.lastBackupSizeBytes = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.homeName = const Value.absent(),
    this.preferredUnit = const Value.absent(),
    this.dateFormat = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.inventoryAlertsEnabled = const Value.absent(),
    this.lowStockPercent = const Value.absent(),
    this.criticalStockPercent = const Value.absent(),
    this.outOfStockFirst = const Value.absent(),
    this.allowDecimalQuantities = const Value.absent(),
    this.notifyOutOfStockProducts = const Value.absent(),
    this.notifyBelowMinimumProducts = const Value.absent(),
    this.shoppingListReminder = const Value.absent(),
    this.periodicRestockSummary = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.lastBackupName = const Value.absent(),
    this.lastBackupSizeBytes = const Value.absent(),
  });
  static Insertable<StoredAppSettings> custom({
    Expression<int>? id,
    Expression<String>? homeName,
    Expression<String>? preferredUnit,
    Expression<String>? dateFormat,
    Expression<String>? themeMode,
    Expression<bool>? inventoryAlertsEnabled,
    Expression<int>? lowStockPercent,
    Expression<int>? criticalStockPercent,
    Expression<bool>? outOfStockFirst,
    Expression<bool>? allowDecimalQuantities,
    Expression<bool>? notifyOutOfStockProducts,
    Expression<bool>? notifyBelowMinimumProducts,
    Expression<bool>? shoppingListReminder,
    Expression<bool>? periodicRestockSummary,
    Expression<DateTime>? lastBackupAt,
    Expression<String>? lastBackupName,
    Expression<int>? lastBackupSizeBytes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (homeName != null) 'home_name': homeName,
      if (preferredUnit != null) 'preferred_unit': preferredUnit,
      if (dateFormat != null) 'date_format': dateFormat,
      if (themeMode != null) 'theme_mode': themeMode,
      if (inventoryAlertsEnabled != null)
        'inventory_alerts_enabled': inventoryAlertsEnabled,
      if (lowStockPercent != null) 'low_stock_percent': lowStockPercent,
      if (criticalStockPercent != null)
        'critical_stock_percent': criticalStockPercent,
      if (outOfStockFirst != null) 'out_of_stock_first': outOfStockFirst,
      if (allowDecimalQuantities != null)
        'allow_decimal_quantities': allowDecimalQuantities,
      if (notifyOutOfStockProducts != null)
        'notify_out_of_stock_products': notifyOutOfStockProducts,
      if (notifyBelowMinimumProducts != null)
        'notify_below_minimum_products': notifyBelowMinimumProducts,
      if (shoppingListReminder != null)
        'shopping_list_reminder': shoppingListReminder,
      if (periodicRestockSummary != null)
        'periodic_restock_summary': periodicRestockSummary,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
      if (lastBackupName != null) 'last_backup_name': lastBackupName,
      if (lastBackupSizeBytes != null)
        'last_backup_size_bytes': lastBackupSizeBytes,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? homeName,
    Value<String>? preferredUnit,
    Value<String>? dateFormat,
    Value<String>? themeMode,
    Value<bool>? inventoryAlertsEnabled,
    Value<int>? lowStockPercent,
    Value<int>? criticalStockPercent,
    Value<bool>? outOfStockFirst,
    Value<bool>? allowDecimalQuantities,
    Value<bool>? notifyOutOfStockProducts,
    Value<bool>? notifyBelowMinimumProducts,
    Value<bool>? shoppingListReminder,
    Value<bool>? periodicRestockSummary,
    Value<DateTime?>? lastBackupAt,
    Value<String?>? lastBackupName,
    Value<int?>? lastBackupSizeBytes,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      homeName: homeName ?? this.homeName,
      preferredUnit: preferredUnit ?? this.preferredUnit,
      dateFormat: dateFormat ?? this.dateFormat,
      themeMode: themeMode ?? this.themeMode,
      inventoryAlertsEnabled:
          inventoryAlertsEnabled ?? this.inventoryAlertsEnabled,
      lowStockPercent: lowStockPercent ?? this.lowStockPercent,
      criticalStockPercent: criticalStockPercent ?? this.criticalStockPercent,
      outOfStockFirst: outOfStockFirst ?? this.outOfStockFirst,
      allowDecimalQuantities:
          allowDecimalQuantities ?? this.allowDecimalQuantities,
      notifyOutOfStockProducts:
          notifyOutOfStockProducts ?? this.notifyOutOfStockProducts,
      notifyBelowMinimumProducts:
          notifyBelowMinimumProducts ?? this.notifyBelowMinimumProducts,
      shoppingListReminder: shoppingListReminder ?? this.shoppingListReminder,
      periodicRestockSummary:
          periodicRestockSummary ?? this.periodicRestockSummary,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      lastBackupName: lastBackupName ?? this.lastBackupName,
      lastBackupSizeBytes: lastBackupSizeBytes ?? this.lastBackupSizeBytes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (homeName.present) {
      map['home_name'] = Variable<String>(homeName.value);
    }
    if (preferredUnit.present) {
      map['preferred_unit'] = Variable<String>(preferredUnit.value);
    }
    if (dateFormat.present) {
      map['date_format'] = Variable<String>(dateFormat.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (inventoryAlertsEnabled.present) {
      map['inventory_alerts_enabled'] = Variable<bool>(
        inventoryAlertsEnabled.value,
      );
    }
    if (lowStockPercent.present) {
      map['low_stock_percent'] = Variable<int>(lowStockPercent.value);
    }
    if (criticalStockPercent.present) {
      map['critical_stock_percent'] = Variable<int>(criticalStockPercent.value);
    }
    if (outOfStockFirst.present) {
      map['out_of_stock_first'] = Variable<bool>(outOfStockFirst.value);
    }
    if (allowDecimalQuantities.present) {
      map['allow_decimal_quantities'] = Variable<bool>(
        allowDecimalQuantities.value,
      );
    }
    if (notifyOutOfStockProducts.present) {
      map['notify_out_of_stock_products'] = Variable<bool>(
        notifyOutOfStockProducts.value,
      );
    }
    if (notifyBelowMinimumProducts.present) {
      map['notify_below_minimum_products'] = Variable<bool>(
        notifyBelowMinimumProducts.value,
      );
    }
    if (shoppingListReminder.present) {
      map['shopping_list_reminder'] = Variable<bool>(
        shoppingListReminder.value,
      );
    }
    if (periodicRestockSummary.present) {
      map['periodic_restock_summary'] = Variable<bool>(
        periodicRestockSummary.value,
      );
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt.value);
    }
    if (lastBackupName.present) {
      map['last_backup_name'] = Variable<String>(lastBackupName.value);
    }
    if (lastBackupSizeBytes.present) {
      map['last_backup_size_bytes'] = Variable<int>(lastBackupSizeBytes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('homeName: $homeName, ')
          ..write('preferredUnit: $preferredUnit, ')
          ..write('dateFormat: $dateFormat, ')
          ..write('themeMode: $themeMode, ')
          ..write('inventoryAlertsEnabled: $inventoryAlertsEnabled, ')
          ..write('lowStockPercent: $lowStockPercent, ')
          ..write('criticalStockPercent: $criticalStockPercent, ')
          ..write('outOfStockFirst: $outOfStockFirst, ')
          ..write('allowDecimalQuantities: $allowDecimalQuantities, ')
          ..write('notifyOutOfStockProducts: $notifyOutOfStockProducts, ')
          ..write('notifyBelowMinimumProducts: $notifyBelowMinimumProducts, ')
          ..write('shoppingListReminder: $shoppingListReminder, ')
          ..write('periodicRestockSummary: $periodicRestockSummary, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('lastBackupName: $lastBackupName, ')
          ..write('lastBackupSizeBytes: $lastBackupSizeBytes')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $InventoryMovementsTable inventoryMovements =
      $InventoryMovementsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    products,
    inventoryMovements,
    appSettings,
  ];
}

typedef $$ProductsTableCreateCompanionBuilder = ProductsCompanion Function({
  Value<int> id,
  required String name,
  Value<String?> description,
  Value<String?> brand,
  Value<DateTime?> expirationDate,
  Value<int?> categoryId,
  required double currentQuantity,
  required double optimalQuantity,
  required double minimumQuantity,
  required int price,
  required String unit,
  Value<bool> isActive,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$ProductsTableUpdateCompanionBuilder = ProductsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String?> description,
  Value<String?> brand,
  Value<DateTime?> expirationDate,
  Value<int?> categoryId,
  Value<double> currentQuantity,
  Value<double> optimalQuantity,
  Value<double> minimumQuantity,
  Value<int> price,
  Value<String> unit,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$ProductsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductsTable, Product> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$InventoryMovementsTable, List<InventoryMovement>>
  _inventoryMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryMovements,
        aliasName: 'products__id__inventory_movements__product_id',
      );

  $$InventoryMovementsTableProcessedTableManager get inventoryMovementsRefs {
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryMovementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentQuantity => $composableBuilder(
    column: $table.currentQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get optimalQuantity => $composableBuilder(
    column: $table.optimalQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minimumQuantity => $composableBuilder(
    column: $table.minimumQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> inventoryMovementsRefs(
    Expression<bool> Function($$InventoryMovementsTableFilterComposer f) f,
  ) {
    final $$InventoryMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryMovementsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentQuantity => $composableBuilder(
    column: $table.currentQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get optimalQuantity => $composableBuilder(
    column: $table.optimalQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minimumQuantity => $composableBuilder(
    column: $table.minimumQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<DateTime> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentQuantity => $composableBuilder(
    column: $table.currentQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<double> get optimalQuantity => $composableBuilder(
    column: $table.optimalQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<double> get minimumQuantity => $composableBuilder(
    column: $table.minimumQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> inventoryMovementsRefs<T extends Object>(
    Expression<T> Function($$InventoryMovementsTableAnnotationComposer a) f,
  ) {
    final $$InventoryMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryMovements,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryMovementsTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryMovements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductsTable,
          Product,
          $$ProductsTableFilterComposer,
          $$ProductsTableOrderingComposer,
          $$ProductsTableAnnotationComposer,
          $$ProductsTableCreateCompanionBuilder,
          $$ProductsTableUpdateCompanionBuilder,
          (Product, $$ProductsTableReferences),
          Product,
          PrefetchHooks Function({bool inventoryMovementsRefs})
        > {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<DateTime?> expirationDate = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<double> currentQuantity = const Value.absent(),
                Value<double> optimalQuantity = const Value.absent(),
                Value<double> minimumQuantity = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                name: name,
                description: description,
                brand: brand,
                expirationDate: expirationDate,
                categoryId: categoryId,
                currentQuantity: currentQuantity,
                optimalQuantity: optimalQuantity,
                minimumQuantity: minimumQuantity,
                price: price,
                unit: unit,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<DateTime?> expirationDate = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                required double currentQuantity,
                required double optimalQuantity,
                required double minimumQuantity,
                required int price,
                required String unit,
                Value<bool> isActive = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ProductsCompanion.insert(
                id: id,
                name: name,
                description: description,
                brand: brand,
                expirationDate: expirationDate,
                categoryId: categoryId,
                currentQuantity: currentQuantity,
                optimalQuantity: optimalQuantity,
                minimumQuantity: minimumQuantity,
                price: price,
                unit: unit,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductsTable, Product>(table),
                  $$ProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({inventoryMovementsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (inventoryMovementsRefs) db.inventoryMovements,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (inventoryMovementsRefs)
                    await $_getPrefetchedData<
                      Product,
                      $ProductsTable,
                      InventoryMovement
                    >(
                      currentTable: table,
                      referencedTable: $$ProductsTableReferences
                          ._inventoryMovementsRefsTable(db),
                      managerFromTypedResult: (p0) => $$ProductsTableReferences(
                        db,
                        table,
                        p0,
                      ).inventoryMovementsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.productId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductsTable,
      Product,
      $$ProductsTableFilterComposer,
      $$ProductsTableOrderingComposer,
      $$ProductsTableAnnotationComposer,
      $$ProductsTableCreateCompanionBuilder,
      $$ProductsTableUpdateCompanionBuilder,
      (Product, $$ProductsTableReferences),
      Product,
      PrefetchHooks Function({bool inventoryMovementsRefs})
    >;
typedef $$InventoryMovementsTableCreateCompanionBuilder =
    InventoryMovementsCompanion Function({
      Value<int> id,
      required int productId,
      required String movementType,
      required double quantity,
      required double previousStock,
      required double newStock,
      Value<String?> description,
      required DateTime createdAt,
    });
typedef $$InventoryMovementsTableUpdateCompanionBuilder =
    InventoryMovementsCompanion Function({
      Value<int> id,
      Value<int> productId,
      Value<String> movementType,
      Value<double> quantity,
      Value<double> previousStock,
      Value<double> newStock,
      Value<String?> description,
      Value<DateTime> createdAt,
    });

final class $$InventoryMovementsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InventoryMovementsTable,
          InventoryMovement
        > {
  $$InventoryMovementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('inventory_movements__product_id__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InventoryMovementsTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryMovementsTable> {
  $$InventoryMovementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get previousStock => $composableBuilder(
    column: $table.previousStock,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get newStock => $composableBuilder(
    column: $table.newStock,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryMovementsTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryMovementsTable> {
  $$InventoryMovementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get previousStock => $composableBuilder(
    column: $table.previousStock,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get newStock => $composableBuilder(
    column: $table.newStock,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryMovementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryMovementsTable> {
  $$InventoryMovementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get previousStock => $composableBuilder(
    column: $table.previousStock,
    builder: (column) => column,
  );

  GeneratedColumn<double> get newStock =>
      $composableBuilder(column: $table.newStock, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryMovementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryMovementsTable,
          InventoryMovement,
          $$InventoryMovementsTableFilterComposer,
          $$InventoryMovementsTableOrderingComposer,
          $$InventoryMovementsTableAnnotationComposer,
          $$InventoryMovementsTableCreateCompanionBuilder,
          $$InventoryMovementsTableUpdateCompanionBuilder,
          (InventoryMovement, $$InventoryMovementsTableReferences),
          InventoryMovement,
          PrefetchHooks Function({bool productId})
        > {
  $$InventoryMovementsTableTableManager(
    _$AppDatabase db,
    $InventoryMovementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryMovementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryMovementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryMovementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<String> movementType = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<double> previousStock = const Value.absent(),
                Value<double> newStock = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => InventoryMovementsCompanion(
                id: id,
                productId: productId,
                movementType: movementType,
                quantity: quantity,
                previousStock: previousStock,
                newStock: newStock,
                description: description,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int productId,
                required String movementType,
                required double quantity,
                required double previousStock,
                required double newStock,
                Value<String?> description = const Value.absent(),
                required DateTime createdAt,
              }) => InventoryMovementsCompanion.insert(
                id: id,
                productId: productId,
                movementType: movementType,
                quantity: quantity,
                previousStock: previousStock,
                newStock: newStock,
                description: description,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InventoryMovementsTable, InventoryMovement>(
                    table,
                  ),
                  $$InventoryMovementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable: $$InventoryMovementsTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$InventoryMovementsTableReferences
                            ._productIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$InventoryMovementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryMovementsTable,
      InventoryMovement,
      $$InventoryMovementsTableFilterComposer,
      $$InventoryMovementsTableOrderingComposer,
      $$InventoryMovementsTableAnnotationComposer,
      $$InventoryMovementsTableCreateCompanionBuilder,
      $$InventoryMovementsTableUpdateCompanionBuilder,
      (InventoryMovement, $$InventoryMovementsTableReferences),
      InventoryMovement,
      PrefetchHooks Function({bool productId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> homeName,
      Value<String> preferredUnit,
      Value<String> dateFormat,
      Value<String> themeMode,
      Value<bool> inventoryAlertsEnabled,
      Value<int> lowStockPercent,
      Value<int> criticalStockPercent,
      Value<bool> outOfStockFirst,
      Value<bool> allowDecimalQuantities,
      Value<bool> notifyOutOfStockProducts,
      Value<bool> notifyBelowMinimumProducts,
      Value<bool> shoppingListReminder,
      Value<bool> periodicRestockSummary,
      Value<DateTime?> lastBackupAt,
      Value<String?> lastBackupName,
      Value<int?> lastBackupSizeBytes,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> homeName,
      Value<String> preferredUnit,
      Value<String> dateFormat,
      Value<String> themeMode,
      Value<bool> inventoryAlertsEnabled,
      Value<int> lowStockPercent,
      Value<int> criticalStockPercent,
      Value<bool> outOfStockFirst,
      Value<bool> allowDecimalQuantities,
      Value<bool> notifyOutOfStockProducts,
      Value<bool> notifyBelowMinimumProducts,
      Value<bool> shoppingListReminder,
      Value<bool> periodicRestockSummary,
      Value<DateTime?> lastBackupAt,
      Value<String?> lastBackupName,
      Value<int?> lastBackupSizeBytes,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get homeName => $composableBuilder(
    column: $table.homeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredUnit => $composableBuilder(
    column: $table.preferredUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateFormat => $composableBuilder(
    column: $table.dateFormat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inventoryAlertsEnabled => $composableBuilder(
    column: $table.inventoryAlertsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lowStockPercent => $composableBuilder(
    column: $table.lowStockPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get criticalStockPercent => $composableBuilder(
    column: $table.criticalStockPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get outOfStockFirst => $composableBuilder(
    column: $table.outOfStockFirst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowDecimalQuantities => $composableBuilder(
    column: $table.allowDecimalQuantities,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOutOfStockProducts => $composableBuilder(
    column: $table.notifyOutOfStockProducts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyBelowMinimumProducts => $composableBuilder(
    column: $table.notifyBelowMinimumProducts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shoppingListReminder => $composableBuilder(
    column: $table.shoppingListReminder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get periodicRestockSummary => $composableBuilder(
    column: $table.periodicRestockSummary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastBackupName => $composableBuilder(
    column: $table.lastBackupName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastBackupSizeBytes => $composableBuilder(
    column: $table.lastBackupSizeBytes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get homeName => $composableBuilder(
    column: $table.homeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredUnit => $composableBuilder(
    column: $table.preferredUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateFormat => $composableBuilder(
    column: $table.dateFormat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inventoryAlertsEnabled => $composableBuilder(
    column: $table.inventoryAlertsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lowStockPercent => $composableBuilder(
    column: $table.lowStockPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get criticalStockPercent => $composableBuilder(
    column: $table.criticalStockPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get outOfStockFirst => $composableBuilder(
    column: $table.outOfStockFirst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowDecimalQuantities => $composableBuilder(
    column: $table.allowDecimalQuantities,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOutOfStockProducts => $composableBuilder(
    column: $table.notifyOutOfStockProducts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyBelowMinimumProducts => $composableBuilder(
    column: $table.notifyBelowMinimumProducts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shoppingListReminder => $composableBuilder(
    column: $table.shoppingListReminder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get periodicRestockSummary => $composableBuilder(
    column: $table.periodicRestockSummary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastBackupName => $composableBuilder(
    column: $table.lastBackupName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastBackupSizeBytes => $composableBuilder(
    column: $table.lastBackupSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get homeName =>
      $composableBuilder(column: $table.homeName, builder: (column) => column);

  GeneratedColumn<String> get preferredUnit => $composableBuilder(
    column: $table.preferredUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dateFormat => $composableBuilder(
    column: $table.dateFormat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<bool> get inventoryAlertsEnabled => $composableBuilder(
    column: $table.inventoryAlertsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lowStockPercent => $composableBuilder(
    column: $table.lowStockPercent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get criticalStockPercent => $composableBuilder(
    column: $table.criticalStockPercent,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get outOfStockFirst => $composableBuilder(
    column: $table.outOfStockFirst,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowDecimalQuantities => $composableBuilder(
    column: $table.allowDecimalQuantities,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyOutOfStockProducts => $composableBuilder(
    column: $table.notifyOutOfStockProducts,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyBelowMinimumProducts => $composableBuilder(
    column: $table.notifyBelowMinimumProducts,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shoppingListReminder => $composableBuilder(
    column: $table.shoppingListReminder,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get periodicRestockSummary => $composableBuilder(
    column: $table.periodicRestockSummary,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastBackupName => $composableBuilder(
    column: $table.lastBackupName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastBackupSizeBytes => $composableBuilder(
    column: $table.lastBackupSizeBytes,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          StoredAppSettings,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            StoredAppSettings,
            BaseReferences<_$AppDatabase, $AppSettingsTable, StoredAppSettings>,
          ),
          StoredAppSettings,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> homeName = const Value.absent(),
                Value<String> preferredUnit = const Value.absent(),
                Value<String> dateFormat = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> inventoryAlertsEnabled = const Value.absent(),
                Value<int> lowStockPercent = const Value.absent(),
                Value<int> criticalStockPercent = const Value.absent(),
                Value<bool> outOfStockFirst = const Value.absent(),
                Value<bool> allowDecimalQuantities = const Value.absent(),
                Value<bool> notifyOutOfStockProducts = const Value.absent(),
                Value<bool> notifyBelowMinimumProducts = const Value.absent(),
                Value<bool> shoppingListReminder = const Value.absent(),
                Value<bool> periodicRestockSummary = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<String?> lastBackupName = const Value.absent(),
                Value<int?> lastBackupSizeBytes = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                homeName: homeName,
                preferredUnit: preferredUnit,
                dateFormat: dateFormat,
                themeMode: themeMode,
                inventoryAlertsEnabled: inventoryAlertsEnabled,
                lowStockPercent: lowStockPercent,
                criticalStockPercent: criticalStockPercent,
                outOfStockFirst: outOfStockFirst,
                allowDecimalQuantities: allowDecimalQuantities,
                notifyOutOfStockProducts: notifyOutOfStockProducts,
                notifyBelowMinimumProducts: notifyBelowMinimumProducts,
                shoppingListReminder: shoppingListReminder,
                periodicRestockSummary: periodicRestockSummary,
                lastBackupAt: lastBackupAt,
                lastBackupName: lastBackupName,
                lastBackupSizeBytes: lastBackupSizeBytes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> homeName = const Value.absent(),
                Value<String> preferredUnit = const Value.absent(),
                Value<String> dateFormat = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> inventoryAlertsEnabled = const Value.absent(),
                Value<int> lowStockPercent = const Value.absent(),
                Value<int> criticalStockPercent = const Value.absent(),
                Value<bool> outOfStockFirst = const Value.absent(),
                Value<bool> allowDecimalQuantities = const Value.absent(),
                Value<bool> notifyOutOfStockProducts = const Value.absent(),
                Value<bool> notifyBelowMinimumProducts = const Value.absent(),
                Value<bool> shoppingListReminder = const Value.absent(),
                Value<bool> periodicRestockSummary = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<String?> lastBackupName = const Value.absent(),
                Value<int?> lastBackupSizeBytes = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                homeName: homeName,
                preferredUnit: preferredUnit,
                dateFormat: dateFormat,
                themeMode: themeMode,
                inventoryAlertsEnabled: inventoryAlertsEnabled,
                lowStockPercent: lowStockPercent,
                criticalStockPercent: criticalStockPercent,
                outOfStockFirst: outOfStockFirst,
                allowDecimalQuantities: allowDecimalQuantities,
                notifyOutOfStockProducts: notifyOutOfStockProducts,
                notifyBelowMinimumProducts: notifyBelowMinimumProducts,
                shoppingListReminder: shoppingListReminder,
                periodicRestockSummary: periodicRestockSummary,
                lastBackupAt: lastBackupAt,
                lastBackupName: lastBackupName,
                lastBackupSizeBytes: lastBackupSizeBytes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, StoredAppSettings>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsTable,
                    StoredAppSettings
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      StoredAppSettings,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        StoredAppSettings,
        BaseReferences<_$AppDatabase, $AppSettingsTable, StoredAppSettings>,
      ),
      StoredAppSettings,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$InventoryMovementsTableTableManager get inventoryMovements =>
      $$InventoryMovementsTableTableManager(_db, _db.inventoryMovements);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
