// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $OutletsTable extends Outlets with TableInfo<$OutletsTable, Outlet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutletsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dealerCodeMeta = const VerificationMeta(
    'dealerCode',
  );
  @override
  late final GeneratedColumn<String> dealerCode = GeneratedColumn<String>(
    'dealer_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _oilCompanyMeta = const VerificationMeta(
    'oilCompany',
  );
  @override
  late final GeneratedColumn<String> oilCompany = GeneratedColumn<String>(
    'oil_company',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pinCodeMeta = const VerificationMeta(
    'pinCode',
  );
  @override
  late final GeneratedColumn<String> pinCode = GeneratedColumn<String>(
    'pin_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    ownerName,
    name,
    dealerCode,
    oilCompany,
    address,
    city,
    state,
    pinCode,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outlets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Outlet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('dealer_code')) {
      context.handle(
        _dealerCodeMeta,
        dealerCode.isAcceptableOrUnknown(data['dealer_code']!, _dealerCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_dealerCodeMeta);
    }
    if (data.containsKey('oil_company')) {
      context.handle(
        _oilCompanyMeta,
        oilCompany.isAcceptableOrUnknown(data['oil_company']!, _oilCompanyMeta),
      );
    } else if (isInserting) {
      context.missing(_oilCompanyMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    } else if (isInserting) {
      context.missing(_cityMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('pin_code')) {
      context.handle(
        _pinCodeMeta,
        pinCode.isAcceptableOrUnknown(data['pin_code']!, _pinCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_pinCodeMeta);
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
  Outlet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Outlet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      dealerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dealer_code'],
      )!,
      oilCompany: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oil_company'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      pinCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_code'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $OutletsTable createAlias(String alias) {
    return $OutletsTable(attachedDatabase, alias);
  }
}

class Outlet extends DataClass implements Insertable<Outlet> {
  final String id;
  final String ownerName;
  final String name;
  final String dealerCode;
  final String oilCompany;
  final String address;
  final String city;
  final String state;
  final String pinCode;
  final DateTime createdAt;
  const Outlet({
    required this.id,
    required this.ownerName,
    required this.name,
    required this.dealerCode,
    required this.oilCompany,
    required this.address,
    required this.city,
    required this.state,
    required this.pinCode,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['owner_name'] = Variable<String>(ownerName);
    map['name'] = Variable<String>(name);
    map['dealer_code'] = Variable<String>(dealerCode);
    map['oil_company'] = Variable<String>(oilCompany);
    map['address'] = Variable<String>(address);
    map['city'] = Variable<String>(city);
    map['state'] = Variable<String>(state);
    map['pin_code'] = Variable<String>(pinCode);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  OutletsCompanion toCompanion(bool nullToAbsent) {
    return OutletsCompanion(
      id: Value(id),
      ownerName: Value(ownerName),
      name: Value(name),
      dealerCode: Value(dealerCode),
      oilCompany: Value(oilCompany),
      address: Value(address),
      city: Value(city),
      state: Value(state),
      pinCode: Value(pinCode),
      createdAt: Value(createdAt),
    );
  }

  factory Outlet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Outlet(
      id: serializer.fromJson<String>(json['id']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      name: serializer.fromJson<String>(json['name']),
      dealerCode: serializer.fromJson<String>(json['dealerCode']),
      oilCompany: serializer.fromJson<String>(json['oilCompany']),
      address: serializer.fromJson<String>(json['address']),
      city: serializer.fromJson<String>(json['city']),
      state: serializer.fromJson<String>(json['state']),
      pinCode: serializer.fromJson<String>(json['pinCode']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ownerName': serializer.toJson<String>(ownerName),
      'name': serializer.toJson<String>(name),
      'dealerCode': serializer.toJson<String>(dealerCode),
      'oilCompany': serializer.toJson<String>(oilCompany),
      'address': serializer.toJson<String>(address),
      'city': serializer.toJson<String>(city),
      'state': serializer.toJson<String>(state),
      'pinCode': serializer.toJson<String>(pinCode),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Outlet copyWith({
    String? id,
    String? ownerName,
    String? name,
    String? dealerCode,
    String? oilCompany,
    String? address,
    String? city,
    String? state,
    String? pinCode,
    DateTime? createdAt,
  }) => Outlet(
    id: id ?? this.id,
    ownerName: ownerName ?? this.ownerName,
    name: name ?? this.name,
    dealerCode: dealerCode ?? this.dealerCode,
    oilCompany: oilCompany ?? this.oilCompany,
    address: address ?? this.address,
    city: city ?? this.city,
    state: state ?? this.state,
    pinCode: pinCode ?? this.pinCode,
    createdAt: createdAt ?? this.createdAt,
  );
  Outlet copyWithCompanion(OutletsCompanion data) {
    return Outlet(
      id: data.id.present ? data.id.value : this.id,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      name: data.name.present ? data.name.value : this.name,
      dealerCode: data.dealerCode.present
          ? data.dealerCode.value
          : this.dealerCode,
      oilCompany: data.oilCompany.present
          ? data.oilCompany.value
          : this.oilCompany,
      address: data.address.present ? data.address.value : this.address,
      city: data.city.present ? data.city.value : this.city,
      state: data.state.present ? data.state.value : this.state,
      pinCode: data.pinCode.present ? data.pinCode.value : this.pinCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Outlet(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('name: $name, ')
          ..write('dealerCode: $dealerCode, ')
          ..write('oilCompany: $oilCompany, ')
          ..write('address: $address, ')
          ..write('city: $city, ')
          ..write('state: $state, ')
          ..write('pinCode: $pinCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerName,
    name,
    dealerCode,
    oilCompany,
    address,
    city,
    state,
    pinCode,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Outlet &&
          other.id == this.id &&
          other.ownerName == this.ownerName &&
          other.name == this.name &&
          other.dealerCode == this.dealerCode &&
          other.oilCompany == this.oilCompany &&
          other.address == this.address &&
          other.city == this.city &&
          other.state == this.state &&
          other.pinCode == this.pinCode &&
          other.createdAt == this.createdAt);
}

class OutletsCompanion extends UpdateCompanion<Outlet> {
  final Value<String> id;
  final Value<String> ownerName;
  final Value<String> name;
  final Value<String> dealerCode;
  final Value<String> oilCompany;
  final Value<String> address;
  final Value<String> city;
  final Value<String> state;
  final Value<String> pinCode;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const OutletsCompanion({
    this.id = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.name = const Value.absent(),
    this.dealerCode = const Value.absent(),
    this.oilCompany = const Value.absent(),
    this.address = const Value.absent(),
    this.city = const Value.absent(),
    this.state = const Value.absent(),
    this.pinCode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutletsCompanion.insert({
    required String id,
    required String ownerName,
    required String name,
    required String dealerCode,
    required String oilCompany,
    required String address,
    required String city,
    required String state,
    required String pinCode,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       ownerName = Value(ownerName),
       name = Value(name),
       dealerCode = Value(dealerCode),
       oilCompany = Value(oilCompany),
       address = Value(address),
       city = Value(city),
       state = Value(state),
       pinCode = Value(pinCode),
       createdAt = Value(createdAt);
  static Insertable<Outlet> custom({
    Expression<String>? id,
    Expression<String>? ownerName,
    Expression<String>? name,
    Expression<String>? dealerCode,
    Expression<String>? oilCompany,
    Expression<String>? address,
    Expression<String>? city,
    Expression<String>? state,
    Expression<String>? pinCode,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerName != null) 'owner_name': ownerName,
      if (name != null) 'name': name,
      if (dealerCode != null) 'dealer_code': dealerCode,
      if (oilCompany != null) 'oil_company': oilCompany,
      if (address != null) 'address': address,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      if (pinCode != null) 'pin_code': pinCode,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutletsCompanion copyWith({
    Value<String>? id,
    Value<String>? ownerName,
    Value<String>? name,
    Value<String>? dealerCode,
    Value<String>? oilCompany,
    Value<String>? address,
    Value<String>? city,
    Value<String>? state,
    Value<String>? pinCode,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return OutletsCompanion(
      id: id ?? this.id,
      ownerName: ownerName ?? this.ownerName,
      name: name ?? this.name,
      dealerCode: dealerCode ?? this.dealerCode,
      oilCompany: oilCompany ?? this.oilCompany,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dealerCode.present) {
      map['dealer_code'] = Variable<String>(dealerCode.value);
    }
    if (oilCompany.present) {
      map['oil_company'] = Variable<String>(oilCompany.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (pinCode.present) {
      map['pin_code'] = Variable<String>(pinCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutletsCompanion(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('name: $name, ')
          ..write('dealerCode: $dealerCode, ')
          ..write('oilCompany: $oilCompany, ')
          ..write('address: $address, ')
          ..write('city: $city, ')
          ..write('state: $state, ')
          ..write('pinCode: $pinCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProductsTable extends Products with TableInfo<$ProductsTable, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fuelCategoryMeta = const VerificationMeta(
    'fuelCategory',
  );
  @override
  late final GeneratedColumn<String> fuelCategory = GeneratedColumn<String>(
    'fuel_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (fuel_category IN (\'MS\', \'HSD\'))',
  );
  @override
  List<GeneratedColumn> get $columns => [id, code, displayName, fuelCategory];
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
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('fuel_category')) {
      context.handle(
        _fuelCategoryMeta,
        fuelCategory.isAcceptableOrUnknown(
          data['fuel_category']!,
          _fuelCategoryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fuelCategoryMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {code},
    {id, fuelCategory},
  ];
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      fuelCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuel_category'],
      )!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final String id;
  final String code;
  final String displayName;
  final String fuelCategory;
  const Product({
    required this.id,
    required this.code,
    required this.displayName,
    required this.fuelCategory,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['code'] = Variable<String>(code);
    map['display_name'] = Variable<String>(displayName);
    map['fuel_category'] = Variable<String>(fuelCategory);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      code: Value(code),
      displayName: Value(displayName),
      fuelCategory: Value(fuelCategory),
    );
  }

  factory Product.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<String>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      displayName: serializer.fromJson<String>(json['displayName']),
      fuelCategory: serializer.fromJson<String>(json['fuelCategory']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'code': serializer.toJson<String>(code),
      'displayName': serializer.toJson<String>(displayName),
      'fuelCategory': serializer.toJson<String>(fuelCategory),
    };
  }

  Product copyWith({
    String? id,
    String? code,
    String? displayName,
    String? fuelCategory,
  }) => Product(
    id: id ?? this.id,
    code: code ?? this.code,
    displayName: displayName ?? this.displayName,
    fuelCategory: fuelCategory ?? this.fuelCategory,
  );
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      fuelCategory: data.fuelCategory.present
          ? data.fuelCategory.value
          : this.fuelCategory,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('displayName: $displayName, ')
          ..write('fuelCategory: $fuelCategory')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, code, displayName, fuelCategory);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product &&
          other.id == this.id &&
          other.code == this.code &&
          other.displayName == this.displayName &&
          other.fuelCategory == this.fuelCategory);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<String> id;
  final Value<String> code;
  final Value<String> displayName;
  final Value<String> fuelCategory;
  final Value<int> rowid;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.displayName = const Value.absent(),
    this.fuelCategory = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductsCompanion.insert({
    required String id,
    required String code,
    required String displayName,
    required String fuelCategory,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       code = Value(code),
       displayName = Value(displayName),
       fuelCategory = Value(fuelCategory);
  static Insertable<Product> custom({
    Expression<String>? id,
    Expression<String>? code,
    Expression<String>? displayName,
    Expression<String>? fuelCategory,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (displayName != null) 'display_name': displayName,
      if (fuelCategory != null) 'fuel_category': fuelCategory,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductsCompanion copyWith({
    Value<String>? id,
    Value<String>? code,
    Value<String>? displayName,
    Value<String>? fuelCategory,
    Value<int>? rowid,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      displayName: displayName ?? this.displayName,
      fuelCategory: fuelCategory ?? this.fuelCategory,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (fuelCategory.present) {
      map['fuel_category'] = Variable<String>(fuelCategory.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('displayName: $displayName, ')
          ..write('fuelCategory: $fuelCategory, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PumpsTable extends Pumps with TableInfo<$PumpsTable, Pump> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PumpsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES outlets (id)',
    ),
  );
  static const VerificationMeta _pumpNumberMeta = const VerificationMeta(
    'pumpNumber',
  );
  @override
  late final GeneratedColumn<int> pumpNumber = GeneratedColumn<int>(
    'pump_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _installationLabelMeta = const VerificationMeta(
    'installationLabel',
  );
  @override
  late final GeneratedColumn<String> installationLabel =
      GeneratedColumn<String>(
        'installation_label',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    pumpNumber,
    installationLabel,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pumps';
  @override
  VerificationContext validateIntegrity(
    Insertable<Pump> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('pump_number')) {
      context.handle(
        _pumpNumberMeta,
        pumpNumber.isAcceptableOrUnknown(data['pump_number']!, _pumpNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_pumpNumberMeta);
    }
    if (data.containsKey('installation_label')) {
      context.handle(
        _installationLabelMeta,
        installationLabel.isAcceptableOrUnknown(
          data['installation_label']!,
          _installationLabelMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Pump map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Pump(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      pumpNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pump_number'],
      )!,
      installationLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}installation_label'],
      ),
    );
  }

  @override
  $PumpsTable createAlias(String alias) {
    return $PumpsTable(attachedDatabase, alias);
  }
}

class Pump extends DataClass implements Insertable<Pump> {
  final String id;
  final String outletId;
  final int pumpNumber;
  final String? installationLabel;
  const Pump({
    required this.id,
    required this.outletId,
    required this.pumpNumber,
    this.installationLabel,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['pump_number'] = Variable<int>(pumpNumber);
    if (!nullToAbsent || installationLabel != null) {
      map['installation_label'] = Variable<String>(installationLabel);
    }
    return map;
  }

  PumpsCompanion toCompanion(bool nullToAbsent) {
    return PumpsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      pumpNumber: Value(pumpNumber),
      installationLabel: installationLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(installationLabel),
    );
  }

  factory Pump.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Pump(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      pumpNumber: serializer.fromJson<int>(json['pumpNumber']),
      installationLabel: serializer.fromJson<String?>(
        json['installationLabel'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'pumpNumber': serializer.toJson<int>(pumpNumber),
      'installationLabel': serializer.toJson<String?>(installationLabel),
    };
  }

  Pump copyWith({
    String? id,
    String? outletId,
    int? pumpNumber,
    Value<String?> installationLabel = const Value.absent(),
  }) => Pump(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    pumpNumber: pumpNumber ?? this.pumpNumber,
    installationLabel: installationLabel.present
        ? installationLabel.value
        : this.installationLabel,
  );
  Pump copyWithCompanion(PumpsCompanion data) {
    return Pump(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      pumpNumber: data.pumpNumber.present
          ? data.pumpNumber.value
          : this.pumpNumber,
      installationLabel: data.installationLabel.present
          ? data.installationLabel.value
          : this.installationLabel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Pump(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('pumpNumber: $pumpNumber, ')
          ..write('installationLabel: $installationLabel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, outletId, pumpNumber, installationLabel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Pump &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.pumpNumber == this.pumpNumber &&
          other.installationLabel == this.installationLabel);
}

class PumpsCompanion extends UpdateCompanion<Pump> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<int> pumpNumber;
  final Value<String?> installationLabel;
  final Value<int> rowid;
  const PumpsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.pumpNumber = const Value.absent(),
    this.installationLabel = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PumpsCompanion.insert({
    required String id,
    required String outletId,
    required int pumpNumber,
    this.installationLabel = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       pumpNumber = Value(pumpNumber);
  static Insertable<Pump> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<int>? pumpNumber,
    Expression<String>? installationLabel,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (pumpNumber != null) 'pump_number': pumpNumber,
      if (installationLabel != null) 'installation_label': installationLabel,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PumpsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<int>? pumpNumber,
    Value<String?>? installationLabel,
    Value<int>? rowid,
  }) {
    return PumpsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      pumpNumber: pumpNumber ?? this.pumpNumber,
      installationLabel: installationLabel ?? this.installationLabel,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (pumpNumber.present) {
      map['pump_number'] = Variable<int>(pumpNumber.value);
    }
    if (installationLabel.present) {
      map['installation_label'] = Variable<String>(installationLabel.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PumpsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('pumpNumber: $pumpNumber, ')
          ..write('installationLabel: $installationLabel, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PumpFacesTable extends PumpFaces
    with TableInfo<$PumpFacesTable, PumpFace> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PumpFacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pumpIdMeta = const VerificationMeta('pumpId');
  @override
  late final GeneratedColumn<String> pumpId = GeneratedColumn<String>(
    'pump_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pumps (id)',
    ),
  );
  static const VerificationMeta _faceNameMeta = const VerificationMeta(
    'faceName',
  );
  @override
  late final GeneratedColumn<String> faceName = GeneratedColumn<String>(
    'face_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _faceOrderMeta = const VerificationMeta(
    'faceOrder',
  );
  @override
  late final GeneratedColumn<int> faceOrder = GeneratedColumn<int>(
    'face_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, pumpId, faceName, faceOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pump_faces';
  @override
  VerificationContext validateIntegrity(
    Insertable<PumpFace> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pump_id')) {
      context.handle(
        _pumpIdMeta,
        pumpId.isAcceptableOrUnknown(data['pump_id']!, _pumpIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pumpIdMeta);
    }
    if (data.containsKey('face_name')) {
      context.handle(
        _faceNameMeta,
        faceName.isAcceptableOrUnknown(data['face_name']!, _faceNameMeta),
      );
    } else if (isInserting) {
      context.missing(_faceNameMeta);
    }
    if (data.containsKey('face_order')) {
      context.handle(
        _faceOrderMeta,
        faceOrder.isAcceptableOrUnknown(data['face_order']!, _faceOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_faceOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PumpFace map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PumpFace(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      pumpId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pump_id'],
      )!,
      faceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}face_name'],
      )!,
      faceOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}face_order'],
      )!,
    );
  }

  @override
  $PumpFacesTable createAlias(String alias) {
    return $PumpFacesTable(attachedDatabase, alias);
  }
}

class PumpFace extends DataClass implements Insertable<PumpFace> {
  final String id;
  final String pumpId;
  final String faceName;
  final int faceOrder;
  const PumpFace({
    required this.id,
    required this.pumpId,
    required this.faceName,
    required this.faceOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['pump_id'] = Variable<String>(pumpId);
    map['face_name'] = Variable<String>(faceName);
    map['face_order'] = Variable<int>(faceOrder);
    return map;
  }

  PumpFacesCompanion toCompanion(bool nullToAbsent) {
    return PumpFacesCompanion(
      id: Value(id),
      pumpId: Value(pumpId),
      faceName: Value(faceName),
      faceOrder: Value(faceOrder),
    );
  }

  factory PumpFace.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PumpFace(
      id: serializer.fromJson<String>(json['id']),
      pumpId: serializer.fromJson<String>(json['pumpId']),
      faceName: serializer.fromJson<String>(json['faceName']),
      faceOrder: serializer.fromJson<int>(json['faceOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'pumpId': serializer.toJson<String>(pumpId),
      'faceName': serializer.toJson<String>(faceName),
      'faceOrder': serializer.toJson<int>(faceOrder),
    };
  }

  PumpFace copyWith({
    String? id,
    String? pumpId,
    String? faceName,
    int? faceOrder,
  }) => PumpFace(
    id: id ?? this.id,
    pumpId: pumpId ?? this.pumpId,
    faceName: faceName ?? this.faceName,
    faceOrder: faceOrder ?? this.faceOrder,
  );
  PumpFace copyWithCompanion(PumpFacesCompanion data) {
    return PumpFace(
      id: data.id.present ? data.id.value : this.id,
      pumpId: data.pumpId.present ? data.pumpId.value : this.pumpId,
      faceName: data.faceName.present ? data.faceName.value : this.faceName,
      faceOrder: data.faceOrder.present ? data.faceOrder.value : this.faceOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PumpFace(')
          ..write('id: $id, ')
          ..write('pumpId: $pumpId, ')
          ..write('faceName: $faceName, ')
          ..write('faceOrder: $faceOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, pumpId, faceName, faceOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PumpFace &&
          other.id == this.id &&
          other.pumpId == this.pumpId &&
          other.faceName == this.faceName &&
          other.faceOrder == this.faceOrder);
}

class PumpFacesCompanion extends UpdateCompanion<PumpFace> {
  final Value<String> id;
  final Value<String> pumpId;
  final Value<String> faceName;
  final Value<int> faceOrder;
  final Value<int> rowid;
  const PumpFacesCompanion({
    this.id = const Value.absent(),
    this.pumpId = const Value.absent(),
    this.faceName = const Value.absent(),
    this.faceOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PumpFacesCompanion.insert({
    required String id,
    required String pumpId,
    required String faceName,
    required int faceOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       pumpId = Value(pumpId),
       faceName = Value(faceName),
       faceOrder = Value(faceOrder);
  static Insertable<PumpFace> custom({
    Expression<String>? id,
    Expression<String>? pumpId,
    Expression<String>? faceName,
    Expression<int>? faceOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pumpId != null) 'pump_id': pumpId,
      if (faceName != null) 'face_name': faceName,
      if (faceOrder != null) 'face_order': faceOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PumpFacesCompanion copyWith({
    Value<String>? id,
    Value<String>? pumpId,
    Value<String>? faceName,
    Value<int>? faceOrder,
    Value<int>? rowid,
  }) {
    return PumpFacesCompanion(
      id: id ?? this.id,
      pumpId: pumpId ?? this.pumpId,
      faceName: faceName ?? this.faceName,
      faceOrder: faceOrder ?? this.faceOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (pumpId.present) {
      map['pump_id'] = Variable<String>(pumpId.value);
    }
    if (faceName.present) {
      map['face_name'] = Variable<String>(faceName.value);
    }
    if (faceOrder.present) {
      map['face_order'] = Variable<int>(faceOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PumpFacesCompanion(')
          ..write('id: $id, ')
          ..write('pumpId: $pumpId, ')
          ..write('faceName: $faceName, ')
          ..write('faceOrder: $faceOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NozzlesTable extends Nozzles with TableInfo<$NozzlesTable, Nozzle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NozzlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES outlets (id)',
    ),
  );
  static const VerificationMeta _pumpIdMeta = const VerificationMeta('pumpId');
  @override
  late final GeneratedColumn<String> pumpId = GeneratedColumn<String>(
    'pump_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pumps (id)',
    ),
  );
  static const VerificationMeta _nozzleNumberMeta = const VerificationMeta(
    'nozzleNumber',
  );
  @override
  late final GeneratedColumn<String> nozzleNumber = GeneratedColumn<String>(
    'nozzle_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fuelTypeMeta = const VerificationMeta(
    'fuelType',
  );
  @override
  late final GeneratedColumn<String> fuelType = GeneratedColumn<String>(
    'fuel_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _faceIdMeta = const VerificationMeta('faceId');
  @override
  late final GeneratedColumn<String> faceId = GeneratedColumn<String>(
    'face_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pump_faces (id)',
    ),
  );
  static const VerificationMeta _positionNumberMeta = const VerificationMeta(
    'positionNumber',
  );
  @override
  late final GeneratedColumn<int> positionNumber = GeneratedColumn<int>(
    'position_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _physicallyVerifiedFuelTypeMeta =
      const VerificationMeta('physicallyVerifiedFuelType');
  @override
  late final GeneratedColumn<String> physicallyVerifiedFuelType =
      GeneratedColumn<String>(
        'physically_verified_fuel_type',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id)',
    ),
  );
  static const VerificationMeta _physicallyVerifiedProductIdMeta =
      const VerificationMeta('physicallyVerifiedProductId');
  @override
  late final GeneratedColumn<String> physicallyVerifiedProductId =
      GeneratedColumn<String>(
        'physically_verified_product_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES products (id)',
        ),
      );
  static const VerificationMeta _isVerifiedMeta = const VerificationMeta(
    'isVerified',
  );
  @override
  late final GeneratedColumn<bool> isVerified = GeneratedColumn<bool>(
    'is_verified',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_verified" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    pumpId,
    nozzleNumber,
    fuelType,
    faceId,
    positionNumber,
    physicallyVerifiedFuelType,
    productId,
    physicallyVerifiedProductId,
    isVerified,
    isActive,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nozzles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Nozzle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('pump_id')) {
      context.handle(
        _pumpIdMeta,
        pumpId.isAcceptableOrUnknown(data['pump_id']!, _pumpIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pumpIdMeta);
    }
    if (data.containsKey('nozzle_number')) {
      context.handle(
        _nozzleNumberMeta,
        nozzleNumber.isAcceptableOrUnknown(
          data['nozzle_number']!,
          _nozzleNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nozzleNumberMeta);
    }
    if (data.containsKey('fuel_type')) {
      context.handle(
        _fuelTypeMeta,
        fuelType.isAcceptableOrUnknown(data['fuel_type']!, _fuelTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_fuelTypeMeta);
    }
    if (data.containsKey('face_id')) {
      context.handle(
        _faceIdMeta,
        faceId.isAcceptableOrUnknown(data['face_id']!, _faceIdMeta),
      );
    }
    if (data.containsKey('position_number')) {
      context.handle(
        _positionNumberMeta,
        positionNumber.isAcceptableOrUnknown(
          data['position_number']!,
          _positionNumberMeta,
        ),
      );
    }
    if (data.containsKey('physically_verified_fuel_type')) {
      context.handle(
        _physicallyVerifiedFuelTypeMeta,
        physicallyVerifiedFuelType.isAcceptableOrUnknown(
          data['physically_verified_fuel_type']!,
          _physicallyVerifiedFuelTypeMeta,
        ),
      );
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    }
    if (data.containsKey('physically_verified_product_id')) {
      context.handle(
        _physicallyVerifiedProductIdMeta,
        physicallyVerifiedProductId.isAcceptableOrUnknown(
          data['physically_verified_product_id']!,
          _physicallyVerifiedProductIdMeta,
        ),
      );
    }
    if (data.containsKey('is_verified')) {
      context.handle(
        _isVerifiedMeta,
        isVerified.isAcceptableOrUnknown(data['is_verified']!, _isVerifiedMeta),
      );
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Nozzle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Nozzle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      pumpId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pump_id'],
      )!,
      nozzleNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nozzle_number'],
      )!,
      fuelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuel_type'],
      )!,
      faceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}face_id'],
      ),
      positionNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position_number'],
      )!,
      physicallyVerifiedFuelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}physically_verified_fuel_type'],
      ),
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      ),
      physicallyVerifiedProductId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}physically_verified_product_id'],
      ),
      isVerified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_verified'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $NozzlesTable createAlias(String alias) {
    return $NozzlesTable(attachedDatabase, alias);
  }
}

class Nozzle extends DataClass implements Insertable<Nozzle> {
  final String id;
  final String outletId;
  final String pumpId;
  final String nozzleNumber;
  final String fuelType;
  final String? faceId;
  final int positionNumber;
  final String? physicallyVerifiedFuelType;
  final String? productId;
  final String? physicallyVerifiedProductId;
  final bool isVerified;
  final bool isActive;
  final DateTime createdAt;
  const Nozzle({
    required this.id,
    required this.outletId,
    required this.pumpId,
    required this.nozzleNumber,
    required this.fuelType,
    this.faceId,
    required this.positionNumber,
    this.physicallyVerifiedFuelType,
    this.productId,
    this.physicallyVerifiedProductId,
    required this.isVerified,
    required this.isActive,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['pump_id'] = Variable<String>(pumpId);
    map['nozzle_number'] = Variable<String>(nozzleNumber);
    map['fuel_type'] = Variable<String>(fuelType);
    if (!nullToAbsent || faceId != null) {
      map['face_id'] = Variable<String>(faceId);
    }
    map['position_number'] = Variable<int>(positionNumber);
    if (!nullToAbsent || physicallyVerifiedFuelType != null) {
      map['physically_verified_fuel_type'] = Variable<String>(
        physicallyVerifiedFuelType,
      );
    }
    if (!nullToAbsent || productId != null) {
      map['product_id'] = Variable<String>(productId);
    }
    if (!nullToAbsent || physicallyVerifiedProductId != null) {
      map['physically_verified_product_id'] = Variable<String>(
        physicallyVerifiedProductId,
      );
    }
    map['is_verified'] = Variable<bool>(isVerified);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  NozzlesCompanion toCompanion(bool nullToAbsent) {
    return NozzlesCompanion(
      id: Value(id),
      outletId: Value(outletId),
      pumpId: Value(pumpId),
      nozzleNumber: Value(nozzleNumber),
      fuelType: Value(fuelType),
      faceId: faceId == null && nullToAbsent
          ? const Value.absent()
          : Value(faceId),
      positionNumber: Value(positionNumber),
      physicallyVerifiedFuelType:
          physicallyVerifiedFuelType == null && nullToAbsent
          ? const Value.absent()
          : Value(physicallyVerifiedFuelType),
      productId: productId == null && nullToAbsent
          ? const Value.absent()
          : Value(productId),
      physicallyVerifiedProductId:
          physicallyVerifiedProductId == null && nullToAbsent
          ? const Value.absent()
          : Value(physicallyVerifiedProductId),
      isVerified: Value(isVerified),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory Nozzle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Nozzle(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      pumpId: serializer.fromJson<String>(json['pumpId']),
      nozzleNumber: serializer.fromJson<String>(json['nozzleNumber']),
      fuelType: serializer.fromJson<String>(json['fuelType']),
      faceId: serializer.fromJson<String?>(json['faceId']),
      positionNumber: serializer.fromJson<int>(json['positionNumber']),
      physicallyVerifiedFuelType: serializer.fromJson<String?>(
        json['physicallyVerifiedFuelType'],
      ),
      productId: serializer.fromJson<String?>(json['productId']),
      physicallyVerifiedProductId: serializer.fromJson<String?>(
        json['physicallyVerifiedProductId'],
      ),
      isVerified: serializer.fromJson<bool>(json['isVerified']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'pumpId': serializer.toJson<String>(pumpId),
      'nozzleNumber': serializer.toJson<String>(nozzleNumber),
      'fuelType': serializer.toJson<String>(fuelType),
      'faceId': serializer.toJson<String?>(faceId),
      'positionNumber': serializer.toJson<int>(positionNumber),
      'physicallyVerifiedFuelType': serializer.toJson<String?>(
        physicallyVerifiedFuelType,
      ),
      'productId': serializer.toJson<String?>(productId),
      'physicallyVerifiedProductId': serializer.toJson<String?>(
        physicallyVerifiedProductId,
      ),
      'isVerified': serializer.toJson<bool>(isVerified),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Nozzle copyWith({
    String? id,
    String? outletId,
    String? pumpId,
    String? nozzleNumber,
    String? fuelType,
    Value<String?> faceId = const Value.absent(),
    int? positionNumber,
    Value<String?> physicallyVerifiedFuelType = const Value.absent(),
    Value<String?> productId = const Value.absent(),
    Value<String?> physicallyVerifiedProductId = const Value.absent(),
    bool? isVerified,
    bool? isActive,
    DateTime? createdAt,
  }) => Nozzle(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    pumpId: pumpId ?? this.pumpId,
    nozzleNumber: nozzleNumber ?? this.nozzleNumber,
    fuelType: fuelType ?? this.fuelType,
    faceId: faceId.present ? faceId.value : this.faceId,
    positionNumber: positionNumber ?? this.positionNumber,
    physicallyVerifiedFuelType: physicallyVerifiedFuelType.present
        ? physicallyVerifiedFuelType.value
        : this.physicallyVerifiedFuelType,
    productId: productId.present ? productId.value : this.productId,
    physicallyVerifiedProductId: physicallyVerifiedProductId.present
        ? physicallyVerifiedProductId.value
        : this.physicallyVerifiedProductId,
    isVerified: isVerified ?? this.isVerified,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
  );
  Nozzle copyWithCompanion(NozzlesCompanion data) {
    return Nozzle(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      pumpId: data.pumpId.present ? data.pumpId.value : this.pumpId,
      nozzleNumber: data.nozzleNumber.present
          ? data.nozzleNumber.value
          : this.nozzleNumber,
      fuelType: data.fuelType.present ? data.fuelType.value : this.fuelType,
      faceId: data.faceId.present ? data.faceId.value : this.faceId,
      positionNumber: data.positionNumber.present
          ? data.positionNumber.value
          : this.positionNumber,
      physicallyVerifiedFuelType: data.physicallyVerifiedFuelType.present
          ? data.physicallyVerifiedFuelType.value
          : this.physicallyVerifiedFuelType,
      productId: data.productId.present ? data.productId.value : this.productId,
      physicallyVerifiedProductId: data.physicallyVerifiedProductId.present
          ? data.physicallyVerifiedProductId.value
          : this.physicallyVerifiedProductId,
      isVerified: data.isVerified.present
          ? data.isVerified.value
          : this.isVerified,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Nozzle(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('pumpId: $pumpId, ')
          ..write('nozzleNumber: $nozzleNumber, ')
          ..write('fuelType: $fuelType, ')
          ..write('faceId: $faceId, ')
          ..write('positionNumber: $positionNumber, ')
          ..write('physicallyVerifiedFuelType: $physicallyVerifiedFuelType, ')
          ..write('productId: $productId, ')
          ..write('physicallyVerifiedProductId: $physicallyVerifiedProductId, ')
          ..write('isVerified: $isVerified, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    pumpId,
    nozzleNumber,
    fuelType,
    faceId,
    positionNumber,
    physicallyVerifiedFuelType,
    productId,
    physicallyVerifiedProductId,
    isVerified,
    isActive,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Nozzle &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.pumpId == this.pumpId &&
          other.nozzleNumber == this.nozzleNumber &&
          other.fuelType == this.fuelType &&
          other.faceId == this.faceId &&
          other.positionNumber == this.positionNumber &&
          other.physicallyVerifiedFuelType == this.physicallyVerifiedFuelType &&
          other.productId == this.productId &&
          other.physicallyVerifiedProductId ==
              this.physicallyVerifiedProductId &&
          other.isVerified == this.isVerified &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class NozzlesCompanion extends UpdateCompanion<Nozzle> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> pumpId;
  final Value<String> nozzleNumber;
  final Value<String> fuelType;
  final Value<String?> faceId;
  final Value<int> positionNumber;
  final Value<String?> physicallyVerifiedFuelType;
  final Value<String?> productId;
  final Value<String?> physicallyVerifiedProductId;
  final Value<bool> isVerified;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const NozzlesCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.pumpId = const Value.absent(),
    this.nozzleNumber = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.faceId = const Value.absent(),
    this.positionNumber = const Value.absent(),
    this.physicallyVerifiedFuelType = const Value.absent(),
    this.productId = const Value.absent(),
    this.physicallyVerifiedProductId = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NozzlesCompanion.insert({
    required String id,
    required String outletId,
    required String pumpId,
    required String nozzleNumber,
    required String fuelType,
    this.faceId = const Value.absent(),
    this.positionNumber = const Value.absent(),
    this.physicallyVerifiedFuelType = const Value.absent(),
    this.productId = const Value.absent(),
    this.physicallyVerifiedProductId = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       pumpId = Value(pumpId),
       nozzleNumber = Value(nozzleNumber),
       fuelType = Value(fuelType),
       createdAt = Value(createdAt);
  static Insertable<Nozzle> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? pumpId,
    Expression<String>? nozzleNumber,
    Expression<String>? fuelType,
    Expression<String>? faceId,
    Expression<int>? positionNumber,
    Expression<String>? physicallyVerifiedFuelType,
    Expression<String>? productId,
    Expression<String>? physicallyVerifiedProductId,
    Expression<bool>? isVerified,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (pumpId != null) 'pump_id': pumpId,
      if (nozzleNumber != null) 'nozzle_number': nozzleNumber,
      if (fuelType != null) 'fuel_type': fuelType,
      if (faceId != null) 'face_id': faceId,
      if (positionNumber != null) 'position_number': positionNumber,
      if (physicallyVerifiedFuelType != null)
        'physically_verified_fuel_type': physicallyVerifiedFuelType,
      if (productId != null) 'product_id': productId,
      if (physicallyVerifiedProductId != null)
        'physically_verified_product_id': physicallyVerifiedProductId,
      if (isVerified != null) 'is_verified': isVerified,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NozzlesCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? pumpId,
    Value<String>? nozzleNumber,
    Value<String>? fuelType,
    Value<String?>? faceId,
    Value<int>? positionNumber,
    Value<String?>? physicallyVerifiedFuelType,
    Value<String?>? productId,
    Value<String?>? physicallyVerifiedProductId,
    Value<bool>? isVerified,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return NozzlesCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      pumpId: pumpId ?? this.pumpId,
      nozzleNumber: nozzleNumber ?? this.nozzleNumber,
      fuelType: fuelType ?? this.fuelType,
      faceId: faceId ?? this.faceId,
      positionNumber: positionNumber ?? this.positionNumber,
      physicallyVerifiedFuelType:
          physicallyVerifiedFuelType ?? this.physicallyVerifiedFuelType,
      productId: productId ?? this.productId,
      physicallyVerifiedProductId:
          physicallyVerifiedProductId ?? this.physicallyVerifiedProductId,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (pumpId.present) {
      map['pump_id'] = Variable<String>(pumpId.value);
    }
    if (nozzleNumber.present) {
      map['nozzle_number'] = Variable<String>(nozzleNumber.value);
    }
    if (fuelType.present) {
      map['fuel_type'] = Variable<String>(fuelType.value);
    }
    if (faceId.present) {
      map['face_id'] = Variable<String>(faceId.value);
    }
    if (positionNumber.present) {
      map['position_number'] = Variable<int>(positionNumber.value);
    }
    if (physicallyVerifiedFuelType.present) {
      map['physically_verified_fuel_type'] = Variable<String>(
        physicallyVerifiedFuelType.value,
      );
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (physicallyVerifiedProductId.present) {
      map['physically_verified_product_id'] = Variable<String>(
        physicallyVerifiedProductId.value,
      );
    }
    if (isVerified.present) {
      map['is_verified'] = Variable<bool>(isVerified.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NozzlesCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('pumpId: $pumpId, ')
          ..write('nozzleNumber: $nozzleNumber, ')
          ..write('fuelType: $fuelType, ')
          ..write('faceId: $faceId, ')
          ..write('positionNumber: $positionNumber, ')
          ..write('physicallyVerifiedFuelType: $physicallyVerifiedFuelType, ')
          ..write('productId: $productId, ')
          ..write('physicallyVerifiedProductId: $physicallyVerifiedProductId, ')
          ..write('isVerified: $isVerified, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccountsTable extends Accounts with TableInfo<$AccountsTable, Account> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES outlets (id)',
    ),
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mobileNumberMeta = const VerificationMeta(
    'mobileNumber',
  );
  @override
  late final GeneratedColumn<String> mobileNumber = GeneratedColumn<String>(
    'mobile_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _credentialHashMeta = const VerificationMeta(
    'credentialHash',
  );
  @override
  late final GeneratedColumn<String> credentialHash = GeneratedColumn<String>(
    'credential_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _credentialSaltMeta = const VerificationMeta(
    'credentialSalt',
  );
  @override
  late final GeneratedColumn<String> credentialSalt = GeneratedColumn<String>(
    'credential_salt',
    aliasedName,
    false,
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
  static const VerificationMeta _failedLoginAttemptsMeta =
      const VerificationMeta('failedLoginAttempts');
  @override
  late final GeneratedColumn<int> failedLoginAttempts = GeneratedColumn<int>(
    'failed_login_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lockedUntilMeta = const VerificationMeta(
    'lockedUntil',
  );
  @override
  late final GeneratedColumn<DateTime> lockedUntil = GeneratedColumn<DateTime>(
    'locked_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByAccountIdMeta =
      const VerificationMeta('createdByAccountId');
  @override
  late final GeneratedColumn<String> createdByAccountId =
      GeneratedColumn<String>(
        'created_by_account_id',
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
  static const VerificationMeta _deactivatedAtMeta = const VerificationMeta(
    'deactivatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deactivatedAt =
      GeneratedColumn<DateTime>(
        'deactivated_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    displayName,
    mobileNumber,
    email,
    role,
    credentialHash,
    credentialSalt,
    isActive,
    failedLoginAttempts,
    lockedUntil,
    createdByAccountId,
    createdAt,
    deactivatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Account> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('mobile_number')) {
      context.handle(
        _mobileNumberMeta,
        mobileNumber.isAcceptableOrUnknown(
          data['mobile_number']!,
          _mobileNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mobileNumberMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('credential_hash')) {
      context.handle(
        _credentialHashMeta,
        credentialHash.isAcceptableOrUnknown(
          data['credential_hash']!,
          _credentialHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_credentialHashMeta);
    }
    if (data.containsKey('credential_salt')) {
      context.handle(
        _credentialSaltMeta,
        credentialSalt.isAcceptableOrUnknown(
          data['credential_salt']!,
          _credentialSaltMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_credentialSaltMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('failed_login_attempts')) {
      context.handle(
        _failedLoginAttemptsMeta,
        failedLoginAttempts.isAcceptableOrUnknown(
          data['failed_login_attempts']!,
          _failedLoginAttemptsMeta,
        ),
      );
    }
    if (data.containsKey('locked_until')) {
      context.handle(
        _lockedUntilMeta,
        lockedUntil.isAcceptableOrUnknown(
          data['locked_until']!,
          _lockedUntilMeta,
        ),
      );
    }
    if (data.containsKey('created_by_account_id')) {
      context.handle(
        _createdByAccountIdMeta,
        createdByAccountId.isAcceptableOrUnknown(
          data['created_by_account_id']!,
          _createdByAccountIdMeta,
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
    if (data.containsKey('deactivated_at')) {
      context.handle(
        _deactivatedAtMeta,
        deactivatedAt.isAcceptableOrUnknown(
          data['deactivated_at']!,
          _deactivatedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {mobileNumber},
    {id, outletId},
  ];
  @override
  Account map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Account(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      mobileNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mobile_number'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      credentialHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}credential_hash'],
      )!,
      credentialSalt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}credential_salt'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      failedLoginAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}failed_login_attempts'],
      )!,
      lockedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}locked_until'],
      ),
      createdByAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_account_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      deactivatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deactivated_at'],
      ),
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }
}

class Account extends DataClass implements Insertable<Account> {
  final String id;
  final String? outletId;
  final String displayName;
  final String mobileNumber;
  final String? email;
  final String role;
  final String credentialHash;
  final String credentialSalt;
  final bool isActive;
  final int failedLoginAttempts;
  final DateTime? lockedUntil;
  final String? createdByAccountId;
  final DateTime createdAt;
  final DateTime? deactivatedAt;
  const Account({
    required this.id,
    this.outletId,
    required this.displayName,
    required this.mobileNumber,
    this.email,
    required this.role,
    required this.credentialHash,
    required this.credentialSalt,
    required this.isActive,
    required this.failedLoginAttempts,
    this.lockedUntil,
    this.createdByAccountId,
    required this.createdAt,
    this.deactivatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || outletId != null) {
      map['outlet_id'] = Variable<String>(outletId);
    }
    map['display_name'] = Variable<String>(displayName);
    map['mobile_number'] = Variable<String>(mobileNumber);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    map['role'] = Variable<String>(role);
    map['credential_hash'] = Variable<String>(credentialHash);
    map['credential_salt'] = Variable<String>(credentialSalt);
    map['is_active'] = Variable<bool>(isActive);
    map['failed_login_attempts'] = Variable<int>(failedLoginAttempts);
    if (!nullToAbsent || lockedUntil != null) {
      map['locked_until'] = Variable<DateTime>(lockedUntil);
    }
    if (!nullToAbsent || createdByAccountId != null) {
      map['created_by_account_id'] = Variable<String>(createdByAccountId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || deactivatedAt != null) {
      map['deactivated_at'] = Variable<DateTime>(deactivatedAt);
    }
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      outletId: outletId == null && nullToAbsent
          ? const Value.absent()
          : Value(outletId),
      displayName: Value(displayName),
      mobileNumber: Value(mobileNumber),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      role: Value(role),
      credentialHash: Value(credentialHash),
      credentialSalt: Value(credentialSalt),
      isActive: Value(isActive),
      failedLoginAttempts: Value(failedLoginAttempts),
      lockedUntil: lockedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(lockedUntil),
      createdByAccountId: createdByAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(createdByAccountId),
      createdAt: Value(createdAt),
      deactivatedAt: deactivatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deactivatedAt),
    );
  }

  factory Account.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Account(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String?>(json['outletId']),
      displayName: serializer.fromJson<String>(json['displayName']),
      mobileNumber: serializer.fromJson<String>(json['mobileNumber']),
      email: serializer.fromJson<String?>(json['email']),
      role: serializer.fromJson<String>(json['role']),
      credentialHash: serializer.fromJson<String>(json['credentialHash']),
      credentialSalt: serializer.fromJson<String>(json['credentialSalt']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      failedLoginAttempts: serializer.fromJson<int>(
        json['failedLoginAttempts'],
      ),
      lockedUntil: serializer.fromJson<DateTime?>(json['lockedUntil']),
      createdByAccountId: serializer.fromJson<String?>(
        json['createdByAccountId'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      deactivatedAt: serializer.fromJson<DateTime?>(json['deactivatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String?>(outletId),
      'displayName': serializer.toJson<String>(displayName),
      'mobileNumber': serializer.toJson<String>(mobileNumber),
      'email': serializer.toJson<String?>(email),
      'role': serializer.toJson<String>(role),
      'credentialHash': serializer.toJson<String>(credentialHash),
      'credentialSalt': serializer.toJson<String>(credentialSalt),
      'isActive': serializer.toJson<bool>(isActive),
      'failedLoginAttempts': serializer.toJson<int>(failedLoginAttempts),
      'lockedUntil': serializer.toJson<DateTime?>(lockedUntil),
      'createdByAccountId': serializer.toJson<String?>(createdByAccountId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'deactivatedAt': serializer.toJson<DateTime?>(deactivatedAt),
    };
  }

  Account copyWith({
    String? id,
    Value<String?> outletId = const Value.absent(),
    String? displayName,
    String? mobileNumber,
    Value<String?> email = const Value.absent(),
    String? role,
    String? credentialHash,
    String? credentialSalt,
    bool? isActive,
    int? failedLoginAttempts,
    Value<DateTime?> lockedUntil = const Value.absent(),
    Value<String?> createdByAccountId = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> deactivatedAt = const Value.absent(),
  }) => Account(
    id: id ?? this.id,
    outletId: outletId.present ? outletId.value : this.outletId,
    displayName: displayName ?? this.displayName,
    mobileNumber: mobileNumber ?? this.mobileNumber,
    email: email.present ? email.value : this.email,
    role: role ?? this.role,
    credentialHash: credentialHash ?? this.credentialHash,
    credentialSalt: credentialSalt ?? this.credentialSalt,
    isActive: isActive ?? this.isActive,
    failedLoginAttempts: failedLoginAttempts ?? this.failedLoginAttempts,
    lockedUntil: lockedUntil.present ? lockedUntil.value : this.lockedUntil,
    createdByAccountId: createdByAccountId.present
        ? createdByAccountId.value
        : this.createdByAccountId,
    createdAt: createdAt ?? this.createdAt,
    deactivatedAt: deactivatedAt.present
        ? deactivatedAt.value
        : this.deactivatedAt,
  );
  Account copyWithCompanion(AccountsCompanion data) {
    return Account(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      mobileNumber: data.mobileNumber.present
          ? data.mobileNumber.value
          : this.mobileNumber,
      email: data.email.present ? data.email.value : this.email,
      role: data.role.present ? data.role.value : this.role,
      credentialHash: data.credentialHash.present
          ? data.credentialHash.value
          : this.credentialHash,
      credentialSalt: data.credentialSalt.present
          ? data.credentialSalt.value
          : this.credentialSalt,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      failedLoginAttempts: data.failedLoginAttempts.present
          ? data.failedLoginAttempts.value
          : this.failedLoginAttempts,
      lockedUntil: data.lockedUntil.present
          ? data.lockedUntil.value
          : this.lockedUntil,
      createdByAccountId: data.createdByAccountId.present
          ? data.createdByAccountId.value
          : this.createdByAccountId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      deactivatedAt: data.deactivatedAt.present
          ? data.deactivatedAt.value
          : this.deactivatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Account(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('displayName: $displayName, ')
          ..write('mobileNumber: $mobileNumber, ')
          ..write('email: $email, ')
          ..write('role: $role, ')
          ..write('credentialHash: $credentialHash, ')
          ..write('credentialSalt: $credentialSalt, ')
          ..write('isActive: $isActive, ')
          ..write('failedLoginAttempts: $failedLoginAttempts, ')
          ..write('lockedUntil: $lockedUntil, ')
          ..write('createdByAccountId: $createdByAccountId, ')
          ..write('createdAt: $createdAt, ')
          ..write('deactivatedAt: $deactivatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    displayName,
    mobileNumber,
    email,
    role,
    credentialHash,
    credentialSalt,
    isActive,
    failedLoginAttempts,
    lockedUntil,
    createdByAccountId,
    createdAt,
    deactivatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.displayName == this.displayName &&
          other.mobileNumber == this.mobileNumber &&
          other.email == this.email &&
          other.role == this.role &&
          other.credentialHash == this.credentialHash &&
          other.credentialSalt == this.credentialSalt &&
          other.isActive == this.isActive &&
          other.failedLoginAttempts == this.failedLoginAttempts &&
          other.lockedUntil == this.lockedUntil &&
          other.createdByAccountId == this.createdByAccountId &&
          other.createdAt == this.createdAt &&
          other.deactivatedAt == this.deactivatedAt);
}

class AccountsCompanion extends UpdateCompanion<Account> {
  final Value<String> id;
  final Value<String?> outletId;
  final Value<String> displayName;
  final Value<String> mobileNumber;
  final Value<String?> email;
  final Value<String> role;
  final Value<String> credentialHash;
  final Value<String> credentialSalt;
  final Value<bool> isActive;
  final Value<int> failedLoginAttempts;
  final Value<DateTime?> lockedUntil;
  final Value<String?> createdByAccountId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> deactivatedAt;
  final Value<int> rowid;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.mobileNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.role = const Value.absent(),
    this.credentialHash = const Value.absent(),
    this.credentialSalt = const Value.absent(),
    this.isActive = const Value.absent(),
    this.failedLoginAttempts = const Value.absent(),
    this.lockedUntil = const Value.absent(),
    this.createdByAccountId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deactivatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountsCompanion.insert({
    required String id,
    this.outletId = const Value.absent(),
    required String displayName,
    required String mobileNumber,
    this.email = const Value.absent(),
    required String role,
    required String credentialHash,
    required String credentialSalt,
    this.isActive = const Value.absent(),
    this.failedLoginAttempts = const Value.absent(),
    this.lockedUntil = const Value.absent(),
    this.createdByAccountId = const Value.absent(),
    required DateTime createdAt,
    this.deactivatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       displayName = Value(displayName),
       mobileNumber = Value(mobileNumber),
       role = Value(role),
       credentialHash = Value(credentialHash),
       credentialSalt = Value(credentialSalt),
       createdAt = Value(createdAt);
  static Insertable<Account> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? displayName,
    Expression<String>? mobileNumber,
    Expression<String>? email,
    Expression<String>? role,
    Expression<String>? credentialHash,
    Expression<String>? credentialSalt,
    Expression<bool>? isActive,
    Expression<int>? failedLoginAttempts,
    Expression<DateTime>? lockedUntil,
    Expression<String>? createdByAccountId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? deactivatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (displayName != null) 'display_name': displayName,
      if (mobileNumber != null) 'mobile_number': mobileNumber,
      if (email != null) 'email': email,
      if (role != null) 'role': role,
      if (credentialHash != null) 'credential_hash': credentialHash,
      if (credentialSalt != null) 'credential_salt': credentialSalt,
      if (isActive != null) 'is_active': isActive,
      if (failedLoginAttempts != null)
        'failed_login_attempts': failedLoginAttempts,
      if (lockedUntil != null) 'locked_until': lockedUntil,
      if (createdByAccountId != null)
        'created_by_account_id': createdByAccountId,
      if (createdAt != null) 'created_at': createdAt,
      if (deactivatedAt != null) 'deactivated_at': deactivatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountsCompanion copyWith({
    Value<String>? id,
    Value<String?>? outletId,
    Value<String>? displayName,
    Value<String>? mobileNumber,
    Value<String?>? email,
    Value<String>? role,
    Value<String>? credentialHash,
    Value<String>? credentialSalt,
    Value<bool>? isActive,
    Value<int>? failedLoginAttempts,
    Value<DateTime?>? lockedUntil,
    Value<String?>? createdByAccountId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? deactivatedAt,
    Value<int>? rowid,
  }) {
    return AccountsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      displayName: displayName ?? this.displayName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      email: email ?? this.email,
      role: role ?? this.role,
      credentialHash: credentialHash ?? this.credentialHash,
      credentialSalt: credentialSalt ?? this.credentialSalt,
      isActive: isActive ?? this.isActive,
      failedLoginAttempts: failedLoginAttempts ?? this.failedLoginAttempts,
      lockedUntil: lockedUntil ?? this.lockedUntil,
      createdByAccountId: createdByAccountId ?? this.createdByAccountId,
      createdAt: createdAt ?? this.createdAt,
      deactivatedAt: deactivatedAt ?? this.deactivatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (mobileNumber.present) {
      map['mobile_number'] = Variable<String>(mobileNumber.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (credentialHash.present) {
      map['credential_hash'] = Variable<String>(credentialHash.value);
    }
    if (credentialSalt.present) {
      map['credential_salt'] = Variable<String>(credentialSalt.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (failedLoginAttempts.present) {
      map['failed_login_attempts'] = Variable<int>(failedLoginAttempts.value);
    }
    if (lockedUntil.present) {
      map['locked_until'] = Variable<DateTime>(lockedUntil.value);
    }
    if (createdByAccountId.present) {
      map['created_by_account_id'] = Variable<String>(createdByAccountId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (deactivatedAt.present) {
      map['deactivated_at'] = Variable<DateTime>(deactivatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('displayName: $displayName, ')
          ..write('mobileNumber: $mobileNumber, ')
          ..write('email: $email, ')
          ..write('role: $role, ')
          ..write('credentialHash: $credentialHash, ')
          ..write('credentialSalt: $credentialSalt, ')
          ..write('isActive: $isActive, ')
          ..write('failedLoginAttempts: $failedLoginAttempts, ')
          ..write('lockedUntil: $lockedUntil, ')
          ..write('createdByAccountId: $createdByAccountId, ')
          ..write('createdAt: $createdAt, ')
          ..write('deactivatedAt: $deactivatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShiftsTable extends Shifts with TableInfo<$ShiftsTable, Shift> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShiftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES outlets (id)',
    ),
  );
  static const VerificationMeta _operatorAccountIdMeta = const VerificationMeta(
    'operatorAccountId',
  );
  @override
  late final GeneratedColumn<String> operatorAccountId =
      GeneratedColumn<String>(
        'operator_account_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _employeeNameMeta = const VerificationMeta(
    'employeeName',
  );
  @override
  late final GeneratedColumn<String> employeeName = GeneratedColumn<String>(
    'employee_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('OPEN'),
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
    outletId,
    operatorAccountId,
    employeeName,
    startedAt,
    endedAt,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shifts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Shift> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('operator_account_id')) {
      context.handle(
        _operatorAccountIdMeta,
        operatorAccountId.isAcceptableOrUnknown(
          data['operator_account_id']!,
          _operatorAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('employee_name')) {
      context.handle(
        _employeeNameMeta,
        employeeName.isAcceptableOrUnknown(
          data['employee_name']!,
          _employeeNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_employeeNameMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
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
  Shift map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Shift(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      operatorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operator_account_id'],
      ),
      employeeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}employee_name'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ShiftsTable createAlias(String alias) {
    return $ShiftsTable(attachedDatabase, alias);
  }
}

class Shift extends DataClass implements Insertable<Shift> {
  final String id;
  final String outletId;
  final String? operatorAccountId;
  final String employeeName;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String status;
  final DateTime createdAt;
  const Shift({
    required this.id,
    required this.outletId,
    this.operatorAccountId,
    required this.employeeName,
    required this.startedAt,
    this.endedAt,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    if (!nullToAbsent || operatorAccountId != null) {
      map['operator_account_id'] = Variable<String>(operatorAccountId);
    }
    map['employee_name'] = Variable<String>(employeeName);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ShiftsCompanion toCompanion(bool nullToAbsent) {
    return ShiftsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      operatorAccountId: operatorAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(operatorAccountId),
      employeeName: Value(employeeName),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory Shift.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Shift(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      operatorAccountId: serializer.fromJson<String?>(
        json['operatorAccountId'],
      ),
      employeeName: serializer.fromJson<String>(json['employeeName']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'operatorAccountId': serializer.toJson<String?>(operatorAccountId),
      'employeeName': serializer.toJson<String>(employeeName),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Shift copyWith({
    String? id,
    String? outletId,
    Value<String?> operatorAccountId = const Value.absent(),
    String? employeeName,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    String? status,
    DateTime? createdAt,
  }) => Shift(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    operatorAccountId: operatorAccountId.present
        ? operatorAccountId.value
        : this.operatorAccountId,
    employeeName: employeeName ?? this.employeeName,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  Shift copyWithCompanion(ShiftsCompanion data) {
    return Shift(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      operatorAccountId: data.operatorAccountId.present
          ? data.operatorAccountId.value
          : this.operatorAccountId,
      employeeName: data.employeeName.present
          ? data.employeeName.value
          : this.employeeName,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Shift(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('operatorAccountId: $operatorAccountId, ')
          ..write('employeeName: $employeeName, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    operatorAccountId,
    employeeName,
    startedAt,
    endedAt,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Shift &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.operatorAccountId == this.operatorAccountId &&
          other.employeeName == this.employeeName &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class ShiftsCompanion extends UpdateCompanion<Shift> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String?> operatorAccountId;
  final Value<String> employeeName;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ShiftsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.operatorAccountId = const Value.absent(),
    this.employeeName = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShiftsCompanion.insert({
    required String id,
    required String outletId,
    this.operatorAccountId = const Value.absent(),
    required String employeeName,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       employeeName = Value(employeeName),
       startedAt = Value(startedAt),
       createdAt = Value(createdAt);
  static Insertable<Shift> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? operatorAccountId,
    Expression<String>? employeeName,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (operatorAccountId != null) 'operator_account_id': operatorAccountId,
      if (employeeName != null) 'employee_name': employeeName,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShiftsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String?>? operatorAccountId,
    Value<String>? employeeName,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ShiftsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      operatorAccountId: operatorAccountId ?? this.operatorAccountId,
      employeeName: employeeName ?? this.employeeName,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (operatorAccountId.present) {
      map['operator_account_id'] = Variable<String>(operatorAccountId.value);
    }
    if (employeeName.present) {
      map['employee_name'] = Variable<String>(employeeName.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShiftsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('operatorAccountId: $operatorAccountId, ')
          ..write('employeeName: $employeeName, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShiftNozzleAssignmentsTable extends ShiftNozzleAssignments
    with TableInfo<$ShiftNozzleAssignmentsTable, ShiftNozzleAssignment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShiftNozzleAssignmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shiftIdMeta = const VerificationMeta(
    'shiftId',
  );
  @override
  late final GeneratedColumn<String> shiftId = GeneratedColumn<String>(
    'shift_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES shifts (id)',
    ),
  );
  static const VerificationMeta _nozzleIdMeta = const VerificationMeta(
    'nozzleId',
  );
  @override
  late final GeneratedColumn<String> nozzleId = GeneratedColumn<String>(
    'nozzle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES nozzles (id)',
    ),
  );
  static const VerificationMeta _assignedAtMeta = const VerificationMeta(
    'assignedAt',
  );
  @override
  late final GeneratedColumn<DateTime> assignedAt = GeneratedColumn<DateTime>(
    'assigned_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, shiftId, nozzleId, assignedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shift_nozzle_assignments';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShiftNozzleAssignment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('shift_id')) {
      context.handle(
        _shiftIdMeta,
        shiftId.isAcceptableOrUnknown(data['shift_id']!, _shiftIdMeta),
      );
    } else if (isInserting) {
      context.missing(_shiftIdMeta);
    }
    if (data.containsKey('nozzle_id')) {
      context.handle(
        _nozzleIdMeta,
        nozzleId.isAcceptableOrUnknown(data['nozzle_id']!, _nozzleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_nozzleIdMeta);
    }
    if (data.containsKey('assigned_at')) {
      context.handle(
        _assignedAtMeta,
        assignedAt.isAcceptableOrUnknown(data['assigned_at']!, _assignedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_assignedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {shiftId, nozzleId},
  ];
  @override
  ShiftNozzleAssignment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShiftNozzleAssignment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      shiftId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shift_id'],
      )!,
      nozzleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nozzle_id'],
      )!,
      assignedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}assigned_at'],
      )!,
    );
  }

  @override
  $ShiftNozzleAssignmentsTable createAlias(String alias) {
    return $ShiftNozzleAssignmentsTable(attachedDatabase, alias);
  }
}

class ShiftNozzleAssignment extends DataClass
    implements Insertable<ShiftNozzleAssignment> {
  final String id;
  final String shiftId;
  final String nozzleId;
  final DateTime assignedAt;
  const ShiftNozzleAssignment({
    required this.id,
    required this.shiftId,
    required this.nozzleId,
    required this.assignedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['shift_id'] = Variable<String>(shiftId);
    map['nozzle_id'] = Variable<String>(nozzleId);
    map['assigned_at'] = Variable<DateTime>(assignedAt);
    return map;
  }

  ShiftNozzleAssignmentsCompanion toCompanion(bool nullToAbsent) {
    return ShiftNozzleAssignmentsCompanion(
      id: Value(id),
      shiftId: Value(shiftId),
      nozzleId: Value(nozzleId),
      assignedAt: Value(assignedAt),
    );
  }

  factory ShiftNozzleAssignment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShiftNozzleAssignment(
      id: serializer.fromJson<String>(json['id']),
      shiftId: serializer.fromJson<String>(json['shiftId']),
      nozzleId: serializer.fromJson<String>(json['nozzleId']),
      assignedAt: serializer.fromJson<DateTime>(json['assignedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'shiftId': serializer.toJson<String>(shiftId),
      'nozzleId': serializer.toJson<String>(nozzleId),
      'assignedAt': serializer.toJson<DateTime>(assignedAt),
    };
  }

  ShiftNozzleAssignment copyWith({
    String? id,
    String? shiftId,
    String? nozzleId,
    DateTime? assignedAt,
  }) => ShiftNozzleAssignment(
    id: id ?? this.id,
    shiftId: shiftId ?? this.shiftId,
    nozzleId: nozzleId ?? this.nozzleId,
    assignedAt: assignedAt ?? this.assignedAt,
  );
  ShiftNozzleAssignment copyWithCompanion(
    ShiftNozzleAssignmentsCompanion data,
  ) {
    return ShiftNozzleAssignment(
      id: data.id.present ? data.id.value : this.id,
      shiftId: data.shiftId.present ? data.shiftId.value : this.shiftId,
      nozzleId: data.nozzleId.present ? data.nozzleId.value : this.nozzleId,
      assignedAt: data.assignedAt.present
          ? data.assignedAt.value
          : this.assignedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShiftNozzleAssignment(')
          ..write('id: $id, ')
          ..write('shiftId: $shiftId, ')
          ..write('nozzleId: $nozzleId, ')
          ..write('assignedAt: $assignedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, shiftId, nozzleId, assignedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShiftNozzleAssignment &&
          other.id == this.id &&
          other.shiftId == this.shiftId &&
          other.nozzleId == this.nozzleId &&
          other.assignedAt == this.assignedAt);
}

class ShiftNozzleAssignmentsCompanion
    extends UpdateCompanion<ShiftNozzleAssignment> {
  final Value<String> id;
  final Value<String> shiftId;
  final Value<String> nozzleId;
  final Value<DateTime> assignedAt;
  final Value<int> rowid;
  const ShiftNozzleAssignmentsCompanion({
    this.id = const Value.absent(),
    this.shiftId = const Value.absent(),
    this.nozzleId = const Value.absent(),
    this.assignedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShiftNozzleAssignmentsCompanion.insert({
    required String id,
    required String shiftId,
    required String nozzleId,
    required DateTime assignedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       shiftId = Value(shiftId),
       nozzleId = Value(nozzleId),
       assignedAt = Value(assignedAt);
  static Insertable<ShiftNozzleAssignment> custom({
    Expression<String>? id,
    Expression<String>? shiftId,
    Expression<String>? nozzleId,
    Expression<DateTime>? assignedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shiftId != null) 'shift_id': shiftId,
      if (nozzleId != null) 'nozzle_id': nozzleId,
      if (assignedAt != null) 'assigned_at': assignedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShiftNozzleAssignmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? shiftId,
    Value<String>? nozzleId,
    Value<DateTime>? assignedAt,
    Value<int>? rowid,
  }) {
    return ShiftNozzleAssignmentsCompanion(
      id: id ?? this.id,
      shiftId: shiftId ?? this.shiftId,
      nozzleId: nozzleId ?? this.nozzleId,
      assignedAt: assignedAt ?? this.assignedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (shiftId.present) {
      map['shift_id'] = Variable<String>(shiftId.value);
    }
    if (nozzleId.present) {
      map['nozzle_id'] = Variable<String>(nozzleId.value);
    }
    if (assignedAt.present) {
      map['assigned_at'] = Variable<DateTime>(assignedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShiftNozzleAssignmentsCompanion(')
          ..write('id: $id, ')
          ..write('shiftId: $shiftId, ')
          ..write('nozzleId: $nozzleId, ')
          ..write('assignedAt: $assignedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NozzleReadingsTable extends NozzleReadings
    with TableInfo<$NozzleReadingsTable, NozzleReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NozzleReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES outlets (id)',
    ),
  );
  static const VerificationMeta _nozzleIdMeta = const VerificationMeta(
    'nozzleId',
  );
  @override
  late final GeneratedColumn<String> nozzleId = GeneratedColumn<String>(
    'nozzle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES nozzles (id)',
    ),
  );
  static const VerificationMeta _shiftIdMeta = const VerificationMeta(
    'shiftId',
  );
  @override
  late final GeneratedColumn<String> shiftId = GeneratedColumn<String>(
    'shift_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES shifts (id)',
    ),
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id)',
    ),
  );
  static const VerificationMeta _recordedByAccountIdMeta =
      const VerificationMeta('recordedByAccountId');
  @override
  late final GeneratedColumn<String> recordedByAccountId =
      GeneratedColumn<String>(
        'recorded_by_account_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _openingMilliLitresMeta =
      const VerificationMeta('openingMilliLitres');
  @override
  late final GeneratedColumn<int> openingMilliLitres = GeneratedColumn<int>(
    'opening_milli_litres',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _closingMilliLitresMeta =
      const VerificationMeta('closingMilliLitres');
  @override
  late final GeneratedColumn<int> closingMilliLitres = GeneratedColumn<int>(
    'closing_milli_litres',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ordinaryTestingDispensedMilliLitresMeta =
      const VerificationMeta('ordinaryTestingDispensedMilliLitres');
  @override
  late final GeneratedColumn<int> ordinaryTestingDispensedMilliLitres =
      GeneratedColumn<int>(
        'ordinary_testing_dispensed_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _ordinaryTestingReturnedMilliLitresMeta =
      const VerificationMeta('ordinaryTestingReturnedMilliLitres');
  @override
  late final GeneratedColumn<int> ordinaryTestingReturnedMilliLitres =
      GeneratedColumn<int>(
        'ordinary_testing_returned_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _densityTestingDispensedMilliLitresMeta =
      const VerificationMeta('densityTestingDispensedMilliLitres');
  @override
  late final GeneratedColumn<int> densityTestingDispensedMilliLitres =
      GeneratedColumn<int>(
        'density_testing_dispensed_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _densityTestingReturnedMilliLitresMeta =
      const VerificationMeta('densityTestingReturnedMilliLitres');
  @override
  late final GeneratedColumn<int> densityTestingReturnedMilliLitres =
      GeneratedColumn<int>(
        'density_testing_returned_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _fuelPricePaisePerLitreMeta =
      const VerificationMeta('fuelPricePaisePerLitre');
  @override
  late final GeneratedColumn<int> fuelPricePaisePerLitre = GeneratedColumn<int>(
    'fuel_price_paise_per_litre',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netSalesMilliLitresMeta =
      const VerificationMeta('netSalesMilliLitres');
  @override
  late final GeneratedColumn<int> netSalesMilliLitres = GeneratedColumn<int>(
    'net_sales_milli_litres',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _salesAmountPaiseMeta = const VerificationMeta(
    'salesAmountPaise',
  );
  @override
  late final GeneratedColumn<int> salesAmountPaise = GeneratedColumn<int>(
    'sales_amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    nozzleId,
    shiftId,
    productId,
    recordedByAccountId,
    openingMilliLitres,
    closingMilliLitres,
    ordinaryTestingDispensedMilliLitres,
    ordinaryTestingReturnedMilliLitres,
    densityTestingDispensedMilliLitres,
    densityTestingReturnedMilliLitres,
    fuelPricePaisePerLitre,
    netSalesMilliLitres,
    salesAmountPaise,
    recordedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nozzle_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<NozzleReading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('nozzle_id')) {
      context.handle(
        _nozzleIdMeta,
        nozzleId.isAcceptableOrUnknown(data['nozzle_id']!, _nozzleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_nozzleIdMeta);
    }
    if (data.containsKey('shift_id')) {
      context.handle(
        _shiftIdMeta,
        shiftId.isAcceptableOrUnknown(data['shift_id']!, _shiftIdMeta),
      );
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    }
    if (data.containsKey('recorded_by_account_id')) {
      context.handle(
        _recordedByAccountIdMeta,
        recordedByAccountId.isAcceptableOrUnknown(
          data['recorded_by_account_id']!,
          _recordedByAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('opening_milli_litres')) {
      context.handle(
        _openingMilliLitresMeta,
        openingMilliLitres.isAcceptableOrUnknown(
          data['opening_milli_litres']!,
          _openingMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_openingMilliLitresMeta);
    }
    if (data.containsKey('closing_milli_litres')) {
      context.handle(
        _closingMilliLitresMeta,
        closingMilliLitres.isAcceptableOrUnknown(
          data['closing_milli_litres']!,
          _closingMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_closingMilliLitresMeta);
    }
    if (data.containsKey('ordinary_testing_dispensed_milli_litres')) {
      context.handle(
        _ordinaryTestingDispensedMilliLitresMeta,
        ordinaryTestingDispensedMilliLitres.isAcceptableOrUnknown(
          data['ordinary_testing_dispensed_milli_litres']!,
          _ordinaryTestingDispensedMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ordinaryTestingDispensedMilliLitresMeta);
    }
    if (data.containsKey('ordinary_testing_returned_milli_litres')) {
      context.handle(
        _ordinaryTestingReturnedMilliLitresMeta,
        ordinaryTestingReturnedMilliLitres.isAcceptableOrUnknown(
          data['ordinary_testing_returned_milli_litres']!,
          _ordinaryTestingReturnedMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ordinaryTestingReturnedMilliLitresMeta);
    }
    if (data.containsKey('density_testing_dispensed_milli_litres')) {
      context.handle(
        _densityTestingDispensedMilliLitresMeta,
        densityTestingDispensedMilliLitres.isAcceptableOrUnknown(
          data['density_testing_dispensed_milli_litres']!,
          _densityTestingDispensedMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_densityTestingDispensedMilliLitresMeta);
    }
    if (data.containsKey('density_testing_returned_milli_litres')) {
      context.handle(
        _densityTestingReturnedMilliLitresMeta,
        densityTestingReturnedMilliLitres.isAcceptableOrUnknown(
          data['density_testing_returned_milli_litres']!,
          _densityTestingReturnedMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_densityTestingReturnedMilliLitresMeta);
    }
    if (data.containsKey('fuel_price_paise_per_litre')) {
      context.handle(
        _fuelPricePaisePerLitreMeta,
        fuelPricePaisePerLitre.isAcceptableOrUnknown(
          data['fuel_price_paise_per_litre']!,
          _fuelPricePaisePerLitreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fuelPricePaisePerLitreMeta);
    }
    if (data.containsKey('net_sales_milli_litres')) {
      context.handle(
        _netSalesMilliLitresMeta,
        netSalesMilliLitres.isAcceptableOrUnknown(
          data['net_sales_milli_litres']!,
          _netSalesMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_netSalesMilliLitresMeta);
    }
    if (data.containsKey('sales_amount_paise')) {
      context.handle(
        _salesAmountPaiseMeta,
        salesAmountPaise.isAcceptableOrUnknown(
          data['sales_amount_paise']!,
          _salesAmountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_salesAmountPaiseMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {shiftId, nozzleId},
  ];
  @override
  NozzleReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NozzleReading(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      nozzleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nozzle_id'],
      )!,
      shiftId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shift_id'],
      ),
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      ),
      recordedByAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recorded_by_account_id'],
      ),
      openingMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}opening_milli_litres'],
      )!,
      closingMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}closing_milli_litres'],
      )!,
      ordinaryTestingDispensedMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordinary_testing_dispensed_milli_litres'],
      )!,
      ordinaryTestingReturnedMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordinary_testing_returned_milli_litres'],
      )!,
      densityTestingDispensedMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}density_testing_dispensed_milli_litres'],
      )!,
      densityTestingReturnedMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}density_testing_returned_milli_litres'],
      )!,
      fuelPricePaisePerLitre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fuel_price_paise_per_litre'],
      )!,
      netSalesMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_sales_milli_litres'],
      )!,
      salesAmountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sales_amount_paise'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  $NozzleReadingsTable createAlias(String alias) {
    return $NozzleReadingsTable(attachedDatabase, alias);
  }
}

class NozzleReading extends DataClass implements Insertable<NozzleReading> {
  final String id;
  final String outletId;
  final String nozzleId;
  final String? shiftId;
  final String? productId;
  final String? recordedByAccountId;
  final int openingMilliLitres;
  final int closingMilliLitres;
  final int ordinaryTestingDispensedMilliLitres;
  final int ordinaryTestingReturnedMilliLitres;
  final int densityTestingDispensedMilliLitres;
  final int densityTestingReturnedMilliLitres;
  final int fuelPricePaisePerLitre;
  final int netSalesMilliLitres;
  final int salesAmountPaise;
  final DateTime recordedAt;
  const NozzleReading({
    required this.id,
    required this.outletId,
    required this.nozzleId,
    this.shiftId,
    this.productId,
    this.recordedByAccountId,
    required this.openingMilliLitres,
    required this.closingMilliLitres,
    required this.ordinaryTestingDispensedMilliLitres,
    required this.ordinaryTestingReturnedMilliLitres,
    required this.densityTestingDispensedMilliLitres,
    required this.densityTestingReturnedMilliLitres,
    required this.fuelPricePaisePerLitre,
    required this.netSalesMilliLitres,
    required this.salesAmountPaise,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['nozzle_id'] = Variable<String>(nozzleId);
    if (!nullToAbsent || shiftId != null) {
      map['shift_id'] = Variable<String>(shiftId);
    }
    if (!nullToAbsent || productId != null) {
      map['product_id'] = Variable<String>(productId);
    }
    if (!nullToAbsent || recordedByAccountId != null) {
      map['recorded_by_account_id'] = Variable<String>(recordedByAccountId);
    }
    map['opening_milli_litres'] = Variable<int>(openingMilliLitres);
    map['closing_milli_litres'] = Variable<int>(closingMilliLitres);
    map['ordinary_testing_dispensed_milli_litres'] = Variable<int>(
      ordinaryTestingDispensedMilliLitres,
    );
    map['ordinary_testing_returned_milli_litres'] = Variable<int>(
      ordinaryTestingReturnedMilliLitres,
    );
    map['density_testing_dispensed_milli_litres'] = Variable<int>(
      densityTestingDispensedMilliLitres,
    );
    map['density_testing_returned_milli_litres'] = Variable<int>(
      densityTestingReturnedMilliLitres,
    );
    map['fuel_price_paise_per_litre'] = Variable<int>(fuelPricePaisePerLitre);
    map['net_sales_milli_litres'] = Variable<int>(netSalesMilliLitres);
    map['sales_amount_paise'] = Variable<int>(salesAmountPaise);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  NozzleReadingsCompanion toCompanion(bool nullToAbsent) {
    return NozzleReadingsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      nozzleId: Value(nozzleId),
      shiftId: shiftId == null && nullToAbsent
          ? const Value.absent()
          : Value(shiftId),
      productId: productId == null && nullToAbsent
          ? const Value.absent()
          : Value(productId),
      recordedByAccountId: recordedByAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(recordedByAccountId),
      openingMilliLitres: Value(openingMilliLitres),
      closingMilliLitres: Value(closingMilliLitres),
      ordinaryTestingDispensedMilliLitres: Value(
        ordinaryTestingDispensedMilliLitres,
      ),
      ordinaryTestingReturnedMilliLitres: Value(
        ordinaryTestingReturnedMilliLitres,
      ),
      densityTestingDispensedMilliLitres: Value(
        densityTestingDispensedMilliLitres,
      ),
      densityTestingReturnedMilliLitres: Value(
        densityTestingReturnedMilliLitres,
      ),
      fuelPricePaisePerLitre: Value(fuelPricePaisePerLitre),
      netSalesMilliLitres: Value(netSalesMilliLitres),
      salesAmountPaise: Value(salesAmountPaise),
      recordedAt: Value(recordedAt),
    );
  }

  factory NozzleReading.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NozzleReading(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      nozzleId: serializer.fromJson<String>(json['nozzleId']),
      shiftId: serializer.fromJson<String?>(json['shiftId']),
      productId: serializer.fromJson<String?>(json['productId']),
      recordedByAccountId: serializer.fromJson<String?>(
        json['recordedByAccountId'],
      ),
      openingMilliLitres: serializer.fromJson<int>(json['openingMilliLitres']),
      closingMilliLitres: serializer.fromJson<int>(json['closingMilliLitres']),
      ordinaryTestingDispensedMilliLitres: serializer.fromJson<int>(
        json['ordinaryTestingDispensedMilliLitres'],
      ),
      ordinaryTestingReturnedMilliLitres: serializer.fromJson<int>(
        json['ordinaryTestingReturnedMilliLitres'],
      ),
      densityTestingDispensedMilliLitres: serializer.fromJson<int>(
        json['densityTestingDispensedMilliLitres'],
      ),
      densityTestingReturnedMilliLitres: serializer.fromJson<int>(
        json['densityTestingReturnedMilliLitres'],
      ),
      fuelPricePaisePerLitre: serializer.fromJson<int>(
        json['fuelPricePaisePerLitre'],
      ),
      netSalesMilliLitres: serializer.fromJson<int>(
        json['netSalesMilliLitres'],
      ),
      salesAmountPaise: serializer.fromJson<int>(json['salesAmountPaise']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'nozzleId': serializer.toJson<String>(nozzleId),
      'shiftId': serializer.toJson<String?>(shiftId),
      'productId': serializer.toJson<String?>(productId),
      'recordedByAccountId': serializer.toJson<String?>(recordedByAccountId),
      'openingMilliLitres': serializer.toJson<int>(openingMilliLitres),
      'closingMilliLitres': serializer.toJson<int>(closingMilliLitres),
      'ordinaryTestingDispensedMilliLitres': serializer.toJson<int>(
        ordinaryTestingDispensedMilliLitres,
      ),
      'ordinaryTestingReturnedMilliLitres': serializer.toJson<int>(
        ordinaryTestingReturnedMilliLitres,
      ),
      'densityTestingDispensedMilliLitres': serializer.toJson<int>(
        densityTestingDispensedMilliLitres,
      ),
      'densityTestingReturnedMilliLitres': serializer.toJson<int>(
        densityTestingReturnedMilliLitres,
      ),
      'fuelPricePaisePerLitre': serializer.toJson<int>(fuelPricePaisePerLitre),
      'netSalesMilliLitres': serializer.toJson<int>(netSalesMilliLitres),
      'salesAmountPaise': serializer.toJson<int>(salesAmountPaise),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  NozzleReading copyWith({
    String? id,
    String? outletId,
    String? nozzleId,
    Value<String?> shiftId = const Value.absent(),
    Value<String?> productId = const Value.absent(),
    Value<String?> recordedByAccountId = const Value.absent(),
    int? openingMilliLitres,
    int? closingMilliLitres,
    int? ordinaryTestingDispensedMilliLitres,
    int? ordinaryTestingReturnedMilliLitres,
    int? densityTestingDispensedMilliLitres,
    int? densityTestingReturnedMilliLitres,
    int? fuelPricePaisePerLitre,
    int? netSalesMilliLitres,
    int? salesAmountPaise,
    DateTime? recordedAt,
  }) => NozzleReading(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    nozzleId: nozzleId ?? this.nozzleId,
    shiftId: shiftId.present ? shiftId.value : this.shiftId,
    productId: productId.present ? productId.value : this.productId,
    recordedByAccountId: recordedByAccountId.present
        ? recordedByAccountId.value
        : this.recordedByAccountId,
    openingMilliLitres: openingMilliLitres ?? this.openingMilliLitres,
    closingMilliLitres: closingMilliLitres ?? this.closingMilliLitres,
    ordinaryTestingDispensedMilliLitres:
        ordinaryTestingDispensedMilliLitres ??
        this.ordinaryTestingDispensedMilliLitres,
    ordinaryTestingReturnedMilliLitres:
        ordinaryTestingReturnedMilliLitres ??
        this.ordinaryTestingReturnedMilliLitres,
    densityTestingDispensedMilliLitres:
        densityTestingDispensedMilliLitres ??
        this.densityTestingDispensedMilliLitres,
    densityTestingReturnedMilliLitres:
        densityTestingReturnedMilliLitres ??
        this.densityTestingReturnedMilliLitres,
    fuelPricePaisePerLitre:
        fuelPricePaisePerLitre ?? this.fuelPricePaisePerLitre,
    netSalesMilliLitres: netSalesMilliLitres ?? this.netSalesMilliLitres,
    salesAmountPaise: salesAmountPaise ?? this.salesAmountPaise,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  NozzleReading copyWithCompanion(NozzleReadingsCompanion data) {
    return NozzleReading(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      nozzleId: data.nozzleId.present ? data.nozzleId.value : this.nozzleId,
      shiftId: data.shiftId.present ? data.shiftId.value : this.shiftId,
      productId: data.productId.present ? data.productId.value : this.productId,
      recordedByAccountId: data.recordedByAccountId.present
          ? data.recordedByAccountId.value
          : this.recordedByAccountId,
      openingMilliLitres: data.openingMilliLitres.present
          ? data.openingMilliLitres.value
          : this.openingMilliLitres,
      closingMilliLitres: data.closingMilliLitres.present
          ? data.closingMilliLitres.value
          : this.closingMilliLitres,
      ordinaryTestingDispensedMilliLitres:
          data.ordinaryTestingDispensedMilliLitres.present
          ? data.ordinaryTestingDispensedMilliLitres.value
          : this.ordinaryTestingDispensedMilliLitres,
      ordinaryTestingReturnedMilliLitres:
          data.ordinaryTestingReturnedMilliLitres.present
          ? data.ordinaryTestingReturnedMilliLitres.value
          : this.ordinaryTestingReturnedMilliLitres,
      densityTestingDispensedMilliLitres:
          data.densityTestingDispensedMilliLitres.present
          ? data.densityTestingDispensedMilliLitres.value
          : this.densityTestingDispensedMilliLitres,
      densityTestingReturnedMilliLitres:
          data.densityTestingReturnedMilliLitres.present
          ? data.densityTestingReturnedMilliLitres.value
          : this.densityTestingReturnedMilliLitres,
      fuelPricePaisePerLitre: data.fuelPricePaisePerLitre.present
          ? data.fuelPricePaisePerLitre.value
          : this.fuelPricePaisePerLitre,
      netSalesMilliLitres: data.netSalesMilliLitres.present
          ? data.netSalesMilliLitres.value
          : this.netSalesMilliLitres,
      salesAmountPaise: data.salesAmountPaise.present
          ? data.salesAmountPaise.value
          : this.salesAmountPaise,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NozzleReading(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('nozzleId: $nozzleId, ')
          ..write('shiftId: $shiftId, ')
          ..write('productId: $productId, ')
          ..write('recordedByAccountId: $recordedByAccountId, ')
          ..write('openingMilliLitres: $openingMilliLitres, ')
          ..write('closingMilliLitres: $closingMilliLitres, ')
          ..write(
            'ordinaryTestingDispensedMilliLitres: $ordinaryTestingDispensedMilliLitres, ',
          )
          ..write(
            'ordinaryTestingReturnedMilliLitres: $ordinaryTestingReturnedMilliLitres, ',
          )
          ..write(
            'densityTestingDispensedMilliLitres: $densityTestingDispensedMilliLitres, ',
          )
          ..write(
            'densityTestingReturnedMilliLitres: $densityTestingReturnedMilliLitres, ',
          )
          ..write('fuelPricePaisePerLitre: $fuelPricePaisePerLitre, ')
          ..write('netSalesMilliLitres: $netSalesMilliLitres, ')
          ..write('salesAmountPaise: $salesAmountPaise, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    nozzleId,
    shiftId,
    productId,
    recordedByAccountId,
    openingMilliLitres,
    closingMilliLitres,
    ordinaryTestingDispensedMilliLitres,
    ordinaryTestingReturnedMilliLitres,
    densityTestingDispensedMilliLitres,
    densityTestingReturnedMilliLitres,
    fuelPricePaisePerLitre,
    netSalesMilliLitres,
    salesAmountPaise,
    recordedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NozzleReading &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.nozzleId == this.nozzleId &&
          other.shiftId == this.shiftId &&
          other.productId == this.productId &&
          other.recordedByAccountId == this.recordedByAccountId &&
          other.openingMilliLitres == this.openingMilliLitres &&
          other.closingMilliLitres == this.closingMilliLitres &&
          other.ordinaryTestingDispensedMilliLitres ==
              this.ordinaryTestingDispensedMilliLitres &&
          other.ordinaryTestingReturnedMilliLitres ==
              this.ordinaryTestingReturnedMilliLitres &&
          other.densityTestingDispensedMilliLitres ==
              this.densityTestingDispensedMilliLitres &&
          other.densityTestingReturnedMilliLitres ==
              this.densityTestingReturnedMilliLitres &&
          other.fuelPricePaisePerLitre == this.fuelPricePaisePerLitre &&
          other.netSalesMilliLitres == this.netSalesMilliLitres &&
          other.salesAmountPaise == this.salesAmountPaise &&
          other.recordedAt == this.recordedAt);
}

class NozzleReadingsCompanion extends UpdateCompanion<NozzleReading> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> nozzleId;
  final Value<String?> shiftId;
  final Value<String?> productId;
  final Value<String?> recordedByAccountId;
  final Value<int> openingMilliLitres;
  final Value<int> closingMilliLitres;
  final Value<int> ordinaryTestingDispensedMilliLitres;
  final Value<int> ordinaryTestingReturnedMilliLitres;
  final Value<int> densityTestingDispensedMilliLitres;
  final Value<int> densityTestingReturnedMilliLitres;
  final Value<int> fuelPricePaisePerLitre;
  final Value<int> netSalesMilliLitres;
  final Value<int> salesAmountPaise;
  final Value<DateTime> recordedAt;
  final Value<int> rowid;
  const NozzleReadingsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.nozzleId = const Value.absent(),
    this.shiftId = const Value.absent(),
    this.productId = const Value.absent(),
    this.recordedByAccountId = const Value.absent(),
    this.openingMilliLitres = const Value.absent(),
    this.closingMilliLitres = const Value.absent(),
    this.ordinaryTestingDispensedMilliLitres = const Value.absent(),
    this.ordinaryTestingReturnedMilliLitres = const Value.absent(),
    this.densityTestingDispensedMilliLitres = const Value.absent(),
    this.densityTestingReturnedMilliLitres = const Value.absent(),
    this.fuelPricePaisePerLitre = const Value.absent(),
    this.netSalesMilliLitres = const Value.absent(),
    this.salesAmountPaise = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NozzleReadingsCompanion.insert({
    required String id,
    required String outletId,
    required String nozzleId,
    this.shiftId = const Value.absent(),
    this.productId = const Value.absent(),
    this.recordedByAccountId = const Value.absent(),
    required int openingMilliLitres,
    required int closingMilliLitres,
    required int ordinaryTestingDispensedMilliLitres,
    required int ordinaryTestingReturnedMilliLitres,
    required int densityTestingDispensedMilliLitres,
    required int densityTestingReturnedMilliLitres,
    required int fuelPricePaisePerLitre,
    required int netSalesMilliLitres,
    required int salesAmountPaise,
    required DateTime recordedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       nozzleId = Value(nozzleId),
       openingMilliLitres = Value(openingMilliLitres),
       closingMilliLitres = Value(closingMilliLitres),
       ordinaryTestingDispensedMilliLitres = Value(
         ordinaryTestingDispensedMilliLitres,
       ),
       ordinaryTestingReturnedMilliLitres = Value(
         ordinaryTestingReturnedMilliLitres,
       ),
       densityTestingDispensedMilliLitres = Value(
         densityTestingDispensedMilliLitres,
       ),
       densityTestingReturnedMilliLitres = Value(
         densityTestingReturnedMilliLitres,
       ),
       fuelPricePaisePerLitre = Value(fuelPricePaisePerLitre),
       netSalesMilliLitres = Value(netSalesMilliLitres),
       salesAmountPaise = Value(salesAmountPaise),
       recordedAt = Value(recordedAt);
  static Insertable<NozzleReading> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? nozzleId,
    Expression<String>? shiftId,
    Expression<String>? productId,
    Expression<String>? recordedByAccountId,
    Expression<int>? openingMilliLitres,
    Expression<int>? closingMilliLitres,
    Expression<int>? ordinaryTestingDispensedMilliLitres,
    Expression<int>? ordinaryTestingReturnedMilliLitres,
    Expression<int>? densityTestingDispensedMilliLitres,
    Expression<int>? densityTestingReturnedMilliLitres,
    Expression<int>? fuelPricePaisePerLitre,
    Expression<int>? netSalesMilliLitres,
    Expression<int>? salesAmountPaise,
    Expression<DateTime>? recordedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (nozzleId != null) 'nozzle_id': nozzleId,
      if (shiftId != null) 'shift_id': shiftId,
      if (productId != null) 'product_id': productId,
      if (recordedByAccountId != null)
        'recorded_by_account_id': recordedByAccountId,
      if (openingMilliLitres != null)
        'opening_milli_litres': openingMilliLitres,
      if (closingMilliLitres != null)
        'closing_milli_litres': closingMilliLitres,
      if (ordinaryTestingDispensedMilliLitres != null)
        'ordinary_testing_dispensed_milli_litres':
            ordinaryTestingDispensedMilliLitres,
      if (ordinaryTestingReturnedMilliLitres != null)
        'ordinary_testing_returned_milli_litres':
            ordinaryTestingReturnedMilliLitres,
      if (densityTestingDispensedMilliLitres != null)
        'density_testing_dispensed_milli_litres':
            densityTestingDispensedMilliLitres,
      if (densityTestingReturnedMilliLitres != null)
        'density_testing_returned_milli_litres':
            densityTestingReturnedMilliLitres,
      if (fuelPricePaisePerLitre != null)
        'fuel_price_paise_per_litre': fuelPricePaisePerLitre,
      if (netSalesMilliLitres != null)
        'net_sales_milli_litres': netSalesMilliLitres,
      if (salesAmountPaise != null) 'sales_amount_paise': salesAmountPaise,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NozzleReadingsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? nozzleId,
    Value<String?>? shiftId,
    Value<String?>? productId,
    Value<String?>? recordedByAccountId,
    Value<int>? openingMilliLitres,
    Value<int>? closingMilliLitres,
    Value<int>? ordinaryTestingDispensedMilliLitres,
    Value<int>? ordinaryTestingReturnedMilliLitres,
    Value<int>? densityTestingDispensedMilliLitres,
    Value<int>? densityTestingReturnedMilliLitres,
    Value<int>? fuelPricePaisePerLitre,
    Value<int>? netSalesMilliLitres,
    Value<int>? salesAmountPaise,
    Value<DateTime>? recordedAt,
    Value<int>? rowid,
  }) {
    return NozzleReadingsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      nozzleId: nozzleId ?? this.nozzleId,
      shiftId: shiftId ?? this.shiftId,
      productId: productId ?? this.productId,
      recordedByAccountId: recordedByAccountId ?? this.recordedByAccountId,
      openingMilliLitres: openingMilliLitres ?? this.openingMilliLitres,
      closingMilliLitres: closingMilliLitres ?? this.closingMilliLitres,
      ordinaryTestingDispensedMilliLitres:
          ordinaryTestingDispensedMilliLitres ??
          this.ordinaryTestingDispensedMilliLitres,
      ordinaryTestingReturnedMilliLitres:
          ordinaryTestingReturnedMilliLitres ??
          this.ordinaryTestingReturnedMilliLitres,
      densityTestingDispensedMilliLitres:
          densityTestingDispensedMilliLitres ??
          this.densityTestingDispensedMilliLitres,
      densityTestingReturnedMilliLitres:
          densityTestingReturnedMilliLitres ??
          this.densityTestingReturnedMilliLitres,
      fuelPricePaisePerLitre:
          fuelPricePaisePerLitre ?? this.fuelPricePaisePerLitre,
      netSalesMilliLitres: netSalesMilliLitres ?? this.netSalesMilliLitres,
      salesAmountPaise: salesAmountPaise ?? this.salesAmountPaise,
      recordedAt: recordedAt ?? this.recordedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (nozzleId.present) {
      map['nozzle_id'] = Variable<String>(nozzleId.value);
    }
    if (shiftId.present) {
      map['shift_id'] = Variable<String>(shiftId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (recordedByAccountId.present) {
      map['recorded_by_account_id'] = Variable<String>(
        recordedByAccountId.value,
      );
    }
    if (openingMilliLitres.present) {
      map['opening_milli_litres'] = Variable<int>(openingMilliLitres.value);
    }
    if (closingMilliLitres.present) {
      map['closing_milli_litres'] = Variable<int>(closingMilliLitres.value);
    }
    if (ordinaryTestingDispensedMilliLitres.present) {
      map['ordinary_testing_dispensed_milli_litres'] = Variable<int>(
        ordinaryTestingDispensedMilliLitres.value,
      );
    }
    if (ordinaryTestingReturnedMilliLitres.present) {
      map['ordinary_testing_returned_milli_litres'] = Variable<int>(
        ordinaryTestingReturnedMilliLitres.value,
      );
    }
    if (densityTestingDispensedMilliLitres.present) {
      map['density_testing_dispensed_milli_litres'] = Variable<int>(
        densityTestingDispensedMilliLitres.value,
      );
    }
    if (densityTestingReturnedMilliLitres.present) {
      map['density_testing_returned_milli_litres'] = Variable<int>(
        densityTestingReturnedMilliLitres.value,
      );
    }
    if (fuelPricePaisePerLitre.present) {
      map['fuel_price_paise_per_litre'] = Variable<int>(
        fuelPricePaisePerLitre.value,
      );
    }
    if (netSalesMilliLitres.present) {
      map['net_sales_milli_litres'] = Variable<int>(netSalesMilliLitres.value);
    }
    if (salesAmountPaise.present) {
      map['sales_amount_paise'] = Variable<int>(salesAmountPaise.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NozzleReadingsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('nozzleId: $nozzleId, ')
          ..write('shiftId: $shiftId, ')
          ..write('productId: $productId, ')
          ..write('recordedByAccountId: $recordedByAccountId, ')
          ..write('openingMilliLitres: $openingMilliLitres, ')
          ..write('closingMilliLitres: $closingMilliLitres, ')
          ..write(
            'ordinaryTestingDispensedMilliLitres: $ordinaryTestingDispensedMilliLitres, ',
          )
          ..write(
            'ordinaryTestingReturnedMilliLitres: $ordinaryTestingReturnedMilliLitres, ',
          )
          ..write(
            'densityTestingDispensedMilliLitres: $densityTestingDispensedMilliLitres, ',
          )
          ..write(
            'densityTestingReturnedMilliLitres: $densityTestingReturnedMilliLitres, ',
          )
          ..write('fuelPricePaisePerLitre: $fuelPricePaisePerLitre, ')
          ..write('netSalesMilliLitres: $netSalesMilliLitres, ')
          ..write('salesAmountPaise: $salesAmountPaise, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccountAuditEventsTable extends AccountAuditEvents
    with TableInfo<$AccountAuditEventsTable, AccountAuditEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountAuditEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _actorAccountIdMeta = const VerificationMeta(
    'actorAccountId',
  );
  @override
  late final GeneratedColumn<String> actorAccountId = GeneratedColumn<String>(
    'actor_account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    accountId,
    actorAccountId,
    eventType,
    occurredAt,
    details,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'account_audit_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountAuditEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('actor_account_id')) {
      context.handle(
        _actorAccountIdMeta,
        actorAccountId.isAcceptableOrUnknown(
          data['actor_account_id']!,
          _actorAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actorAccountIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AccountAuditEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountAuditEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      actorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_account_id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      ),
    );
  }

  @override
  $AccountAuditEventsTable createAlias(String alias) {
    return $AccountAuditEventsTable(attachedDatabase, alias);
  }
}

class AccountAuditEvent extends DataClass
    implements Insertable<AccountAuditEvent> {
  final String id;
  final String accountId;
  final String actorAccountId;
  final String eventType;
  final DateTime occurredAt;
  final String? details;
  const AccountAuditEvent({
    required this.id,
    required this.accountId,
    required this.actorAccountId,
    required this.eventType,
    required this.occurredAt,
    this.details,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['account_id'] = Variable<String>(accountId);
    map['actor_account_id'] = Variable<String>(actorAccountId);
    map['event_type'] = Variable<String>(eventType);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    if (!nullToAbsent || details != null) {
      map['details'] = Variable<String>(details);
    }
    return map;
  }

  AccountAuditEventsCompanion toCompanion(bool nullToAbsent) {
    return AccountAuditEventsCompanion(
      id: Value(id),
      accountId: Value(accountId),
      actorAccountId: Value(actorAccountId),
      eventType: Value(eventType),
      occurredAt: Value(occurredAt),
      details: details == null && nullToAbsent
          ? const Value.absent()
          : Value(details),
    );
  }

  factory AccountAuditEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountAuditEvent(
      id: serializer.fromJson<String>(json['id']),
      accountId: serializer.fromJson<String>(json['accountId']),
      actorAccountId: serializer.fromJson<String>(json['actorAccountId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      details: serializer.fromJson<String?>(json['details']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'accountId': serializer.toJson<String>(accountId),
      'actorAccountId': serializer.toJson<String>(actorAccountId),
      'eventType': serializer.toJson<String>(eventType),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'details': serializer.toJson<String?>(details),
    };
  }

  AccountAuditEvent copyWith({
    String? id,
    String? accountId,
    String? actorAccountId,
    String? eventType,
    DateTime? occurredAt,
    Value<String?> details = const Value.absent(),
  }) => AccountAuditEvent(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    actorAccountId: actorAccountId ?? this.actorAccountId,
    eventType: eventType ?? this.eventType,
    occurredAt: occurredAt ?? this.occurredAt,
    details: details.present ? details.value : this.details,
  );
  AccountAuditEvent copyWithCompanion(AccountAuditEventsCompanion data) {
    return AccountAuditEvent(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      actorAccountId: data.actorAccountId.present
          ? data.actorAccountId.value
          : this.actorAccountId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      details: data.details.present ? data.details.value : this.details,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountAuditEvent(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('eventType: $eventType, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('details: $details')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountId,
    actorAccountId,
    eventType,
    occurredAt,
    details,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountAuditEvent &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.actorAccountId == this.actorAccountId &&
          other.eventType == this.eventType &&
          other.occurredAt == this.occurredAt &&
          other.details == this.details);
}

class AccountAuditEventsCompanion extends UpdateCompanion<AccountAuditEvent> {
  final Value<String> id;
  final Value<String> accountId;
  final Value<String> actorAccountId;
  final Value<String> eventType;
  final Value<DateTime> occurredAt;
  final Value<String?> details;
  final Value<int> rowid;
  const AccountAuditEventsCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.actorAccountId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.details = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountAuditEventsCompanion.insert({
    required String id,
    required String accountId,
    required String actorAccountId,
    required String eventType,
    required DateTime occurredAt,
    this.details = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       accountId = Value(accountId),
       actorAccountId = Value(actorAccountId),
       eventType = Value(eventType),
       occurredAt = Value(occurredAt);
  static Insertable<AccountAuditEvent> custom({
    Expression<String>? id,
    Expression<String>? accountId,
    Expression<String>? actorAccountId,
    Expression<String>? eventType,
    Expression<DateTime>? occurredAt,
    Expression<String>? details,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (actorAccountId != null) 'actor_account_id': actorAccountId,
      if (eventType != null) 'event_type': eventType,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (details != null) 'details': details,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountAuditEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? accountId,
    Value<String>? actorAccountId,
    Value<String>? eventType,
    Value<DateTime>? occurredAt,
    Value<String?>? details,
    Value<int>? rowid,
  }) {
    return AccountAuditEventsCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      actorAccountId: actorAccountId ?? this.actorAccountId,
      eventType: eventType ?? this.eventType,
      occurredAt: occurredAt ?? this.occurredAt,
      details: details ?? this.details,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (actorAccountId.present) {
      map['actor_account_id'] = Variable<String>(actorAccountId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountAuditEventsCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('eventType: $eventType, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('details: $details, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProductPricesTable extends ProductPrices
    with TableInfo<$ProductPricesTable, ProductPrice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductPricesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES outlets (id)',
    ),
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id)',
    ),
  );
  static const VerificationMeta _pricePaisePerLitreMeta =
      const VerificationMeta('pricePaisePerLitre');
  @override
  late final GeneratedColumn<int> pricePaisePerLitre = GeneratedColumn<int>(
    'price_paise_per_litre',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (price_paise_per_litre > 0)',
  );
  static const VerificationMeta _effectiveAtMeta = const VerificationMeta(
    'effectiveAt',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveAt = GeneratedColumn<DateTime>(
    'effective_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorAccountIdMeta = const VerificationMeta(
    'actorAccountId',
  );
  @override
  late final GeneratedColumn<String> actorAccountId = GeneratedColumn<String>(
    'actor_account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    productId,
    pricePaisePerLitre,
    effectiveAt,
    actorAccountId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_prices';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductPrice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('price_paise_per_litre')) {
      context.handle(
        _pricePaisePerLitreMeta,
        pricePaisePerLitre.isAcceptableOrUnknown(
          data['price_paise_per_litre']!,
          _pricePaisePerLitreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pricePaisePerLitreMeta);
    }
    if (data.containsKey('effective_at')) {
      context.handle(
        _effectiveAtMeta,
        effectiveAt.isAcceptableOrUnknown(
          data['effective_at']!,
          _effectiveAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveAtMeta);
    }
    if (data.containsKey('actor_account_id')) {
      context.handle(
        _actorAccountIdMeta,
        actorAccountId.isAcceptableOrUnknown(
          data['actor_account_id']!,
          _actorAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actorAccountIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {outletId, productId, effectiveAt},
  ];
  @override
  ProductPrice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductPrice(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      )!,
      pricePaisePerLitre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_paise_per_litre'],
      )!,
      effectiveAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective_at'],
      )!,
      actorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_account_id'],
      )!,
    );
  }

  @override
  $ProductPricesTable createAlias(String alias) {
    return $ProductPricesTable(attachedDatabase, alias);
  }
}

class ProductPrice extends DataClass implements Insertable<ProductPrice> {
  final String id;
  final String outletId;
  final String productId;
  final int pricePaisePerLitre;
  final DateTime effectiveAt;
  final String actorAccountId;
  const ProductPrice({
    required this.id,
    required this.outletId,
    required this.productId,
    required this.pricePaisePerLitre,
    required this.effectiveAt,
    required this.actorAccountId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['product_id'] = Variable<String>(productId);
    map['price_paise_per_litre'] = Variable<int>(pricePaisePerLitre);
    map['effective_at'] = Variable<DateTime>(effectiveAt);
    map['actor_account_id'] = Variable<String>(actorAccountId);
    return map;
  }

  ProductPricesCompanion toCompanion(bool nullToAbsent) {
    return ProductPricesCompanion(
      id: Value(id),
      outletId: Value(outletId),
      productId: Value(productId),
      pricePaisePerLitre: Value(pricePaisePerLitre),
      effectiveAt: Value(effectiveAt),
      actorAccountId: Value(actorAccountId),
    );
  }

  factory ProductPrice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductPrice(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      productId: serializer.fromJson<String>(json['productId']),
      pricePaisePerLitre: serializer.fromJson<int>(json['pricePaisePerLitre']),
      effectiveAt: serializer.fromJson<DateTime>(json['effectiveAt']),
      actorAccountId: serializer.fromJson<String>(json['actorAccountId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'productId': serializer.toJson<String>(productId),
      'pricePaisePerLitre': serializer.toJson<int>(pricePaisePerLitre),
      'effectiveAt': serializer.toJson<DateTime>(effectiveAt),
      'actorAccountId': serializer.toJson<String>(actorAccountId),
    };
  }

  ProductPrice copyWith({
    String? id,
    String? outletId,
    String? productId,
    int? pricePaisePerLitre,
    DateTime? effectiveAt,
    String? actorAccountId,
  }) => ProductPrice(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    productId: productId ?? this.productId,
    pricePaisePerLitre: pricePaisePerLitre ?? this.pricePaisePerLitre,
    effectiveAt: effectiveAt ?? this.effectiveAt,
    actorAccountId: actorAccountId ?? this.actorAccountId,
  );
  ProductPrice copyWithCompanion(ProductPricesCompanion data) {
    return ProductPrice(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      productId: data.productId.present ? data.productId.value : this.productId,
      pricePaisePerLitre: data.pricePaisePerLitre.present
          ? data.pricePaisePerLitre.value
          : this.pricePaisePerLitre,
      effectiveAt: data.effectiveAt.present
          ? data.effectiveAt.value
          : this.effectiveAt,
      actorAccountId: data.actorAccountId.present
          ? data.actorAccountId.value
          : this.actorAccountId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductPrice(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('productId: $productId, ')
          ..write('pricePaisePerLitre: $pricePaisePerLitre, ')
          ..write('effectiveAt: $effectiveAt, ')
          ..write('actorAccountId: $actorAccountId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    productId,
    pricePaisePerLitre,
    effectiveAt,
    actorAccountId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductPrice &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.productId == this.productId &&
          other.pricePaisePerLitre == this.pricePaisePerLitre &&
          other.effectiveAt == this.effectiveAt &&
          other.actorAccountId == this.actorAccountId);
}

class ProductPricesCompanion extends UpdateCompanion<ProductPrice> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> productId;
  final Value<int> pricePaisePerLitre;
  final Value<DateTime> effectiveAt;
  final Value<String> actorAccountId;
  final Value<int> rowid;
  const ProductPricesCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.productId = const Value.absent(),
    this.pricePaisePerLitre = const Value.absent(),
    this.effectiveAt = const Value.absent(),
    this.actorAccountId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductPricesCompanion.insert({
    required String id,
    required String outletId,
    required String productId,
    required int pricePaisePerLitre,
    required DateTime effectiveAt,
    required String actorAccountId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       productId = Value(productId),
       pricePaisePerLitre = Value(pricePaisePerLitre),
       effectiveAt = Value(effectiveAt),
       actorAccountId = Value(actorAccountId);
  static Insertable<ProductPrice> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? productId,
    Expression<int>? pricePaisePerLitre,
    Expression<DateTime>? effectiveAt,
    Expression<String>? actorAccountId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (productId != null) 'product_id': productId,
      if (pricePaisePerLitre != null)
        'price_paise_per_litre': pricePaisePerLitre,
      if (effectiveAt != null) 'effective_at': effectiveAt,
      if (actorAccountId != null) 'actor_account_id': actorAccountId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductPricesCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? productId,
    Value<int>? pricePaisePerLitre,
    Value<DateTime>? effectiveAt,
    Value<String>? actorAccountId,
    Value<int>? rowid,
  }) {
    return ProductPricesCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      productId: productId ?? this.productId,
      pricePaisePerLitre: pricePaisePerLitre ?? this.pricePaisePerLitre,
      effectiveAt: effectiveAt ?? this.effectiveAt,
      actorAccountId: actorAccountId ?? this.actorAccountId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (pricePaisePerLitre.present) {
      map['price_paise_per_litre'] = Variable<int>(pricePaisePerLitre.value);
    }
    if (effectiveAt.present) {
      map['effective_at'] = Variable<DateTime>(effectiveAt.value);
    }
    if (actorAccountId.present) {
      map['actor_account_id'] = Variable<String>(actorAccountId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductPricesCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('productId: $productId, ')
          ..write('pricePaisePerLitre: $pricePaisePerLitre, ')
          ..write('effectiveAt: $effectiveAt, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TanksTable extends Tanks with TableInfo<$TanksTable, Tank> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TanksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES outlets (id)',
    ),
  );
  static const VerificationMeta _tankNumberMeta = const VerificationMeta(
    'tankNumber',
  );
  @override
  late final GeneratedColumn<int> tankNumber = GeneratedColumn<int>(
    'tank_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id)',
    ),
  );
  static const VerificationMeta _productCategoryMeta = const VerificationMeta(
    'productCategory',
  );
  @override
  late final GeneratedColumn<String> productCategory = GeneratedColumn<String>(
    'product_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _capacityMilliLitresMeta =
      const VerificationMeta('capacityMilliLitres');
  @override
  late final GeneratedColumn<int> capacityMilliLitres = GeneratedColumn<int>(
    'capacity_milli_litres',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (capacity_milli_litres > 0)',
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
  static const VerificationMeta _createdByAccountIdMeta =
      const VerificationMeta('createdByAccountId');
  @override
  late final GeneratedColumn<String> createdByAccountId =
      GeneratedColumn<String>(
        'created_by_account_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES accounts (id)',
        ),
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
    outletId,
    tankNumber,
    productId,
    productCategory,
    capacityMilliLitres,
    isActive,
    createdByAccountId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tanks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Tank> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('tank_number')) {
      context.handle(
        _tankNumberMeta,
        tankNumber.isAcceptableOrUnknown(data['tank_number']!, _tankNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_tankNumberMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('product_category')) {
      context.handle(
        _productCategoryMeta,
        productCategory.isAcceptableOrUnknown(
          data['product_category']!,
          _productCategoryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productCategoryMeta);
    }
    if (data.containsKey('capacity_milli_litres')) {
      context.handle(
        _capacityMilliLitresMeta,
        capacityMilliLitres.isAcceptableOrUnknown(
          data['capacity_milli_litres']!,
          _capacityMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_capacityMilliLitresMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_by_account_id')) {
      context.handle(
        _createdByAccountIdMeta,
        createdByAccountId.isAcceptableOrUnknown(
          data['created_by_account_id']!,
          _createdByAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdByAccountIdMeta);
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {outletId, tankNumber},
    {id, productId},
  ];
  @override
  Tank map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tank(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      tankNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tank_number'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      )!,
      productCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_category'],
      )!,
      capacityMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capacity_milli_litres'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdByAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_account_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TanksTable createAlias(String alias) {
    return $TanksTable(attachedDatabase, alias);
  }
}

class Tank extends DataClass implements Insertable<Tank> {
  final String id;
  final String outletId;
  final int tankNumber;
  final String productId;
  final String productCategory;
  final int capacityMilliLitres;
  final bool isActive;
  final String createdByAccountId;
  final DateTime createdAt;
  const Tank({
    required this.id,
    required this.outletId,
    required this.tankNumber,
    required this.productId,
    required this.productCategory,
    required this.capacityMilliLitres,
    required this.isActive,
    required this.createdByAccountId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['tank_number'] = Variable<int>(tankNumber);
    map['product_id'] = Variable<String>(productId);
    map['product_category'] = Variable<String>(productCategory);
    map['capacity_milli_litres'] = Variable<int>(capacityMilliLitres);
    map['is_active'] = Variable<bool>(isActive);
    map['created_by_account_id'] = Variable<String>(createdByAccountId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TanksCompanion toCompanion(bool nullToAbsent) {
    return TanksCompanion(
      id: Value(id),
      outletId: Value(outletId),
      tankNumber: Value(tankNumber),
      productId: Value(productId),
      productCategory: Value(productCategory),
      capacityMilliLitres: Value(capacityMilliLitres),
      isActive: Value(isActive),
      createdByAccountId: Value(createdByAccountId),
      createdAt: Value(createdAt),
    );
  }

  factory Tank.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tank(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      tankNumber: serializer.fromJson<int>(json['tankNumber']),
      productId: serializer.fromJson<String>(json['productId']),
      productCategory: serializer.fromJson<String>(json['productCategory']),
      capacityMilliLitres: serializer.fromJson<int>(
        json['capacityMilliLitres'],
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdByAccountId: serializer.fromJson<String>(
        json['createdByAccountId'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'tankNumber': serializer.toJson<int>(tankNumber),
      'productId': serializer.toJson<String>(productId),
      'productCategory': serializer.toJson<String>(productCategory),
      'capacityMilliLitres': serializer.toJson<int>(capacityMilliLitres),
      'isActive': serializer.toJson<bool>(isActive),
      'createdByAccountId': serializer.toJson<String>(createdByAccountId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Tank copyWith({
    String? id,
    String? outletId,
    int? tankNumber,
    String? productId,
    String? productCategory,
    int? capacityMilliLitres,
    bool? isActive,
    String? createdByAccountId,
    DateTime? createdAt,
  }) => Tank(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    tankNumber: tankNumber ?? this.tankNumber,
    productId: productId ?? this.productId,
    productCategory: productCategory ?? this.productCategory,
    capacityMilliLitres: capacityMilliLitres ?? this.capacityMilliLitres,
    isActive: isActive ?? this.isActive,
    createdByAccountId: createdByAccountId ?? this.createdByAccountId,
    createdAt: createdAt ?? this.createdAt,
  );
  Tank copyWithCompanion(TanksCompanion data) {
    return Tank(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      tankNumber: data.tankNumber.present
          ? data.tankNumber.value
          : this.tankNumber,
      productId: data.productId.present ? data.productId.value : this.productId,
      productCategory: data.productCategory.present
          ? data.productCategory.value
          : this.productCategory,
      capacityMilliLitres: data.capacityMilliLitres.present
          ? data.capacityMilliLitres.value
          : this.capacityMilliLitres,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdByAccountId: data.createdByAccountId.present
          ? data.createdByAccountId.value
          : this.createdByAccountId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tank(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('tankNumber: $tankNumber, ')
          ..write('productId: $productId, ')
          ..write('productCategory: $productCategory, ')
          ..write('capacityMilliLitres: $capacityMilliLitres, ')
          ..write('isActive: $isActive, ')
          ..write('createdByAccountId: $createdByAccountId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    tankNumber,
    productId,
    productCategory,
    capacityMilliLitres,
    isActive,
    createdByAccountId,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tank &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.tankNumber == this.tankNumber &&
          other.productId == this.productId &&
          other.productCategory == this.productCategory &&
          other.capacityMilliLitres == this.capacityMilliLitres &&
          other.isActive == this.isActive &&
          other.createdByAccountId == this.createdByAccountId &&
          other.createdAt == this.createdAt);
}

class TanksCompanion extends UpdateCompanion<Tank> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<int> tankNumber;
  final Value<String> productId;
  final Value<String> productCategory;
  final Value<int> capacityMilliLitres;
  final Value<bool> isActive;
  final Value<String> createdByAccountId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const TanksCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.tankNumber = const Value.absent(),
    this.productId = const Value.absent(),
    this.productCategory = const Value.absent(),
    this.capacityMilliLitres = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdByAccountId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TanksCompanion.insert({
    required String id,
    required String outletId,
    required int tankNumber,
    required String productId,
    required String productCategory,
    required int capacityMilliLitres,
    this.isActive = const Value.absent(),
    required String createdByAccountId,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       tankNumber = Value(tankNumber),
       productId = Value(productId),
       productCategory = Value(productCategory),
       capacityMilliLitres = Value(capacityMilliLitres),
       createdByAccountId = Value(createdByAccountId),
       createdAt = Value(createdAt);
  static Insertable<Tank> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<int>? tankNumber,
    Expression<String>? productId,
    Expression<String>? productCategory,
    Expression<int>? capacityMilliLitres,
    Expression<bool>? isActive,
    Expression<String>? createdByAccountId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (tankNumber != null) 'tank_number': tankNumber,
      if (productId != null) 'product_id': productId,
      if (productCategory != null) 'product_category': productCategory,
      if (capacityMilliLitres != null)
        'capacity_milli_litres': capacityMilliLitres,
      if (isActive != null) 'is_active': isActive,
      if (createdByAccountId != null)
        'created_by_account_id': createdByAccountId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TanksCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<int>? tankNumber,
    Value<String>? productId,
    Value<String>? productCategory,
    Value<int>? capacityMilliLitres,
    Value<bool>? isActive,
    Value<String>? createdByAccountId,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return TanksCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      tankNumber: tankNumber ?? this.tankNumber,
      productId: productId ?? this.productId,
      productCategory: productCategory ?? this.productCategory,
      capacityMilliLitres: capacityMilliLitres ?? this.capacityMilliLitres,
      isActive: isActive ?? this.isActive,
      createdByAccountId: createdByAccountId ?? this.createdByAccountId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (tankNumber.present) {
      map['tank_number'] = Variable<int>(tankNumber.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (productCategory.present) {
      map['product_category'] = Variable<String>(productCategory.value);
    }
    if (capacityMilliLitres.present) {
      map['capacity_milli_litres'] = Variable<int>(capacityMilliLitres.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdByAccountId.present) {
      map['created_by_account_id'] = Variable<String>(createdByAccountId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TanksCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('tankNumber: $tankNumber, ')
          ..write('productId: $productId, ')
          ..write('productCategory: $productCategory, ')
          ..write('capacityMilliLitres: $capacityMilliLitres, ')
          ..write('isActive: $isActive, ')
          ..write('createdByAccountId: $createdByAccountId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CalibrationVersionsTable extends CalibrationVersions
    with TableInfo<$CalibrationVersionsTable, CalibrationVersion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalibrationVersionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tankIdMeta = const VerificationMeta('tankId');
  @override
  late final GeneratedColumn<String> tankId = GeneratedColumn<String>(
    'tank_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tanks (id)',
    ),
  );
  static const VerificationMeta _versionNumberMeta = const VerificationMeta(
    'versionNumber',
  );
  @override
  late final GeneratedColumn<int> versionNumber = GeneratedColumn<int>(
    'version_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minimumWholeMillimetreMeta =
      const VerificationMeta('minimumWholeMillimetre');
  @override
  late final GeneratedColumn<int> minimumWholeMillimetre = GeneratedColumn<int>(
    'minimum_whole_millimetre',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (minimum_whole_millimetre >= 0)',
  );
  static const VerificationMeta _maximumWholeMillimetreMeta =
      const VerificationMeta('maximumWholeMillimetre');
  @override
  late final GeneratedColumn<int> maximumWholeMillimetre = GeneratedColumn<int>(
    'maximum_whole_millimetre',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (maximum_whole_millimetre >= minimum_whole_millimetre)',
  );
  static const VerificationMeta _perMillimetreMilliLitresMeta =
      const VerificationMeta('perMillimetreMilliLitres');
  @override
  late final GeneratedColumn<int> perMillimetreMilliLitres =
      GeneratedColumn<int>(
        'per_millimetre_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (per_millimetre_milli_litres >= 0)',
      );
  static const VerificationMeta _createdByAccountIdMeta =
      const VerificationMeta('createdByAccountId');
  @override
  late final GeneratedColumn<String> createdByAccountId =
      GeneratedColumn<String>(
        'created_by_account_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES accounts (id)',
        ),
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
    tankId,
    versionNumber,
    minimumWholeMillimetre,
    maximumWholeMillimetre,
    perMillimetreMilliLitres,
    createdByAccountId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calibration_versions';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalibrationVersion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tank_id')) {
      context.handle(
        _tankIdMeta,
        tankId.isAcceptableOrUnknown(data['tank_id']!, _tankIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tankIdMeta);
    }
    if (data.containsKey('version_number')) {
      context.handle(
        _versionNumberMeta,
        versionNumber.isAcceptableOrUnknown(
          data['version_number']!,
          _versionNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_versionNumberMeta);
    }
    if (data.containsKey('minimum_whole_millimetre')) {
      context.handle(
        _minimumWholeMillimetreMeta,
        minimumWholeMillimetre.isAcceptableOrUnknown(
          data['minimum_whole_millimetre']!,
          _minimumWholeMillimetreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_minimumWholeMillimetreMeta);
    }
    if (data.containsKey('maximum_whole_millimetre')) {
      context.handle(
        _maximumWholeMillimetreMeta,
        maximumWholeMillimetre.isAcceptableOrUnknown(
          data['maximum_whole_millimetre']!,
          _maximumWholeMillimetreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maximumWholeMillimetreMeta);
    }
    if (data.containsKey('per_millimetre_milli_litres')) {
      context.handle(
        _perMillimetreMilliLitresMeta,
        perMillimetreMilliLitres.isAcceptableOrUnknown(
          data['per_millimetre_milli_litres']!,
          _perMillimetreMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_perMillimetreMilliLitresMeta);
    }
    if (data.containsKey('created_by_account_id')) {
      context.handle(
        _createdByAccountIdMeta,
        createdByAccountId.isAcceptableOrUnknown(
          data['created_by_account_id']!,
          _createdByAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdByAccountIdMeta);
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {tankId, versionNumber},
    {id, tankId},
  ];
  @override
  CalibrationVersion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalibrationVersion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_id'],
      )!,
      versionNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version_number'],
      )!,
      minimumWholeMillimetre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minimum_whole_millimetre'],
      )!,
      maximumWholeMillimetre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}maximum_whole_millimetre'],
      )!,
      perMillimetreMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}per_millimetre_milli_litres'],
      )!,
      createdByAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_account_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CalibrationVersionsTable createAlias(String alias) {
    return $CalibrationVersionsTable(attachedDatabase, alias);
  }
}

class CalibrationVersion extends DataClass
    implements Insertable<CalibrationVersion> {
  final String id;
  final String tankId;
  final int versionNumber;
  final int minimumWholeMillimetre;
  final int maximumWholeMillimetre;
  final int perMillimetreMilliLitres;
  final String createdByAccountId;
  final DateTime createdAt;
  const CalibrationVersion({
    required this.id,
    required this.tankId,
    required this.versionNumber,
    required this.minimumWholeMillimetre,
    required this.maximumWholeMillimetre,
    required this.perMillimetreMilliLitres,
    required this.createdByAccountId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tank_id'] = Variable<String>(tankId);
    map['version_number'] = Variable<int>(versionNumber);
    map['minimum_whole_millimetre'] = Variable<int>(minimumWholeMillimetre);
    map['maximum_whole_millimetre'] = Variable<int>(maximumWholeMillimetre);
    map['per_millimetre_milli_litres'] = Variable<int>(
      perMillimetreMilliLitres,
    );
    map['created_by_account_id'] = Variable<String>(createdByAccountId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CalibrationVersionsCompanion toCompanion(bool nullToAbsent) {
    return CalibrationVersionsCompanion(
      id: Value(id),
      tankId: Value(tankId),
      versionNumber: Value(versionNumber),
      minimumWholeMillimetre: Value(minimumWholeMillimetre),
      maximumWholeMillimetre: Value(maximumWholeMillimetre),
      perMillimetreMilliLitres: Value(perMillimetreMilliLitres),
      createdByAccountId: Value(createdByAccountId),
      createdAt: Value(createdAt),
    );
  }

  factory CalibrationVersion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalibrationVersion(
      id: serializer.fromJson<String>(json['id']),
      tankId: serializer.fromJson<String>(json['tankId']),
      versionNumber: serializer.fromJson<int>(json['versionNumber']),
      minimumWholeMillimetre: serializer.fromJson<int>(
        json['minimumWholeMillimetre'],
      ),
      maximumWholeMillimetre: serializer.fromJson<int>(
        json['maximumWholeMillimetre'],
      ),
      perMillimetreMilliLitres: serializer.fromJson<int>(
        json['perMillimetreMilliLitres'],
      ),
      createdByAccountId: serializer.fromJson<String>(
        json['createdByAccountId'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tankId': serializer.toJson<String>(tankId),
      'versionNumber': serializer.toJson<int>(versionNumber),
      'minimumWholeMillimetre': serializer.toJson<int>(minimumWholeMillimetre),
      'maximumWholeMillimetre': serializer.toJson<int>(maximumWholeMillimetre),
      'perMillimetreMilliLitres': serializer.toJson<int>(
        perMillimetreMilliLitres,
      ),
      'createdByAccountId': serializer.toJson<String>(createdByAccountId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CalibrationVersion copyWith({
    String? id,
    String? tankId,
    int? versionNumber,
    int? minimumWholeMillimetre,
    int? maximumWholeMillimetre,
    int? perMillimetreMilliLitres,
    String? createdByAccountId,
    DateTime? createdAt,
  }) => CalibrationVersion(
    id: id ?? this.id,
    tankId: tankId ?? this.tankId,
    versionNumber: versionNumber ?? this.versionNumber,
    minimumWholeMillimetre:
        minimumWholeMillimetre ?? this.minimumWholeMillimetre,
    maximumWholeMillimetre:
        maximumWholeMillimetre ?? this.maximumWholeMillimetre,
    perMillimetreMilliLitres:
        perMillimetreMilliLitres ?? this.perMillimetreMilliLitres,
    createdByAccountId: createdByAccountId ?? this.createdByAccountId,
    createdAt: createdAt ?? this.createdAt,
  );
  CalibrationVersion copyWithCompanion(CalibrationVersionsCompanion data) {
    return CalibrationVersion(
      id: data.id.present ? data.id.value : this.id,
      tankId: data.tankId.present ? data.tankId.value : this.tankId,
      versionNumber: data.versionNumber.present
          ? data.versionNumber.value
          : this.versionNumber,
      minimumWholeMillimetre: data.minimumWholeMillimetre.present
          ? data.minimumWholeMillimetre.value
          : this.minimumWholeMillimetre,
      maximumWholeMillimetre: data.maximumWholeMillimetre.present
          ? data.maximumWholeMillimetre.value
          : this.maximumWholeMillimetre,
      perMillimetreMilliLitres: data.perMillimetreMilliLitres.present
          ? data.perMillimetreMilliLitres.value
          : this.perMillimetreMilliLitres,
      createdByAccountId: data.createdByAccountId.present
          ? data.createdByAccountId.value
          : this.createdByAccountId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalibrationVersion(')
          ..write('id: $id, ')
          ..write('tankId: $tankId, ')
          ..write('versionNumber: $versionNumber, ')
          ..write('minimumWholeMillimetre: $minimumWholeMillimetre, ')
          ..write('maximumWholeMillimetre: $maximumWholeMillimetre, ')
          ..write('perMillimetreMilliLitres: $perMillimetreMilliLitres, ')
          ..write('createdByAccountId: $createdByAccountId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tankId,
    versionNumber,
    minimumWholeMillimetre,
    maximumWholeMillimetre,
    perMillimetreMilliLitres,
    createdByAccountId,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalibrationVersion &&
          other.id == this.id &&
          other.tankId == this.tankId &&
          other.versionNumber == this.versionNumber &&
          other.minimumWholeMillimetre == this.minimumWholeMillimetre &&
          other.maximumWholeMillimetre == this.maximumWholeMillimetre &&
          other.perMillimetreMilliLitres == this.perMillimetreMilliLitres &&
          other.createdByAccountId == this.createdByAccountId &&
          other.createdAt == this.createdAt);
}

class CalibrationVersionsCompanion extends UpdateCompanion<CalibrationVersion> {
  final Value<String> id;
  final Value<String> tankId;
  final Value<int> versionNumber;
  final Value<int> minimumWholeMillimetre;
  final Value<int> maximumWholeMillimetre;
  final Value<int> perMillimetreMilliLitres;
  final Value<String> createdByAccountId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CalibrationVersionsCompanion({
    this.id = const Value.absent(),
    this.tankId = const Value.absent(),
    this.versionNumber = const Value.absent(),
    this.minimumWholeMillimetre = const Value.absent(),
    this.maximumWholeMillimetre = const Value.absent(),
    this.perMillimetreMilliLitres = const Value.absent(),
    this.createdByAccountId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CalibrationVersionsCompanion.insert({
    required String id,
    required String tankId,
    required int versionNumber,
    required int minimumWholeMillimetre,
    required int maximumWholeMillimetre,
    required int perMillimetreMilliLitres,
    required String createdByAccountId,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tankId = Value(tankId),
       versionNumber = Value(versionNumber),
       minimumWholeMillimetre = Value(minimumWholeMillimetre),
       maximumWholeMillimetre = Value(maximumWholeMillimetre),
       perMillimetreMilliLitres = Value(perMillimetreMilliLitres),
       createdByAccountId = Value(createdByAccountId),
       createdAt = Value(createdAt);
  static Insertable<CalibrationVersion> custom({
    Expression<String>? id,
    Expression<String>? tankId,
    Expression<int>? versionNumber,
    Expression<int>? minimumWholeMillimetre,
    Expression<int>? maximumWholeMillimetre,
    Expression<int>? perMillimetreMilliLitres,
    Expression<String>? createdByAccountId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tankId != null) 'tank_id': tankId,
      if (versionNumber != null) 'version_number': versionNumber,
      if (minimumWholeMillimetre != null)
        'minimum_whole_millimetre': minimumWholeMillimetre,
      if (maximumWholeMillimetre != null)
        'maximum_whole_millimetre': maximumWholeMillimetre,
      if (perMillimetreMilliLitres != null)
        'per_millimetre_milli_litres': perMillimetreMilliLitres,
      if (createdByAccountId != null)
        'created_by_account_id': createdByAccountId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CalibrationVersionsCompanion copyWith({
    Value<String>? id,
    Value<String>? tankId,
    Value<int>? versionNumber,
    Value<int>? minimumWholeMillimetre,
    Value<int>? maximumWholeMillimetre,
    Value<int>? perMillimetreMilliLitres,
    Value<String>? createdByAccountId,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return CalibrationVersionsCompanion(
      id: id ?? this.id,
      tankId: tankId ?? this.tankId,
      versionNumber: versionNumber ?? this.versionNumber,
      minimumWholeMillimetre:
          minimumWholeMillimetre ?? this.minimumWholeMillimetre,
      maximumWholeMillimetre:
          maximumWholeMillimetre ?? this.maximumWholeMillimetre,
      perMillimetreMilliLitres:
          perMillimetreMilliLitres ?? this.perMillimetreMilliLitres,
      createdByAccountId: createdByAccountId ?? this.createdByAccountId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tankId.present) {
      map['tank_id'] = Variable<String>(tankId.value);
    }
    if (versionNumber.present) {
      map['version_number'] = Variable<int>(versionNumber.value);
    }
    if (minimumWholeMillimetre.present) {
      map['minimum_whole_millimetre'] = Variable<int>(
        minimumWholeMillimetre.value,
      );
    }
    if (maximumWholeMillimetre.present) {
      map['maximum_whole_millimetre'] = Variable<int>(
        maximumWholeMillimetre.value,
      );
    }
    if (perMillimetreMilliLitres.present) {
      map['per_millimetre_milli_litres'] = Variable<int>(
        perMillimetreMilliLitres.value,
      );
    }
    if (createdByAccountId.present) {
      map['created_by_account_id'] = Variable<String>(createdByAccountId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalibrationVersionsCompanion(')
          ..write('id: $id, ')
          ..write('tankId: $tankId, ')
          ..write('versionNumber: $versionNumber, ')
          ..write('minimumWholeMillimetre: $minimumWholeMillimetre, ')
          ..write('maximumWholeMillimetre: $maximumWholeMillimetre, ')
          ..write('perMillimetreMilliLitres: $perMillimetreMilliLitres, ')
          ..write('createdByAccountId: $createdByAccountId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CalibrationPointsTable extends CalibrationPoints
    with TableInfo<$CalibrationPointsTable, CalibrationPoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalibrationPointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _calibrationVersionIdMeta =
      const VerificationMeta('calibrationVersionId');
  @override
  late final GeneratedColumn<String> calibrationVersionId =
      GeneratedColumn<String>(
        'calibration_version_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES calibration_versions (id)',
        ),
      );
  static const VerificationMeta _wholeMillimetreMeta = const VerificationMeta(
    'wholeMillimetre',
  );
  @override
  late final GeneratedColumn<int> wholeMillimetre = GeneratedColumn<int>(
    'whole_millimetre',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (whole_millimetre >= 0)',
  );
  static const VerificationMeta _chartValueMilliLitresMeta =
      const VerificationMeta('chartValueMilliLitres');
  @override
  late final GeneratedColumn<int> chartValueMilliLitres = GeneratedColumn<int>(
    'chart_value_milli_litres',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (chart_value_milli_litres >= 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    calibrationVersionId,
    wholeMillimetre,
    chartValueMilliLitres,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calibration_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalibrationPoint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('calibration_version_id')) {
      context.handle(
        _calibrationVersionIdMeta,
        calibrationVersionId.isAcceptableOrUnknown(
          data['calibration_version_id']!,
          _calibrationVersionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calibrationVersionIdMeta);
    }
    if (data.containsKey('whole_millimetre')) {
      context.handle(
        _wholeMillimetreMeta,
        wholeMillimetre.isAcceptableOrUnknown(
          data['whole_millimetre']!,
          _wholeMillimetreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_wholeMillimetreMeta);
    }
    if (data.containsKey('chart_value_milli_litres')) {
      context.handle(
        _chartValueMilliLitresMeta,
        chartValueMilliLitres.isAcceptableOrUnknown(
          data['chart_value_milli_litres']!,
          _chartValueMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_chartValueMilliLitresMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {
    calibrationVersionId,
    wholeMillimetre,
  };
  @override
  CalibrationPoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalibrationPoint(
      calibrationVersionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}calibration_version_id'],
      )!,
      wholeMillimetre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}whole_millimetre'],
      )!,
      chartValueMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chart_value_milli_litres'],
      )!,
    );
  }

  @override
  $CalibrationPointsTable createAlias(String alias) {
    return $CalibrationPointsTable(attachedDatabase, alias);
  }
}

class CalibrationPoint extends DataClass
    implements Insertable<CalibrationPoint> {
  final String calibrationVersionId;
  final int wholeMillimetre;
  final int chartValueMilliLitres;
  const CalibrationPoint({
    required this.calibrationVersionId,
    required this.wholeMillimetre,
    required this.chartValueMilliLitres,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['calibration_version_id'] = Variable<String>(calibrationVersionId);
    map['whole_millimetre'] = Variable<int>(wholeMillimetre);
    map['chart_value_milli_litres'] = Variable<int>(chartValueMilliLitres);
    return map;
  }

  CalibrationPointsCompanion toCompanion(bool nullToAbsent) {
    return CalibrationPointsCompanion(
      calibrationVersionId: Value(calibrationVersionId),
      wholeMillimetre: Value(wholeMillimetre),
      chartValueMilliLitres: Value(chartValueMilliLitres),
    );
  }

  factory CalibrationPoint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalibrationPoint(
      calibrationVersionId: serializer.fromJson<String>(
        json['calibrationVersionId'],
      ),
      wholeMillimetre: serializer.fromJson<int>(json['wholeMillimetre']),
      chartValueMilliLitres: serializer.fromJson<int>(
        json['chartValueMilliLitres'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'calibrationVersionId': serializer.toJson<String>(calibrationVersionId),
      'wholeMillimetre': serializer.toJson<int>(wholeMillimetre),
      'chartValueMilliLitres': serializer.toJson<int>(chartValueMilliLitres),
    };
  }

  CalibrationPoint copyWith({
    String? calibrationVersionId,
    int? wholeMillimetre,
    int? chartValueMilliLitres,
  }) => CalibrationPoint(
    calibrationVersionId: calibrationVersionId ?? this.calibrationVersionId,
    wholeMillimetre: wholeMillimetre ?? this.wholeMillimetre,
    chartValueMilliLitres: chartValueMilliLitres ?? this.chartValueMilliLitres,
  );
  CalibrationPoint copyWithCompanion(CalibrationPointsCompanion data) {
    return CalibrationPoint(
      calibrationVersionId: data.calibrationVersionId.present
          ? data.calibrationVersionId.value
          : this.calibrationVersionId,
      wholeMillimetre: data.wholeMillimetre.present
          ? data.wholeMillimetre.value
          : this.wholeMillimetre,
      chartValueMilliLitres: data.chartValueMilliLitres.present
          ? data.chartValueMilliLitres.value
          : this.chartValueMilliLitres,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalibrationPoint(')
          ..write('calibrationVersionId: $calibrationVersionId, ')
          ..write('wholeMillimetre: $wholeMillimetre, ')
          ..write('chartValueMilliLitres: $chartValueMilliLitres')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(calibrationVersionId, wholeMillimetre, chartValueMilliLitres);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalibrationPoint &&
          other.calibrationVersionId == this.calibrationVersionId &&
          other.wholeMillimetre == this.wholeMillimetre &&
          other.chartValueMilliLitres == this.chartValueMilliLitres);
}

class CalibrationPointsCompanion extends UpdateCompanion<CalibrationPoint> {
  final Value<String> calibrationVersionId;
  final Value<int> wholeMillimetre;
  final Value<int> chartValueMilliLitres;
  final Value<int> rowid;
  const CalibrationPointsCompanion({
    this.calibrationVersionId = const Value.absent(),
    this.wholeMillimetre = const Value.absent(),
    this.chartValueMilliLitres = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CalibrationPointsCompanion.insert({
    required String calibrationVersionId,
    required int wholeMillimetre,
    required int chartValueMilliLitres,
    this.rowid = const Value.absent(),
  }) : calibrationVersionId = Value(calibrationVersionId),
       wholeMillimetre = Value(wholeMillimetre),
       chartValueMilliLitres = Value(chartValueMilliLitres);
  static Insertable<CalibrationPoint> custom({
    Expression<String>? calibrationVersionId,
    Expression<int>? wholeMillimetre,
    Expression<int>? chartValueMilliLitres,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (calibrationVersionId != null)
        'calibration_version_id': calibrationVersionId,
      if (wholeMillimetre != null) 'whole_millimetre': wholeMillimetre,
      if (chartValueMilliLitres != null)
        'chart_value_milli_litres': chartValueMilliLitres,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CalibrationPointsCompanion copyWith({
    Value<String>? calibrationVersionId,
    Value<int>? wholeMillimetre,
    Value<int>? chartValueMilliLitres,
    Value<int>? rowid,
  }) {
    return CalibrationPointsCompanion(
      calibrationVersionId: calibrationVersionId ?? this.calibrationVersionId,
      wholeMillimetre: wholeMillimetre ?? this.wholeMillimetre,
      chartValueMilliLitres:
          chartValueMilliLitres ?? this.chartValueMilliLitres,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (calibrationVersionId.present) {
      map['calibration_version_id'] = Variable<String>(
        calibrationVersionId.value,
      );
    }
    if (wholeMillimetre.present) {
      map['whole_millimetre'] = Variable<int>(wholeMillimetre.value);
    }
    if (chartValueMilliLitres.present) {
      map['chart_value_milli_litres'] = Variable<int>(
        chartValueMilliLitres.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalibrationPointsCompanion(')
          ..write('calibrationVersionId: $calibrationVersionId, ')
          ..write('wholeMillimetre: $wholeMillimetre, ')
          ..write('chartValueMilliLitres: $chartValueMilliLitres, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CurrentTankCalibrationsTable extends CurrentTankCalibrations
    with TableInfo<$CurrentTankCalibrationsTable, CurrentTankCalibration> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CurrentTankCalibrationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tankIdMeta = const VerificationMeta('tankId');
  @override
  late final GeneratedColumn<String> tankId = GeneratedColumn<String>(
    'tank_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tanks (id)',
    ),
  );
  static const VerificationMeta _calibrationVersionIdMeta =
      const VerificationMeta('calibrationVersionId');
  @override
  late final GeneratedColumn<String> calibrationVersionId =
      GeneratedColumn<String>(
        'calibration_version_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _publishedByAccountIdMeta =
      const VerificationMeta('publishedByAccountId');
  @override
  late final GeneratedColumn<String> publishedByAccountId =
      GeneratedColumn<String>(
        'published_by_account_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES accounts (id)',
        ),
      );
  static const VerificationMeta _publishedAtMeta = const VerificationMeta(
    'publishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> publishedAt = GeneratedColumn<DateTime>(
    'published_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    tankId,
    calibrationVersionId,
    publishedByAccountId,
    publishedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'current_tank_calibrations';
  @override
  VerificationContext validateIntegrity(
    Insertable<CurrentTankCalibration> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('tank_id')) {
      context.handle(
        _tankIdMeta,
        tankId.isAcceptableOrUnknown(data['tank_id']!, _tankIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tankIdMeta);
    }
    if (data.containsKey('calibration_version_id')) {
      context.handle(
        _calibrationVersionIdMeta,
        calibrationVersionId.isAcceptableOrUnknown(
          data['calibration_version_id']!,
          _calibrationVersionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calibrationVersionIdMeta);
    }
    if (data.containsKey('published_by_account_id')) {
      context.handle(
        _publishedByAccountIdMeta,
        publishedByAccountId.isAcceptableOrUnknown(
          data['published_by_account_id']!,
          _publishedByAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publishedByAccountIdMeta);
    }
    if (data.containsKey('published_at')) {
      context.handle(
        _publishedAtMeta,
        publishedAt.isAcceptableOrUnknown(
          data['published_at']!,
          _publishedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publishedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tankId};
  @override
  CurrentTankCalibration map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CurrentTankCalibration(
      tankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_id'],
      )!,
      calibrationVersionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}calibration_version_id'],
      )!,
      publishedByAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}published_by_account_id'],
      )!,
      publishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}published_at'],
      )!,
    );
  }

  @override
  $CurrentTankCalibrationsTable createAlias(String alias) {
    return $CurrentTankCalibrationsTable(attachedDatabase, alias);
  }
}

class CurrentTankCalibration extends DataClass
    implements Insertable<CurrentTankCalibration> {
  final String tankId;
  final String calibrationVersionId;
  final String publishedByAccountId;
  final DateTime publishedAt;
  const CurrentTankCalibration({
    required this.tankId,
    required this.calibrationVersionId,
    required this.publishedByAccountId,
    required this.publishedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['tank_id'] = Variable<String>(tankId);
    map['calibration_version_id'] = Variable<String>(calibrationVersionId);
    map['published_by_account_id'] = Variable<String>(publishedByAccountId);
    map['published_at'] = Variable<DateTime>(publishedAt);
    return map;
  }

  CurrentTankCalibrationsCompanion toCompanion(bool nullToAbsent) {
    return CurrentTankCalibrationsCompanion(
      tankId: Value(tankId),
      calibrationVersionId: Value(calibrationVersionId),
      publishedByAccountId: Value(publishedByAccountId),
      publishedAt: Value(publishedAt),
    );
  }

  factory CurrentTankCalibration.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CurrentTankCalibration(
      tankId: serializer.fromJson<String>(json['tankId']),
      calibrationVersionId: serializer.fromJson<String>(
        json['calibrationVersionId'],
      ),
      publishedByAccountId: serializer.fromJson<String>(
        json['publishedByAccountId'],
      ),
      publishedAt: serializer.fromJson<DateTime>(json['publishedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tankId': serializer.toJson<String>(tankId),
      'calibrationVersionId': serializer.toJson<String>(calibrationVersionId),
      'publishedByAccountId': serializer.toJson<String>(publishedByAccountId),
      'publishedAt': serializer.toJson<DateTime>(publishedAt),
    };
  }

  CurrentTankCalibration copyWith({
    String? tankId,
    String? calibrationVersionId,
    String? publishedByAccountId,
    DateTime? publishedAt,
  }) => CurrentTankCalibration(
    tankId: tankId ?? this.tankId,
    calibrationVersionId: calibrationVersionId ?? this.calibrationVersionId,
    publishedByAccountId: publishedByAccountId ?? this.publishedByAccountId,
    publishedAt: publishedAt ?? this.publishedAt,
  );
  CurrentTankCalibration copyWithCompanion(
    CurrentTankCalibrationsCompanion data,
  ) {
    return CurrentTankCalibration(
      tankId: data.tankId.present ? data.tankId.value : this.tankId,
      calibrationVersionId: data.calibrationVersionId.present
          ? data.calibrationVersionId.value
          : this.calibrationVersionId,
      publishedByAccountId: data.publishedByAccountId.present
          ? data.publishedByAccountId.value
          : this.publishedByAccountId,
      publishedAt: data.publishedAt.present
          ? data.publishedAt.value
          : this.publishedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CurrentTankCalibration(')
          ..write('tankId: $tankId, ')
          ..write('calibrationVersionId: $calibrationVersionId, ')
          ..write('publishedByAccountId: $publishedByAccountId, ')
          ..write('publishedAt: $publishedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    tankId,
    calibrationVersionId,
    publishedByAccountId,
    publishedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CurrentTankCalibration &&
          other.tankId == this.tankId &&
          other.calibrationVersionId == this.calibrationVersionId &&
          other.publishedByAccountId == this.publishedByAccountId &&
          other.publishedAt == this.publishedAt);
}

class CurrentTankCalibrationsCompanion
    extends UpdateCompanion<CurrentTankCalibration> {
  final Value<String> tankId;
  final Value<String> calibrationVersionId;
  final Value<String> publishedByAccountId;
  final Value<DateTime> publishedAt;
  final Value<int> rowid;
  const CurrentTankCalibrationsCompanion({
    this.tankId = const Value.absent(),
    this.calibrationVersionId = const Value.absent(),
    this.publishedByAccountId = const Value.absent(),
    this.publishedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CurrentTankCalibrationsCompanion.insert({
    required String tankId,
    required String calibrationVersionId,
    required String publishedByAccountId,
    required DateTime publishedAt,
    this.rowid = const Value.absent(),
  }) : tankId = Value(tankId),
       calibrationVersionId = Value(calibrationVersionId),
       publishedByAccountId = Value(publishedByAccountId),
       publishedAt = Value(publishedAt);
  static Insertable<CurrentTankCalibration> custom({
    Expression<String>? tankId,
    Expression<String>? calibrationVersionId,
    Expression<String>? publishedByAccountId,
    Expression<DateTime>? publishedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tankId != null) 'tank_id': tankId,
      if (calibrationVersionId != null)
        'calibration_version_id': calibrationVersionId,
      if (publishedByAccountId != null)
        'published_by_account_id': publishedByAccountId,
      if (publishedAt != null) 'published_at': publishedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CurrentTankCalibrationsCompanion copyWith({
    Value<String>? tankId,
    Value<String>? calibrationVersionId,
    Value<String>? publishedByAccountId,
    Value<DateTime>? publishedAt,
    Value<int>? rowid,
  }) {
    return CurrentTankCalibrationsCompanion(
      tankId: tankId ?? this.tankId,
      calibrationVersionId: calibrationVersionId ?? this.calibrationVersionId,
      publishedByAccountId: publishedByAccountId ?? this.publishedByAccountId,
      publishedAt: publishedAt ?? this.publishedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tankId.present) {
      map['tank_id'] = Variable<String>(tankId.value);
    }
    if (calibrationVersionId.present) {
      map['calibration_version_id'] = Variable<String>(
        calibrationVersionId.value,
      );
    }
    if (publishedByAccountId.present) {
      map['published_by_account_id'] = Variable<String>(
        publishedByAccountId.value,
      );
    }
    if (publishedAt.present) {
      map['published_at'] = Variable<DateTime>(publishedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CurrentTankCalibrationsCompanion(')
          ..write('tankId: $tankId, ')
          ..write('calibrationVersionId: $calibrationVersionId, ')
          ..write('publishedByAccountId: $publishedByAccountId, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DipReadingsTable extends DipReadings
    with TableInfo<$DipReadingsTable, DipReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DipReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tankIdMeta = const VerificationMeta('tankId');
  @override
  late final GeneratedColumn<String> tankId = GeneratedColumn<String>(
    'tank_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tanks (id)',
    ),
  );
  static const VerificationMeta _measurementTenthsMillimetreMeta =
      const VerificationMeta('measurementTenthsMillimetre');
  @override
  late final GeneratedColumn<int> measurementTenthsMillimetre =
      GeneratedColumn<int>(
        'measurement_tenths_millimetre',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (measurement_tenths_millimetre >= 0)',
      );
  static const VerificationMeta _calculatedMilliLitresMeta =
      const VerificationMeta('calculatedMilliLitres');
  @override
  late final GeneratedColumn<int> calculatedMilliLitres = GeneratedColumn<int>(
    'calculated_milli_litres',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (calculated_milli_litres >= 0)',
  );
  static const VerificationMeta _capacityAtReadingMilliLitresMeta =
      const VerificationMeta('capacityAtReadingMilliLitres');
  @override
  late final GeneratedColumn<int> capacityAtReadingMilliLitres =
      GeneratedColumn<int>(
        'capacity_at_reading_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (capacity_at_reading_milli_litres > 0 AND calculated_milli_litres <= capacity_at_reading_milli_litres)',
      );
  static const VerificationMeta _calibrationVersionIdMeta =
      const VerificationMeta('calibrationVersionId');
  @override
  late final GeneratedColumn<String> calibrationVersionId =
      GeneratedColumn<String>(
        'calibration_version_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _chartValueAtReadingMilliLitresMeta =
      const VerificationMeta('chartValueAtReadingMilliLitres');
  @override
  late final GeneratedColumn<int> chartValueAtReadingMilliLitres =
      GeneratedColumn<int>(
        'chart_value_at_reading_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (chart_value_at_reading_milli_litres >= 0)',
      );
  static const VerificationMeta _perMillimetreAtReadingMilliLitresMeta =
      const VerificationMeta('perMillimetreAtReadingMilliLitres');
  @override
  late final GeneratedColumn<int> perMillimetreAtReadingMilliLitres =
      GeneratedColumn<int>(
        'per_millimetre_at_reading_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (per_millimetre_at_reading_milli_litres >= 0)',
      );
  static const VerificationMeta _decimalDigitAtReadingMeta =
      const VerificationMeta('decimalDigitAtReading');
  @override
  late final GeneratedColumn<int> decimalDigitAtReading = GeneratedColumn<int>(
    'decimal_digit_at_reading',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (decimal_digit_at_reading BETWEEN 0 AND 9)',
  );
  static const VerificationMeta _actorAccountIdMeta = const VerificationMeta(
    'actorAccountId',
  );
  @override
  late final GeneratedColumn<String> actorAccountId = GeneratedColumn<String>(
    'actor_account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tankId,
    measurementTenthsMillimetre,
    calculatedMilliLitres,
    capacityAtReadingMilliLitres,
    calibrationVersionId,
    chartValueAtReadingMilliLitres,
    perMillimetreAtReadingMilliLitres,
    decimalDigitAtReading,
    actorAccountId,
    recordedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dip_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<DipReading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tank_id')) {
      context.handle(
        _tankIdMeta,
        tankId.isAcceptableOrUnknown(data['tank_id']!, _tankIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tankIdMeta);
    }
    if (data.containsKey('measurement_tenths_millimetre')) {
      context.handle(
        _measurementTenthsMillimetreMeta,
        measurementTenthsMillimetre.isAcceptableOrUnknown(
          data['measurement_tenths_millimetre']!,
          _measurementTenthsMillimetreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measurementTenthsMillimetreMeta);
    }
    if (data.containsKey('calculated_milli_litres')) {
      context.handle(
        _calculatedMilliLitresMeta,
        calculatedMilliLitres.isAcceptableOrUnknown(
          data['calculated_milli_litres']!,
          _calculatedMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calculatedMilliLitresMeta);
    }
    if (data.containsKey('capacity_at_reading_milli_litres')) {
      context.handle(
        _capacityAtReadingMilliLitresMeta,
        capacityAtReadingMilliLitres.isAcceptableOrUnknown(
          data['capacity_at_reading_milli_litres']!,
          _capacityAtReadingMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_capacityAtReadingMilliLitresMeta);
    }
    if (data.containsKey('calibration_version_id')) {
      context.handle(
        _calibrationVersionIdMeta,
        calibrationVersionId.isAcceptableOrUnknown(
          data['calibration_version_id']!,
          _calibrationVersionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calibrationVersionIdMeta);
    }
    if (data.containsKey('chart_value_at_reading_milli_litres')) {
      context.handle(
        _chartValueAtReadingMilliLitresMeta,
        chartValueAtReadingMilliLitres.isAcceptableOrUnknown(
          data['chart_value_at_reading_milli_litres']!,
          _chartValueAtReadingMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_chartValueAtReadingMilliLitresMeta);
    }
    if (data.containsKey('per_millimetre_at_reading_milli_litres')) {
      context.handle(
        _perMillimetreAtReadingMilliLitresMeta,
        perMillimetreAtReadingMilliLitres.isAcceptableOrUnknown(
          data['per_millimetre_at_reading_milli_litres']!,
          _perMillimetreAtReadingMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_perMillimetreAtReadingMilliLitresMeta);
    }
    if (data.containsKey('decimal_digit_at_reading')) {
      context.handle(
        _decimalDigitAtReadingMeta,
        decimalDigitAtReading.isAcceptableOrUnknown(
          data['decimal_digit_at_reading']!,
          _decimalDigitAtReadingMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_decimalDigitAtReadingMeta);
    }
    if (data.containsKey('actor_account_id')) {
      context.handle(
        _actorAccountIdMeta,
        actorAccountId.isAcceptableOrUnknown(
          data['actor_account_id']!,
          _actorAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actorAccountIdMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DipReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DipReading(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_id'],
      )!,
      measurementTenthsMillimetre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}measurement_tenths_millimetre'],
      )!,
      calculatedMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calculated_milli_litres'],
      )!,
      capacityAtReadingMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capacity_at_reading_milli_litres'],
      )!,
      calibrationVersionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}calibration_version_id'],
      )!,
      chartValueAtReadingMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chart_value_at_reading_milli_litres'],
      )!,
      perMillimetreAtReadingMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}per_millimetre_at_reading_milli_litres'],
      )!,
      decimalDigitAtReading: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}decimal_digit_at_reading'],
      )!,
      actorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_account_id'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  $DipReadingsTable createAlias(String alias) {
    return $DipReadingsTable(attachedDatabase, alias);
  }
}

class DipReading extends DataClass implements Insertable<DipReading> {
  final String id;
  final String tankId;
  final int measurementTenthsMillimetre;
  final int calculatedMilliLitres;
  final int capacityAtReadingMilliLitres;
  final String calibrationVersionId;
  final int chartValueAtReadingMilliLitres;
  final int perMillimetreAtReadingMilliLitres;
  final int decimalDigitAtReading;
  final String actorAccountId;
  final DateTime recordedAt;
  const DipReading({
    required this.id,
    required this.tankId,
    required this.measurementTenthsMillimetre,
    required this.calculatedMilliLitres,
    required this.capacityAtReadingMilliLitres,
    required this.calibrationVersionId,
    required this.chartValueAtReadingMilliLitres,
    required this.perMillimetreAtReadingMilliLitres,
    required this.decimalDigitAtReading,
    required this.actorAccountId,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tank_id'] = Variable<String>(tankId);
    map['measurement_tenths_millimetre'] = Variable<int>(
      measurementTenthsMillimetre,
    );
    map['calculated_milli_litres'] = Variable<int>(calculatedMilliLitres);
    map['capacity_at_reading_milli_litres'] = Variable<int>(
      capacityAtReadingMilliLitres,
    );
    map['calibration_version_id'] = Variable<String>(calibrationVersionId);
    map['chart_value_at_reading_milli_litres'] = Variable<int>(
      chartValueAtReadingMilliLitres,
    );
    map['per_millimetre_at_reading_milli_litres'] = Variable<int>(
      perMillimetreAtReadingMilliLitres,
    );
    map['decimal_digit_at_reading'] = Variable<int>(decimalDigitAtReading);
    map['actor_account_id'] = Variable<String>(actorAccountId);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  DipReadingsCompanion toCompanion(bool nullToAbsent) {
    return DipReadingsCompanion(
      id: Value(id),
      tankId: Value(tankId),
      measurementTenthsMillimetre: Value(measurementTenthsMillimetre),
      calculatedMilliLitres: Value(calculatedMilliLitres),
      capacityAtReadingMilliLitres: Value(capacityAtReadingMilliLitres),
      calibrationVersionId: Value(calibrationVersionId),
      chartValueAtReadingMilliLitres: Value(chartValueAtReadingMilliLitres),
      perMillimetreAtReadingMilliLitres: Value(
        perMillimetreAtReadingMilliLitres,
      ),
      decimalDigitAtReading: Value(decimalDigitAtReading),
      actorAccountId: Value(actorAccountId),
      recordedAt: Value(recordedAt),
    );
  }

  factory DipReading.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DipReading(
      id: serializer.fromJson<String>(json['id']),
      tankId: serializer.fromJson<String>(json['tankId']),
      measurementTenthsMillimetre: serializer.fromJson<int>(
        json['measurementTenthsMillimetre'],
      ),
      calculatedMilliLitres: serializer.fromJson<int>(
        json['calculatedMilliLitres'],
      ),
      capacityAtReadingMilliLitres: serializer.fromJson<int>(
        json['capacityAtReadingMilliLitres'],
      ),
      calibrationVersionId: serializer.fromJson<String>(
        json['calibrationVersionId'],
      ),
      chartValueAtReadingMilliLitres: serializer.fromJson<int>(
        json['chartValueAtReadingMilliLitres'],
      ),
      perMillimetreAtReadingMilliLitres: serializer.fromJson<int>(
        json['perMillimetreAtReadingMilliLitres'],
      ),
      decimalDigitAtReading: serializer.fromJson<int>(
        json['decimalDigitAtReading'],
      ),
      actorAccountId: serializer.fromJson<String>(json['actorAccountId']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tankId': serializer.toJson<String>(tankId),
      'measurementTenthsMillimetre': serializer.toJson<int>(
        measurementTenthsMillimetre,
      ),
      'calculatedMilliLitres': serializer.toJson<int>(calculatedMilliLitres),
      'capacityAtReadingMilliLitres': serializer.toJson<int>(
        capacityAtReadingMilliLitres,
      ),
      'calibrationVersionId': serializer.toJson<String>(calibrationVersionId),
      'chartValueAtReadingMilliLitres': serializer.toJson<int>(
        chartValueAtReadingMilliLitres,
      ),
      'perMillimetreAtReadingMilliLitres': serializer.toJson<int>(
        perMillimetreAtReadingMilliLitres,
      ),
      'decimalDigitAtReading': serializer.toJson<int>(decimalDigitAtReading),
      'actorAccountId': serializer.toJson<String>(actorAccountId),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  DipReading copyWith({
    String? id,
    String? tankId,
    int? measurementTenthsMillimetre,
    int? calculatedMilliLitres,
    int? capacityAtReadingMilliLitres,
    String? calibrationVersionId,
    int? chartValueAtReadingMilliLitres,
    int? perMillimetreAtReadingMilliLitres,
    int? decimalDigitAtReading,
    String? actorAccountId,
    DateTime? recordedAt,
  }) => DipReading(
    id: id ?? this.id,
    tankId: tankId ?? this.tankId,
    measurementTenthsMillimetre:
        measurementTenthsMillimetre ?? this.measurementTenthsMillimetre,
    calculatedMilliLitres: calculatedMilliLitres ?? this.calculatedMilliLitres,
    capacityAtReadingMilliLitres:
        capacityAtReadingMilliLitres ?? this.capacityAtReadingMilliLitres,
    calibrationVersionId: calibrationVersionId ?? this.calibrationVersionId,
    chartValueAtReadingMilliLitres:
        chartValueAtReadingMilliLitres ?? this.chartValueAtReadingMilliLitres,
    perMillimetreAtReadingMilliLitres:
        perMillimetreAtReadingMilliLitres ??
        this.perMillimetreAtReadingMilliLitres,
    decimalDigitAtReading: decimalDigitAtReading ?? this.decimalDigitAtReading,
    actorAccountId: actorAccountId ?? this.actorAccountId,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  DipReading copyWithCompanion(DipReadingsCompanion data) {
    return DipReading(
      id: data.id.present ? data.id.value : this.id,
      tankId: data.tankId.present ? data.tankId.value : this.tankId,
      measurementTenthsMillimetre: data.measurementTenthsMillimetre.present
          ? data.measurementTenthsMillimetre.value
          : this.measurementTenthsMillimetre,
      calculatedMilliLitres: data.calculatedMilliLitres.present
          ? data.calculatedMilliLitres.value
          : this.calculatedMilliLitres,
      capacityAtReadingMilliLitres: data.capacityAtReadingMilliLitres.present
          ? data.capacityAtReadingMilliLitres.value
          : this.capacityAtReadingMilliLitres,
      calibrationVersionId: data.calibrationVersionId.present
          ? data.calibrationVersionId.value
          : this.calibrationVersionId,
      chartValueAtReadingMilliLitres:
          data.chartValueAtReadingMilliLitres.present
          ? data.chartValueAtReadingMilliLitres.value
          : this.chartValueAtReadingMilliLitres,
      perMillimetreAtReadingMilliLitres:
          data.perMillimetreAtReadingMilliLitres.present
          ? data.perMillimetreAtReadingMilliLitres.value
          : this.perMillimetreAtReadingMilliLitres,
      decimalDigitAtReading: data.decimalDigitAtReading.present
          ? data.decimalDigitAtReading.value
          : this.decimalDigitAtReading,
      actorAccountId: data.actorAccountId.present
          ? data.actorAccountId.value
          : this.actorAccountId,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DipReading(')
          ..write('id: $id, ')
          ..write('tankId: $tankId, ')
          ..write('measurementTenthsMillimetre: $measurementTenthsMillimetre, ')
          ..write('calculatedMilliLitres: $calculatedMilliLitres, ')
          ..write(
            'capacityAtReadingMilliLitres: $capacityAtReadingMilliLitres, ',
          )
          ..write('calibrationVersionId: $calibrationVersionId, ')
          ..write(
            'chartValueAtReadingMilliLitres: $chartValueAtReadingMilliLitres, ',
          )
          ..write(
            'perMillimetreAtReadingMilliLitres: $perMillimetreAtReadingMilliLitres, ',
          )
          ..write('decimalDigitAtReading: $decimalDigitAtReading, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tankId,
    measurementTenthsMillimetre,
    calculatedMilliLitres,
    capacityAtReadingMilliLitres,
    calibrationVersionId,
    chartValueAtReadingMilliLitres,
    perMillimetreAtReadingMilliLitres,
    decimalDigitAtReading,
    actorAccountId,
    recordedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DipReading &&
          other.id == this.id &&
          other.tankId == this.tankId &&
          other.measurementTenthsMillimetre ==
              this.measurementTenthsMillimetre &&
          other.calculatedMilliLitres == this.calculatedMilliLitres &&
          other.capacityAtReadingMilliLitres ==
              this.capacityAtReadingMilliLitres &&
          other.calibrationVersionId == this.calibrationVersionId &&
          other.chartValueAtReadingMilliLitres ==
              this.chartValueAtReadingMilliLitres &&
          other.perMillimetreAtReadingMilliLitres ==
              this.perMillimetreAtReadingMilliLitres &&
          other.decimalDigitAtReading == this.decimalDigitAtReading &&
          other.actorAccountId == this.actorAccountId &&
          other.recordedAt == this.recordedAt);
}

class DipReadingsCompanion extends UpdateCompanion<DipReading> {
  final Value<String> id;
  final Value<String> tankId;
  final Value<int> measurementTenthsMillimetre;
  final Value<int> calculatedMilliLitres;
  final Value<int> capacityAtReadingMilliLitres;
  final Value<String> calibrationVersionId;
  final Value<int> chartValueAtReadingMilliLitres;
  final Value<int> perMillimetreAtReadingMilliLitres;
  final Value<int> decimalDigitAtReading;
  final Value<String> actorAccountId;
  final Value<DateTime> recordedAt;
  final Value<int> rowid;
  const DipReadingsCompanion({
    this.id = const Value.absent(),
    this.tankId = const Value.absent(),
    this.measurementTenthsMillimetre = const Value.absent(),
    this.calculatedMilliLitres = const Value.absent(),
    this.capacityAtReadingMilliLitres = const Value.absent(),
    this.calibrationVersionId = const Value.absent(),
    this.chartValueAtReadingMilliLitres = const Value.absent(),
    this.perMillimetreAtReadingMilliLitres = const Value.absent(),
    this.decimalDigitAtReading = const Value.absent(),
    this.actorAccountId = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DipReadingsCompanion.insert({
    required String id,
    required String tankId,
    required int measurementTenthsMillimetre,
    required int calculatedMilliLitres,
    required int capacityAtReadingMilliLitres,
    required String calibrationVersionId,
    required int chartValueAtReadingMilliLitres,
    required int perMillimetreAtReadingMilliLitres,
    required int decimalDigitAtReading,
    required String actorAccountId,
    required DateTime recordedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tankId = Value(tankId),
       measurementTenthsMillimetre = Value(measurementTenthsMillimetre),
       calculatedMilliLitres = Value(calculatedMilliLitres),
       capacityAtReadingMilliLitres = Value(capacityAtReadingMilliLitres),
       calibrationVersionId = Value(calibrationVersionId),
       chartValueAtReadingMilliLitres = Value(chartValueAtReadingMilliLitres),
       perMillimetreAtReadingMilliLitres = Value(
         perMillimetreAtReadingMilliLitres,
       ),
       decimalDigitAtReading = Value(decimalDigitAtReading),
       actorAccountId = Value(actorAccountId),
       recordedAt = Value(recordedAt);
  static Insertable<DipReading> custom({
    Expression<String>? id,
    Expression<String>? tankId,
    Expression<int>? measurementTenthsMillimetre,
    Expression<int>? calculatedMilliLitres,
    Expression<int>? capacityAtReadingMilliLitres,
    Expression<String>? calibrationVersionId,
    Expression<int>? chartValueAtReadingMilliLitres,
    Expression<int>? perMillimetreAtReadingMilliLitres,
    Expression<int>? decimalDigitAtReading,
    Expression<String>? actorAccountId,
    Expression<DateTime>? recordedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tankId != null) 'tank_id': tankId,
      if (measurementTenthsMillimetre != null)
        'measurement_tenths_millimetre': measurementTenthsMillimetre,
      if (calculatedMilliLitres != null)
        'calculated_milli_litres': calculatedMilliLitres,
      if (capacityAtReadingMilliLitres != null)
        'capacity_at_reading_milli_litres': capacityAtReadingMilliLitres,
      if (calibrationVersionId != null)
        'calibration_version_id': calibrationVersionId,
      if (chartValueAtReadingMilliLitres != null)
        'chart_value_at_reading_milli_litres': chartValueAtReadingMilliLitres,
      if (perMillimetreAtReadingMilliLitres != null)
        'per_millimetre_at_reading_milli_litres':
            perMillimetreAtReadingMilliLitres,
      if (decimalDigitAtReading != null)
        'decimal_digit_at_reading': decimalDigitAtReading,
      if (actorAccountId != null) 'actor_account_id': actorAccountId,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DipReadingsCompanion copyWith({
    Value<String>? id,
    Value<String>? tankId,
    Value<int>? measurementTenthsMillimetre,
    Value<int>? calculatedMilliLitres,
    Value<int>? capacityAtReadingMilliLitres,
    Value<String>? calibrationVersionId,
    Value<int>? chartValueAtReadingMilliLitres,
    Value<int>? perMillimetreAtReadingMilliLitres,
    Value<int>? decimalDigitAtReading,
    Value<String>? actorAccountId,
    Value<DateTime>? recordedAt,
    Value<int>? rowid,
  }) {
    return DipReadingsCompanion(
      id: id ?? this.id,
      tankId: tankId ?? this.tankId,
      measurementTenthsMillimetre:
          measurementTenthsMillimetre ?? this.measurementTenthsMillimetre,
      calculatedMilliLitres:
          calculatedMilliLitres ?? this.calculatedMilliLitres,
      capacityAtReadingMilliLitres:
          capacityAtReadingMilliLitres ?? this.capacityAtReadingMilliLitres,
      calibrationVersionId: calibrationVersionId ?? this.calibrationVersionId,
      chartValueAtReadingMilliLitres:
          chartValueAtReadingMilliLitres ?? this.chartValueAtReadingMilliLitres,
      perMillimetreAtReadingMilliLitres:
          perMillimetreAtReadingMilliLitres ??
          this.perMillimetreAtReadingMilliLitres,
      decimalDigitAtReading:
          decimalDigitAtReading ?? this.decimalDigitAtReading,
      actorAccountId: actorAccountId ?? this.actorAccountId,
      recordedAt: recordedAt ?? this.recordedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tankId.present) {
      map['tank_id'] = Variable<String>(tankId.value);
    }
    if (measurementTenthsMillimetre.present) {
      map['measurement_tenths_millimetre'] = Variable<int>(
        measurementTenthsMillimetre.value,
      );
    }
    if (calculatedMilliLitres.present) {
      map['calculated_milli_litres'] = Variable<int>(
        calculatedMilliLitres.value,
      );
    }
    if (capacityAtReadingMilliLitres.present) {
      map['capacity_at_reading_milli_litres'] = Variable<int>(
        capacityAtReadingMilliLitres.value,
      );
    }
    if (calibrationVersionId.present) {
      map['calibration_version_id'] = Variable<String>(
        calibrationVersionId.value,
      );
    }
    if (chartValueAtReadingMilliLitres.present) {
      map['chart_value_at_reading_milli_litres'] = Variable<int>(
        chartValueAtReadingMilliLitres.value,
      );
    }
    if (perMillimetreAtReadingMilliLitres.present) {
      map['per_millimetre_at_reading_milli_litres'] = Variable<int>(
        perMillimetreAtReadingMilliLitres.value,
      );
    }
    if (decimalDigitAtReading.present) {
      map['decimal_digit_at_reading'] = Variable<int>(
        decimalDigitAtReading.value,
      );
    }
    if (actorAccountId.present) {
      map['actor_account_id'] = Variable<String>(actorAccountId.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DipReadingsCompanion(')
          ..write('id: $id, ')
          ..write('tankId: $tankId, ')
          ..write('measurementTenthsMillimetre: $measurementTenthsMillimetre, ')
          ..write('calculatedMilliLitres: $calculatedMilliLitres, ')
          ..write(
            'capacityAtReadingMilliLitres: $capacityAtReadingMilliLitres, ',
          )
          ..write('calibrationVersionId: $calibrationVersionId, ')
          ..write(
            'chartValueAtReadingMilliLitres: $chartValueAtReadingMilliLitres, ',
          )
          ..write(
            'perMillimetreAtReadingMilliLitres: $perMillimetreAtReadingMilliLitres, ',
          )
          ..write('decimalDigitAtReading: $decimalDigitAtReading, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DipReadingCorrectionsTable extends DipReadingCorrections
    with TableInfo<$DipReadingCorrectionsTable, DipReadingCorrection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DipReadingCorrectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dipReadingIdMeta = const VerificationMeta(
    'dipReadingId',
  );
  @override
  late final GeneratedColumn<String> dipReadingId = GeneratedColumn<String>(
    'dip_reading_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tankIdMeta = const VerificationMeta('tankId');
  @override
  late final GeneratedColumn<String> tankId = GeneratedColumn<String>(
    'tank_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionNumberMeta = const VerificationMeta(
    'revisionNumber',
  );
  @override
  late final GeneratedColumn<int> revisionNumber = GeneratedColumn<int>(
    'revision_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (revision_number > 0)',
  );
  static const VerificationMeta _previousMeasurementTenthsMillimetreMeta =
      const VerificationMeta('previousMeasurementTenthsMillimetre');
  @override
  late final GeneratedColumn<int> previousMeasurementTenthsMillimetre =
      GeneratedColumn<int>(
        'previous_measurement_tenths_millimetre',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (previous_measurement_tenths_millimetre >= 0)',
      );
  static const VerificationMeta _previousCalculatedMilliLitresMeta =
      const VerificationMeta('previousCalculatedMilliLitres');
  @override
  late final GeneratedColumn<int> previousCalculatedMilliLitres =
      GeneratedColumn<int>(
        'previous_calculated_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (previous_calculated_milli_litres >= 0)',
      );
  static const VerificationMeta _replacementMeasurementTenthsMillimetreMeta =
      const VerificationMeta('replacementMeasurementTenthsMillimetre');
  @override
  late final GeneratedColumn<int> replacementMeasurementTenthsMillimetre =
      GeneratedColumn<int>(
        'replacement_measurement_tenths_millimetre',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (replacement_measurement_tenths_millimetre >= 0)',
      );
  static const VerificationMeta _replacementCalculatedMilliLitresMeta =
      const VerificationMeta('replacementCalculatedMilliLitres');
  @override
  late final GeneratedColumn<int> replacementCalculatedMilliLitres =
      GeneratedColumn<int>(
        'replacement_calculated_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (replacement_calculated_milli_litres >= 0)',
      );
  static const VerificationMeta _capacityAtCorrectionMilliLitresMeta =
      const VerificationMeta('capacityAtCorrectionMilliLitres');
  @override
  late final GeneratedColumn<int> capacityAtCorrectionMilliLitres =
      GeneratedColumn<int>(
        'capacity_at_correction_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (capacity_at_correction_milli_litres > 0 AND replacement_calculated_milli_litres <= capacity_at_correction_milli_litres)',
      );
  static const VerificationMeta _chartValueAtCorrectionMilliLitresMeta =
      const VerificationMeta('chartValueAtCorrectionMilliLitres');
  @override
  late final GeneratedColumn<int> chartValueAtCorrectionMilliLitres =
      GeneratedColumn<int>(
        'chart_value_at_correction_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (chart_value_at_correction_milli_litres >= 0)',
      );
  static const VerificationMeta _perMillimetreAtCorrectionMilliLitresMeta =
      const VerificationMeta('perMillimetreAtCorrectionMilliLitres');
  @override
  late final GeneratedColumn<int> perMillimetreAtCorrectionMilliLitres =
      GeneratedColumn<int>(
        'per_millimetre_at_correction_milli_litres',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (per_millimetre_at_correction_milli_litres >= 0)',
      );
  static const VerificationMeta _decimalDigitAtCorrectionMeta =
      const VerificationMeta('decimalDigitAtCorrection');
  @override
  late final GeneratedColumn<int> decimalDigitAtCorrection =
      GeneratedColumn<int>(
        'decimal_digit_at_correction',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (decimal_digit_at_correction BETWEEN 0 AND 9)',
      );
  static const VerificationMeta _calibrationVersionIdMeta =
      const VerificationMeta('calibrationVersionId');
  @override
  late final GeneratedColumn<String> calibrationVersionId =
      GeneratedColumn<String>(
        'calibration_version_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _actorAccountIdMeta = const VerificationMeta(
    'actorAccountId',
  );
  @override
  late final GeneratedColumn<String> actorAccountId = GeneratedColumn<String>(
    'actor_account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _correctedAtMeta = const VerificationMeta(
    'correctedAt',
  );
  @override
  late final GeneratedColumn<DateTime> correctedAt = GeneratedColumn<DateTime>(
    'corrected_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(trim(reason)) > 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dipReadingId,
    tankId,
    revisionNumber,
    previousMeasurementTenthsMillimetre,
    previousCalculatedMilliLitres,
    replacementMeasurementTenthsMillimetre,
    replacementCalculatedMilliLitres,
    capacityAtCorrectionMilliLitres,
    chartValueAtCorrectionMilliLitres,
    perMillimetreAtCorrectionMilliLitres,
    decimalDigitAtCorrection,
    calibrationVersionId,
    actorAccountId,
    correctedAt,
    reason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dip_reading_corrections';
  @override
  VerificationContext validateIntegrity(
    Insertable<DipReadingCorrection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('dip_reading_id')) {
      context.handle(
        _dipReadingIdMeta,
        dipReadingId.isAcceptableOrUnknown(
          data['dip_reading_id']!,
          _dipReadingIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dipReadingIdMeta);
    }
    if (data.containsKey('tank_id')) {
      context.handle(
        _tankIdMeta,
        tankId.isAcceptableOrUnknown(data['tank_id']!, _tankIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tankIdMeta);
    }
    if (data.containsKey('revision_number')) {
      context.handle(
        _revisionNumberMeta,
        revisionNumber.isAcceptableOrUnknown(
          data['revision_number']!,
          _revisionNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_revisionNumberMeta);
    }
    if (data.containsKey('previous_measurement_tenths_millimetre')) {
      context.handle(
        _previousMeasurementTenthsMillimetreMeta,
        previousMeasurementTenthsMillimetre.isAcceptableOrUnknown(
          data['previous_measurement_tenths_millimetre']!,
          _previousMeasurementTenthsMillimetreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_previousMeasurementTenthsMillimetreMeta);
    }
    if (data.containsKey('previous_calculated_milli_litres')) {
      context.handle(
        _previousCalculatedMilliLitresMeta,
        previousCalculatedMilliLitres.isAcceptableOrUnknown(
          data['previous_calculated_milli_litres']!,
          _previousCalculatedMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_previousCalculatedMilliLitresMeta);
    }
    if (data.containsKey('replacement_measurement_tenths_millimetre')) {
      context.handle(
        _replacementMeasurementTenthsMillimetreMeta,
        replacementMeasurementTenthsMillimetre.isAcceptableOrUnknown(
          data['replacement_measurement_tenths_millimetre']!,
          _replacementMeasurementTenthsMillimetreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_replacementMeasurementTenthsMillimetreMeta);
    }
    if (data.containsKey('replacement_calculated_milli_litres')) {
      context.handle(
        _replacementCalculatedMilliLitresMeta,
        replacementCalculatedMilliLitres.isAcceptableOrUnknown(
          data['replacement_calculated_milli_litres']!,
          _replacementCalculatedMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_replacementCalculatedMilliLitresMeta);
    }
    if (data.containsKey('capacity_at_correction_milli_litres')) {
      context.handle(
        _capacityAtCorrectionMilliLitresMeta,
        capacityAtCorrectionMilliLitres.isAcceptableOrUnknown(
          data['capacity_at_correction_milli_litres']!,
          _capacityAtCorrectionMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_capacityAtCorrectionMilliLitresMeta);
    }
    if (data.containsKey('chart_value_at_correction_milli_litres')) {
      context.handle(
        _chartValueAtCorrectionMilliLitresMeta,
        chartValueAtCorrectionMilliLitres.isAcceptableOrUnknown(
          data['chart_value_at_correction_milli_litres']!,
          _chartValueAtCorrectionMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_chartValueAtCorrectionMilliLitresMeta);
    }
    if (data.containsKey('per_millimetre_at_correction_milli_litres')) {
      context.handle(
        _perMillimetreAtCorrectionMilliLitresMeta,
        perMillimetreAtCorrectionMilliLitres.isAcceptableOrUnknown(
          data['per_millimetre_at_correction_milli_litres']!,
          _perMillimetreAtCorrectionMilliLitresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_perMillimetreAtCorrectionMilliLitresMeta);
    }
    if (data.containsKey('decimal_digit_at_correction')) {
      context.handle(
        _decimalDigitAtCorrectionMeta,
        decimalDigitAtCorrection.isAcceptableOrUnknown(
          data['decimal_digit_at_correction']!,
          _decimalDigitAtCorrectionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_decimalDigitAtCorrectionMeta);
    }
    if (data.containsKey('calibration_version_id')) {
      context.handle(
        _calibrationVersionIdMeta,
        calibrationVersionId.isAcceptableOrUnknown(
          data['calibration_version_id']!,
          _calibrationVersionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calibrationVersionIdMeta);
    }
    if (data.containsKey('actor_account_id')) {
      context.handle(
        _actorAccountIdMeta,
        actorAccountId.isAcceptableOrUnknown(
          data['actor_account_id']!,
          _actorAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actorAccountIdMeta);
    }
    if (data.containsKey('corrected_at')) {
      context.handle(
        _correctedAtMeta,
        correctedAt.isAcceptableOrUnknown(
          data['corrected_at']!,
          _correctedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_correctedAtMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {dipReadingId, revisionNumber},
  ];
  @override
  DipReadingCorrection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DipReadingCorrection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dipReadingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dip_reading_id'],
      )!,
      tankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_id'],
      )!,
      revisionNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision_number'],
      )!,
      previousMeasurementTenthsMillimetre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}previous_measurement_tenths_millimetre'],
      )!,
      previousCalculatedMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}previous_calculated_milli_litres'],
      )!,
      replacementMeasurementTenthsMillimetre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}replacement_measurement_tenths_millimetre'],
      )!,
      replacementCalculatedMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}replacement_calculated_milli_litres'],
      )!,
      capacityAtCorrectionMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capacity_at_correction_milli_litres'],
      )!,
      chartValueAtCorrectionMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chart_value_at_correction_milli_litres'],
      )!,
      perMillimetreAtCorrectionMilliLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}per_millimetre_at_correction_milli_litres'],
      )!,
      decimalDigitAtCorrection: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}decimal_digit_at_correction'],
      )!,
      calibrationVersionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}calibration_version_id'],
      )!,
      actorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_account_id'],
      )!,
      correctedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}corrected_at'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
    );
  }

  @override
  $DipReadingCorrectionsTable createAlias(String alias) {
    return $DipReadingCorrectionsTable(attachedDatabase, alias);
  }
}

class DipReadingCorrection extends DataClass
    implements Insertable<DipReadingCorrection> {
  final String id;
  final String dipReadingId;
  final String tankId;
  final int revisionNumber;
  final int previousMeasurementTenthsMillimetre;
  final int previousCalculatedMilliLitres;
  final int replacementMeasurementTenthsMillimetre;
  final int replacementCalculatedMilliLitres;
  final int capacityAtCorrectionMilliLitres;
  final int chartValueAtCorrectionMilliLitres;
  final int perMillimetreAtCorrectionMilliLitres;
  final int decimalDigitAtCorrection;
  final String calibrationVersionId;
  final String actorAccountId;
  final DateTime correctedAt;
  final String reason;
  const DipReadingCorrection({
    required this.id,
    required this.dipReadingId,
    required this.tankId,
    required this.revisionNumber,
    required this.previousMeasurementTenthsMillimetre,
    required this.previousCalculatedMilliLitres,
    required this.replacementMeasurementTenthsMillimetre,
    required this.replacementCalculatedMilliLitres,
    required this.capacityAtCorrectionMilliLitres,
    required this.chartValueAtCorrectionMilliLitres,
    required this.perMillimetreAtCorrectionMilliLitres,
    required this.decimalDigitAtCorrection,
    required this.calibrationVersionId,
    required this.actorAccountId,
    required this.correctedAt,
    required this.reason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dip_reading_id'] = Variable<String>(dipReadingId);
    map['tank_id'] = Variable<String>(tankId);
    map['revision_number'] = Variable<int>(revisionNumber);
    map['previous_measurement_tenths_millimetre'] = Variable<int>(
      previousMeasurementTenthsMillimetre,
    );
    map['previous_calculated_milli_litres'] = Variable<int>(
      previousCalculatedMilliLitres,
    );
    map['replacement_measurement_tenths_millimetre'] = Variable<int>(
      replacementMeasurementTenthsMillimetre,
    );
    map['replacement_calculated_milli_litres'] = Variable<int>(
      replacementCalculatedMilliLitres,
    );
    map['capacity_at_correction_milli_litres'] = Variable<int>(
      capacityAtCorrectionMilliLitres,
    );
    map['chart_value_at_correction_milli_litres'] = Variable<int>(
      chartValueAtCorrectionMilliLitres,
    );
    map['per_millimetre_at_correction_milli_litres'] = Variable<int>(
      perMillimetreAtCorrectionMilliLitres,
    );
    map['decimal_digit_at_correction'] = Variable<int>(
      decimalDigitAtCorrection,
    );
    map['calibration_version_id'] = Variable<String>(calibrationVersionId);
    map['actor_account_id'] = Variable<String>(actorAccountId);
    map['corrected_at'] = Variable<DateTime>(correctedAt);
    map['reason'] = Variable<String>(reason);
    return map;
  }

  DipReadingCorrectionsCompanion toCompanion(bool nullToAbsent) {
    return DipReadingCorrectionsCompanion(
      id: Value(id),
      dipReadingId: Value(dipReadingId),
      tankId: Value(tankId),
      revisionNumber: Value(revisionNumber),
      previousMeasurementTenthsMillimetre: Value(
        previousMeasurementTenthsMillimetre,
      ),
      previousCalculatedMilliLitres: Value(previousCalculatedMilliLitres),
      replacementMeasurementTenthsMillimetre: Value(
        replacementMeasurementTenthsMillimetre,
      ),
      replacementCalculatedMilliLitres: Value(replacementCalculatedMilliLitres),
      capacityAtCorrectionMilliLitres: Value(capacityAtCorrectionMilliLitres),
      chartValueAtCorrectionMilliLitres: Value(
        chartValueAtCorrectionMilliLitres,
      ),
      perMillimetreAtCorrectionMilliLitres: Value(
        perMillimetreAtCorrectionMilliLitres,
      ),
      decimalDigitAtCorrection: Value(decimalDigitAtCorrection),
      calibrationVersionId: Value(calibrationVersionId),
      actorAccountId: Value(actorAccountId),
      correctedAt: Value(correctedAt),
      reason: Value(reason),
    );
  }

  factory DipReadingCorrection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DipReadingCorrection(
      id: serializer.fromJson<String>(json['id']),
      dipReadingId: serializer.fromJson<String>(json['dipReadingId']),
      tankId: serializer.fromJson<String>(json['tankId']),
      revisionNumber: serializer.fromJson<int>(json['revisionNumber']),
      previousMeasurementTenthsMillimetre: serializer.fromJson<int>(
        json['previousMeasurementTenthsMillimetre'],
      ),
      previousCalculatedMilliLitres: serializer.fromJson<int>(
        json['previousCalculatedMilliLitres'],
      ),
      replacementMeasurementTenthsMillimetre: serializer.fromJson<int>(
        json['replacementMeasurementTenthsMillimetre'],
      ),
      replacementCalculatedMilliLitres: serializer.fromJson<int>(
        json['replacementCalculatedMilliLitres'],
      ),
      capacityAtCorrectionMilliLitres: serializer.fromJson<int>(
        json['capacityAtCorrectionMilliLitres'],
      ),
      chartValueAtCorrectionMilliLitres: serializer.fromJson<int>(
        json['chartValueAtCorrectionMilliLitres'],
      ),
      perMillimetreAtCorrectionMilliLitres: serializer.fromJson<int>(
        json['perMillimetreAtCorrectionMilliLitres'],
      ),
      decimalDigitAtCorrection: serializer.fromJson<int>(
        json['decimalDigitAtCorrection'],
      ),
      calibrationVersionId: serializer.fromJson<String>(
        json['calibrationVersionId'],
      ),
      actorAccountId: serializer.fromJson<String>(json['actorAccountId']),
      correctedAt: serializer.fromJson<DateTime>(json['correctedAt']),
      reason: serializer.fromJson<String>(json['reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dipReadingId': serializer.toJson<String>(dipReadingId),
      'tankId': serializer.toJson<String>(tankId),
      'revisionNumber': serializer.toJson<int>(revisionNumber),
      'previousMeasurementTenthsMillimetre': serializer.toJson<int>(
        previousMeasurementTenthsMillimetre,
      ),
      'previousCalculatedMilliLitres': serializer.toJson<int>(
        previousCalculatedMilliLitres,
      ),
      'replacementMeasurementTenthsMillimetre': serializer.toJson<int>(
        replacementMeasurementTenthsMillimetre,
      ),
      'replacementCalculatedMilliLitres': serializer.toJson<int>(
        replacementCalculatedMilliLitres,
      ),
      'capacityAtCorrectionMilliLitres': serializer.toJson<int>(
        capacityAtCorrectionMilliLitres,
      ),
      'chartValueAtCorrectionMilliLitres': serializer.toJson<int>(
        chartValueAtCorrectionMilliLitres,
      ),
      'perMillimetreAtCorrectionMilliLitres': serializer.toJson<int>(
        perMillimetreAtCorrectionMilliLitres,
      ),
      'decimalDigitAtCorrection': serializer.toJson<int>(
        decimalDigitAtCorrection,
      ),
      'calibrationVersionId': serializer.toJson<String>(calibrationVersionId),
      'actorAccountId': serializer.toJson<String>(actorAccountId),
      'correctedAt': serializer.toJson<DateTime>(correctedAt),
      'reason': serializer.toJson<String>(reason),
    };
  }

  DipReadingCorrection copyWith({
    String? id,
    String? dipReadingId,
    String? tankId,
    int? revisionNumber,
    int? previousMeasurementTenthsMillimetre,
    int? previousCalculatedMilliLitres,
    int? replacementMeasurementTenthsMillimetre,
    int? replacementCalculatedMilliLitres,
    int? capacityAtCorrectionMilliLitres,
    int? chartValueAtCorrectionMilliLitres,
    int? perMillimetreAtCorrectionMilliLitres,
    int? decimalDigitAtCorrection,
    String? calibrationVersionId,
    String? actorAccountId,
    DateTime? correctedAt,
    String? reason,
  }) => DipReadingCorrection(
    id: id ?? this.id,
    dipReadingId: dipReadingId ?? this.dipReadingId,
    tankId: tankId ?? this.tankId,
    revisionNumber: revisionNumber ?? this.revisionNumber,
    previousMeasurementTenthsMillimetre:
        previousMeasurementTenthsMillimetre ??
        this.previousMeasurementTenthsMillimetre,
    previousCalculatedMilliLitres:
        previousCalculatedMilliLitres ?? this.previousCalculatedMilliLitres,
    replacementMeasurementTenthsMillimetre:
        replacementMeasurementTenthsMillimetre ??
        this.replacementMeasurementTenthsMillimetre,
    replacementCalculatedMilliLitres:
        replacementCalculatedMilliLitres ??
        this.replacementCalculatedMilliLitres,
    capacityAtCorrectionMilliLitres:
        capacityAtCorrectionMilliLitres ?? this.capacityAtCorrectionMilliLitres,
    chartValueAtCorrectionMilliLitres:
        chartValueAtCorrectionMilliLitres ??
        this.chartValueAtCorrectionMilliLitres,
    perMillimetreAtCorrectionMilliLitres:
        perMillimetreAtCorrectionMilliLitres ??
        this.perMillimetreAtCorrectionMilliLitres,
    decimalDigitAtCorrection:
        decimalDigitAtCorrection ?? this.decimalDigitAtCorrection,
    calibrationVersionId: calibrationVersionId ?? this.calibrationVersionId,
    actorAccountId: actorAccountId ?? this.actorAccountId,
    correctedAt: correctedAt ?? this.correctedAt,
    reason: reason ?? this.reason,
  );
  DipReadingCorrection copyWithCompanion(DipReadingCorrectionsCompanion data) {
    return DipReadingCorrection(
      id: data.id.present ? data.id.value : this.id,
      dipReadingId: data.dipReadingId.present
          ? data.dipReadingId.value
          : this.dipReadingId,
      tankId: data.tankId.present ? data.tankId.value : this.tankId,
      revisionNumber: data.revisionNumber.present
          ? data.revisionNumber.value
          : this.revisionNumber,
      previousMeasurementTenthsMillimetre:
          data.previousMeasurementTenthsMillimetre.present
          ? data.previousMeasurementTenthsMillimetre.value
          : this.previousMeasurementTenthsMillimetre,
      previousCalculatedMilliLitres: data.previousCalculatedMilliLitres.present
          ? data.previousCalculatedMilliLitres.value
          : this.previousCalculatedMilliLitres,
      replacementMeasurementTenthsMillimetre:
          data.replacementMeasurementTenthsMillimetre.present
          ? data.replacementMeasurementTenthsMillimetre.value
          : this.replacementMeasurementTenthsMillimetre,
      replacementCalculatedMilliLitres:
          data.replacementCalculatedMilliLitres.present
          ? data.replacementCalculatedMilliLitres.value
          : this.replacementCalculatedMilliLitres,
      capacityAtCorrectionMilliLitres:
          data.capacityAtCorrectionMilliLitres.present
          ? data.capacityAtCorrectionMilliLitres.value
          : this.capacityAtCorrectionMilliLitres,
      chartValueAtCorrectionMilliLitres:
          data.chartValueAtCorrectionMilliLitres.present
          ? data.chartValueAtCorrectionMilliLitres.value
          : this.chartValueAtCorrectionMilliLitres,
      perMillimetreAtCorrectionMilliLitres:
          data.perMillimetreAtCorrectionMilliLitres.present
          ? data.perMillimetreAtCorrectionMilliLitres.value
          : this.perMillimetreAtCorrectionMilliLitres,
      decimalDigitAtCorrection: data.decimalDigitAtCorrection.present
          ? data.decimalDigitAtCorrection.value
          : this.decimalDigitAtCorrection,
      calibrationVersionId: data.calibrationVersionId.present
          ? data.calibrationVersionId.value
          : this.calibrationVersionId,
      actorAccountId: data.actorAccountId.present
          ? data.actorAccountId.value
          : this.actorAccountId,
      correctedAt: data.correctedAt.present
          ? data.correctedAt.value
          : this.correctedAt,
      reason: data.reason.present ? data.reason.value : this.reason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DipReadingCorrection(')
          ..write('id: $id, ')
          ..write('dipReadingId: $dipReadingId, ')
          ..write('tankId: $tankId, ')
          ..write('revisionNumber: $revisionNumber, ')
          ..write(
            'previousMeasurementTenthsMillimetre: $previousMeasurementTenthsMillimetre, ',
          )
          ..write(
            'previousCalculatedMilliLitres: $previousCalculatedMilliLitres, ',
          )
          ..write(
            'replacementMeasurementTenthsMillimetre: $replacementMeasurementTenthsMillimetre, ',
          )
          ..write(
            'replacementCalculatedMilliLitres: $replacementCalculatedMilliLitres, ',
          )
          ..write(
            'capacityAtCorrectionMilliLitres: $capacityAtCorrectionMilliLitres, ',
          )
          ..write(
            'chartValueAtCorrectionMilliLitres: $chartValueAtCorrectionMilliLitres, ',
          )
          ..write(
            'perMillimetreAtCorrectionMilliLitres: $perMillimetreAtCorrectionMilliLitres, ',
          )
          ..write('decimalDigitAtCorrection: $decimalDigitAtCorrection, ')
          ..write('calibrationVersionId: $calibrationVersionId, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('correctedAt: $correctedAt, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dipReadingId,
    tankId,
    revisionNumber,
    previousMeasurementTenthsMillimetre,
    previousCalculatedMilliLitres,
    replacementMeasurementTenthsMillimetre,
    replacementCalculatedMilliLitres,
    capacityAtCorrectionMilliLitres,
    chartValueAtCorrectionMilliLitres,
    perMillimetreAtCorrectionMilliLitres,
    decimalDigitAtCorrection,
    calibrationVersionId,
    actorAccountId,
    correctedAt,
    reason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DipReadingCorrection &&
          other.id == this.id &&
          other.dipReadingId == this.dipReadingId &&
          other.tankId == this.tankId &&
          other.revisionNumber == this.revisionNumber &&
          other.previousMeasurementTenthsMillimetre ==
              this.previousMeasurementTenthsMillimetre &&
          other.previousCalculatedMilliLitres ==
              this.previousCalculatedMilliLitres &&
          other.replacementMeasurementTenthsMillimetre ==
              this.replacementMeasurementTenthsMillimetre &&
          other.replacementCalculatedMilliLitres ==
              this.replacementCalculatedMilliLitres &&
          other.capacityAtCorrectionMilliLitres ==
              this.capacityAtCorrectionMilliLitres &&
          other.chartValueAtCorrectionMilliLitres ==
              this.chartValueAtCorrectionMilliLitres &&
          other.perMillimetreAtCorrectionMilliLitres ==
              this.perMillimetreAtCorrectionMilliLitres &&
          other.decimalDigitAtCorrection == this.decimalDigitAtCorrection &&
          other.calibrationVersionId == this.calibrationVersionId &&
          other.actorAccountId == this.actorAccountId &&
          other.correctedAt == this.correctedAt &&
          other.reason == this.reason);
}

class DipReadingCorrectionsCompanion
    extends UpdateCompanion<DipReadingCorrection> {
  final Value<String> id;
  final Value<String> dipReadingId;
  final Value<String> tankId;
  final Value<int> revisionNumber;
  final Value<int> previousMeasurementTenthsMillimetre;
  final Value<int> previousCalculatedMilliLitres;
  final Value<int> replacementMeasurementTenthsMillimetre;
  final Value<int> replacementCalculatedMilliLitres;
  final Value<int> capacityAtCorrectionMilliLitres;
  final Value<int> chartValueAtCorrectionMilliLitres;
  final Value<int> perMillimetreAtCorrectionMilliLitres;
  final Value<int> decimalDigitAtCorrection;
  final Value<String> calibrationVersionId;
  final Value<String> actorAccountId;
  final Value<DateTime> correctedAt;
  final Value<String> reason;
  final Value<int> rowid;
  const DipReadingCorrectionsCompanion({
    this.id = const Value.absent(),
    this.dipReadingId = const Value.absent(),
    this.tankId = const Value.absent(),
    this.revisionNumber = const Value.absent(),
    this.previousMeasurementTenthsMillimetre = const Value.absent(),
    this.previousCalculatedMilliLitres = const Value.absent(),
    this.replacementMeasurementTenthsMillimetre = const Value.absent(),
    this.replacementCalculatedMilliLitres = const Value.absent(),
    this.capacityAtCorrectionMilliLitres = const Value.absent(),
    this.chartValueAtCorrectionMilliLitres = const Value.absent(),
    this.perMillimetreAtCorrectionMilliLitres = const Value.absent(),
    this.decimalDigitAtCorrection = const Value.absent(),
    this.calibrationVersionId = const Value.absent(),
    this.actorAccountId = const Value.absent(),
    this.correctedAt = const Value.absent(),
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DipReadingCorrectionsCompanion.insert({
    required String id,
    required String dipReadingId,
    required String tankId,
    required int revisionNumber,
    required int previousMeasurementTenthsMillimetre,
    required int previousCalculatedMilliLitres,
    required int replacementMeasurementTenthsMillimetre,
    required int replacementCalculatedMilliLitres,
    required int capacityAtCorrectionMilliLitres,
    required int chartValueAtCorrectionMilliLitres,
    required int perMillimetreAtCorrectionMilliLitres,
    required int decimalDigitAtCorrection,
    required String calibrationVersionId,
    required String actorAccountId,
    required DateTime correctedAt,
    required String reason,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dipReadingId = Value(dipReadingId),
       tankId = Value(tankId),
       revisionNumber = Value(revisionNumber),
       previousMeasurementTenthsMillimetre = Value(
         previousMeasurementTenthsMillimetre,
       ),
       previousCalculatedMilliLitres = Value(previousCalculatedMilliLitres),
       replacementMeasurementTenthsMillimetre = Value(
         replacementMeasurementTenthsMillimetre,
       ),
       replacementCalculatedMilliLitres = Value(
         replacementCalculatedMilliLitres,
       ),
       capacityAtCorrectionMilliLitres = Value(capacityAtCorrectionMilliLitres),
       chartValueAtCorrectionMilliLitres = Value(
         chartValueAtCorrectionMilliLitres,
       ),
       perMillimetreAtCorrectionMilliLitres = Value(
         perMillimetreAtCorrectionMilliLitres,
       ),
       decimalDigitAtCorrection = Value(decimalDigitAtCorrection),
       calibrationVersionId = Value(calibrationVersionId),
       actorAccountId = Value(actorAccountId),
       correctedAt = Value(correctedAt),
       reason = Value(reason);
  static Insertable<DipReadingCorrection> custom({
    Expression<String>? id,
    Expression<String>? dipReadingId,
    Expression<String>? tankId,
    Expression<int>? revisionNumber,
    Expression<int>? previousMeasurementTenthsMillimetre,
    Expression<int>? previousCalculatedMilliLitres,
    Expression<int>? replacementMeasurementTenthsMillimetre,
    Expression<int>? replacementCalculatedMilliLitres,
    Expression<int>? capacityAtCorrectionMilliLitres,
    Expression<int>? chartValueAtCorrectionMilliLitres,
    Expression<int>? perMillimetreAtCorrectionMilliLitres,
    Expression<int>? decimalDigitAtCorrection,
    Expression<String>? calibrationVersionId,
    Expression<String>? actorAccountId,
    Expression<DateTime>? correctedAt,
    Expression<String>? reason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dipReadingId != null) 'dip_reading_id': dipReadingId,
      if (tankId != null) 'tank_id': tankId,
      if (revisionNumber != null) 'revision_number': revisionNumber,
      if (previousMeasurementTenthsMillimetre != null)
        'previous_measurement_tenths_millimetre':
            previousMeasurementTenthsMillimetre,
      if (previousCalculatedMilliLitres != null)
        'previous_calculated_milli_litres': previousCalculatedMilliLitres,
      if (replacementMeasurementTenthsMillimetre != null)
        'replacement_measurement_tenths_millimetre':
            replacementMeasurementTenthsMillimetre,
      if (replacementCalculatedMilliLitres != null)
        'replacement_calculated_milli_litres': replacementCalculatedMilliLitres,
      if (capacityAtCorrectionMilliLitres != null)
        'capacity_at_correction_milli_litres': capacityAtCorrectionMilliLitres,
      if (chartValueAtCorrectionMilliLitres != null)
        'chart_value_at_correction_milli_litres':
            chartValueAtCorrectionMilliLitres,
      if (perMillimetreAtCorrectionMilliLitres != null)
        'per_millimetre_at_correction_milli_litres':
            perMillimetreAtCorrectionMilliLitres,
      if (decimalDigitAtCorrection != null)
        'decimal_digit_at_correction': decimalDigitAtCorrection,
      if (calibrationVersionId != null)
        'calibration_version_id': calibrationVersionId,
      if (actorAccountId != null) 'actor_account_id': actorAccountId,
      if (correctedAt != null) 'corrected_at': correctedAt,
      if (reason != null) 'reason': reason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DipReadingCorrectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? dipReadingId,
    Value<String>? tankId,
    Value<int>? revisionNumber,
    Value<int>? previousMeasurementTenthsMillimetre,
    Value<int>? previousCalculatedMilliLitres,
    Value<int>? replacementMeasurementTenthsMillimetre,
    Value<int>? replacementCalculatedMilliLitres,
    Value<int>? capacityAtCorrectionMilliLitres,
    Value<int>? chartValueAtCorrectionMilliLitres,
    Value<int>? perMillimetreAtCorrectionMilliLitres,
    Value<int>? decimalDigitAtCorrection,
    Value<String>? calibrationVersionId,
    Value<String>? actorAccountId,
    Value<DateTime>? correctedAt,
    Value<String>? reason,
    Value<int>? rowid,
  }) {
    return DipReadingCorrectionsCompanion(
      id: id ?? this.id,
      dipReadingId: dipReadingId ?? this.dipReadingId,
      tankId: tankId ?? this.tankId,
      revisionNumber: revisionNumber ?? this.revisionNumber,
      previousMeasurementTenthsMillimetre:
          previousMeasurementTenthsMillimetre ??
          this.previousMeasurementTenthsMillimetre,
      previousCalculatedMilliLitres:
          previousCalculatedMilliLitres ?? this.previousCalculatedMilliLitres,
      replacementMeasurementTenthsMillimetre:
          replacementMeasurementTenthsMillimetre ??
          this.replacementMeasurementTenthsMillimetre,
      replacementCalculatedMilliLitres:
          replacementCalculatedMilliLitres ??
          this.replacementCalculatedMilliLitres,
      capacityAtCorrectionMilliLitres:
          capacityAtCorrectionMilliLitres ??
          this.capacityAtCorrectionMilliLitres,
      chartValueAtCorrectionMilliLitres:
          chartValueAtCorrectionMilliLitres ??
          this.chartValueAtCorrectionMilliLitres,
      perMillimetreAtCorrectionMilliLitres:
          perMillimetreAtCorrectionMilliLitres ??
          this.perMillimetreAtCorrectionMilliLitres,
      decimalDigitAtCorrection:
          decimalDigitAtCorrection ?? this.decimalDigitAtCorrection,
      calibrationVersionId: calibrationVersionId ?? this.calibrationVersionId,
      actorAccountId: actorAccountId ?? this.actorAccountId,
      correctedAt: correctedAt ?? this.correctedAt,
      reason: reason ?? this.reason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dipReadingId.present) {
      map['dip_reading_id'] = Variable<String>(dipReadingId.value);
    }
    if (tankId.present) {
      map['tank_id'] = Variable<String>(tankId.value);
    }
    if (revisionNumber.present) {
      map['revision_number'] = Variable<int>(revisionNumber.value);
    }
    if (previousMeasurementTenthsMillimetre.present) {
      map['previous_measurement_tenths_millimetre'] = Variable<int>(
        previousMeasurementTenthsMillimetre.value,
      );
    }
    if (previousCalculatedMilliLitres.present) {
      map['previous_calculated_milli_litres'] = Variable<int>(
        previousCalculatedMilliLitres.value,
      );
    }
    if (replacementMeasurementTenthsMillimetre.present) {
      map['replacement_measurement_tenths_millimetre'] = Variable<int>(
        replacementMeasurementTenthsMillimetre.value,
      );
    }
    if (replacementCalculatedMilliLitres.present) {
      map['replacement_calculated_milli_litres'] = Variable<int>(
        replacementCalculatedMilliLitres.value,
      );
    }
    if (capacityAtCorrectionMilliLitres.present) {
      map['capacity_at_correction_milli_litres'] = Variable<int>(
        capacityAtCorrectionMilliLitres.value,
      );
    }
    if (chartValueAtCorrectionMilliLitres.present) {
      map['chart_value_at_correction_milli_litres'] = Variable<int>(
        chartValueAtCorrectionMilliLitres.value,
      );
    }
    if (perMillimetreAtCorrectionMilliLitres.present) {
      map['per_millimetre_at_correction_milli_litres'] = Variable<int>(
        perMillimetreAtCorrectionMilliLitres.value,
      );
    }
    if (decimalDigitAtCorrection.present) {
      map['decimal_digit_at_correction'] = Variable<int>(
        decimalDigitAtCorrection.value,
      );
    }
    if (calibrationVersionId.present) {
      map['calibration_version_id'] = Variable<String>(
        calibrationVersionId.value,
      );
    }
    if (actorAccountId.present) {
      map['actor_account_id'] = Variable<String>(actorAccountId.value);
    }
    if (correctedAt.present) {
      map['corrected_at'] = Variable<DateTime>(correctedAt.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DipReadingCorrectionsCompanion(')
          ..write('id: $id, ')
          ..write('dipReadingId: $dipReadingId, ')
          ..write('tankId: $tankId, ')
          ..write('revisionNumber: $revisionNumber, ')
          ..write(
            'previousMeasurementTenthsMillimetre: $previousMeasurementTenthsMillimetre, ',
          )
          ..write(
            'previousCalculatedMilliLitres: $previousCalculatedMilliLitres, ',
          )
          ..write(
            'replacementMeasurementTenthsMillimetre: $replacementMeasurementTenthsMillimetre, ',
          )
          ..write(
            'replacementCalculatedMilliLitres: $replacementCalculatedMilliLitres, ',
          )
          ..write(
            'capacityAtCorrectionMilliLitres: $capacityAtCorrectionMilliLitres, ',
          )
          ..write(
            'chartValueAtCorrectionMilliLitres: $chartValueAtCorrectionMilliLitres, ',
          )
          ..write(
            'perMillimetreAtCorrectionMilliLitres: $perMillimetreAtCorrectionMilliLitres, ',
          )
          ..write('decimalDigitAtCorrection: $decimalDigitAtCorrection, ')
          ..write('calibrationVersionId: $calibrationVersionId, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('correctedAt: $correctedAt, ')
          ..write('reason: $reason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TankAuditEventsTable extends TankAuditEvents
    with TableInfo<$TankAuditEventsTable, TankAuditEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TankAuditEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tankIdMeta = const VerificationMeta('tankId');
  @override
  late final GeneratedColumn<String> tankId = GeneratedColumn<String>(
    'tank_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tanks (id)',
    ),
  );
  static const VerificationMeta _actorAccountIdMeta = const VerificationMeta(
    'actorAccountId',
  );
  @override
  late final GeneratedColumn<String> actorAccountId = GeneratedColumn<String>(
    'actor_account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (event_type IN (\'TANK_CREATED\', \'TANK_UPDATED\', \'TANK_DEACTIVATED\'))',
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tankId,
    actorAccountId,
    eventType,
    details,
    occurredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tank_audit_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<TankAuditEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tank_id')) {
      context.handle(
        _tankIdMeta,
        tankId.isAcceptableOrUnknown(data['tank_id']!, _tankIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tankIdMeta);
    }
    if (data.containsKey('actor_account_id')) {
      context.handle(
        _actorAccountIdMeta,
        actorAccountId.isAcceptableOrUnknown(
          data['actor_account_id']!,
          _actorAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actorAccountIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
      );
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TankAuditEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TankAuditEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_id'],
      )!,
      actorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_account_id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      ),
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
    );
  }

  @override
  $TankAuditEventsTable createAlias(String alias) {
    return $TankAuditEventsTable(attachedDatabase, alias);
  }
}

class TankAuditEvent extends DataClass implements Insertable<TankAuditEvent> {
  final String id;
  final String tankId;
  final String actorAccountId;
  final String eventType;
  final String? details;
  final DateTime occurredAt;
  const TankAuditEvent({
    required this.id,
    required this.tankId,
    required this.actorAccountId,
    required this.eventType,
    this.details,
    required this.occurredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tank_id'] = Variable<String>(tankId);
    map['actor_account_id'] = Variable<String>(actorAccountId);
    map['event_type'] = Variable<String>(eventType);
    if (!nullToAbsent || details != null) {
      map['details'] = Variable<String>(details);
    }
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    return map;
  }

  TankAuditEventsCompanion toCompanion(bool nullToAbsent) {
    return TankAuditEventsCompanion(
      id: Value(id),
      tankId: Value(tankId),
      actorAccountId: Value(actorAccountId),
      eventType: Value(eventType),
      details: details == null && nullToAbsent
          ? const Value.absent()
          : Value(details),
      occurredAt: Value(occurredAt),
    );
  }

  factory TankAuditEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TankAuditEvent(
      id: serializer.fromJson<String>(json['id']),
      tankId: serializer.fromJson<String>(json['tankId']),
      actorAccountId: serializer.fromJson<String>(json['actorAccountId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      details: serializer.fromJson<String?>(json['details']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tankId': serializer.toJson<String>(tankId),
      'actorAccountId': serializer.toJson<String>(actorAccountId),
      'eventType': serializer.toJson<String>(eventType),
      'details': serializer.toJson<String?>(details),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
    };
  }

  TankAuditEvent copyWith({
    String? id,
    String? tankId,
    String? actorAccountId,
    String? eventType,
    Value<String?> details = const Value.absent(),
    DateTime? occurredAt,
  }) => TankAuditEvent(
    id: id ?? this.id,
    tankId: tankId ?? this.tankId,
    actorAccountId: actorAccountId ?? this.actorAccountId,
    eventType: eventType ?? this.eventType,
    details: details.present ? details.value : this.details,
    occurredAt: occurredAt ?? this.occurredAt,
  );
  TankAuditEvent copyWithCompanion(TankAuditEventsCompanion data) {
    return TankAuditEvent(
      id: data.id.present ? data.id.value : this.id,
      tankId: data.tankId.present ? data.tankId.value : this.tankId,
      actorAccountId: data.actorAccountId.present
          ? data.actorAccountId.value
          : this.actorAccountId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      details: data.details.present ? data.details.value : this.details,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TankAuditEvent(')
          ..write('id: $id, ')
          ..write('tankId: $tankId, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('eventType: $eventType, ')
          ..write('details: $details, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, tankId, actorAccountId, eventType, details, occurredAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TankAuditEvent &&
          other.id == this.id &&
          other.tankId == this.tankId &&
          other.actorAccountId == this.actorAccountId &&
          other.eventType == this.eventType &&
          other.details == this.details &&
          other.occurredAt == this.occurredAt);
}

class TankAuditEventsCompanion extends UpdateCompanion<TankAuditEvent> {
  final Value<String> id;
  final Value<String> tankId;
  final Value<String> actorAccountId;
  final Value<String> eventType;
  final Value<String?> details;
  final Value<DateTime> occurredAt;
  final Value<int> rowid;
  const TankAuditEventsCompanion({
    this.id = const Value.absent(),
    this.tankId = const Value.absent(),
    this.actorAccountId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.details = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TankAuditEventsCompanion.insert({
    required String id,
    required String tankId,
    required String actorAccountId,
    required String eventType,
    this.details = const Value.absent(),
    required DateTime occurredAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tankId = Value(tankId),
       actorAccountId = Value(actorAccountId),
       eventType = Value(eventType),
       occurredAt = Value(occurredAt);
  static Insertable<TankAuditEvent> custom({
    Expression<String>? id,
    Expression<String>? tankId,
    Expression<String>? actorAccountId,
    Expression<String>? eventType,
    Expression<String>? details,
    Expression<DateTime>? occurredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tankId != null) 'tank_id': tankId,
      if (actorAccountId != null) 'actor_account_id': actorAccountId,
      if (eventType != null) 'event_type': eventType,
      if (details != null) 'details': details,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TankAuditEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? tankId,
    Value<String>? actorAccountId,
    Value<String>? eventType,
    Value<String?>? details,
    Value<DateTime>? occurredAt,
    Value<int>? rowid,
  }) {
    return TankAuditEventsCompanion(
      id: id ?? this.id,
      tankId: tankId ?? this.tankId,
      actorAccountId: actorAccountId ?? this.actorAccountId,
      eventType: eventType ?? this.eventType,
      details: details ?? this.details,
      occurredAt: occurredAt ?? this.occurredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tankId.present) {
      map['tank_id'] = Variable<String>(tankId.value);
    }
    if (actorAccountId.present) {
      map['actor_account_id'] = Variable<String>(actorAccountId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TankAuditEventsCompanion(')
          ..write('id: $id, ')
          ..write('tankId: $tankId, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('eventType: $eventType, ')
          ..write('details: $details, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NozzleProductMappingEventsTable extends NozzleProductMappingEvents
    with
        TableInfo<$NozzleProductMappingEventsTable, NozzleProductMappingEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NozzleProductMappingEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nozzleIdMeta = const VerificationMeta(
    'nozzleId',
  );
  @override
  late final GeneratedColumn<String> nozzleId = GeneratedColumn<String>(
    'nozzle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES nozzles (id)',
    ),
  );
  static const VerificationMeta _previousProductIdMeta = const VerificationMeta(
    'previousProductId',
  );
  @override
  late final GeneratedColumn<String> previousProductId =
      GeneratedColumn<String>(
        'previous_product_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES products (id)',
        ),
      );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id)',
    ),
  );
  static const VerificationMeta _actorAccountIdMeta = const VerificationMeta(
    'actorAccountId',
  );
  @override
  late final GeneratedColumn<String> actorAccountId = GeneratedColumn<String>(
    'actor_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actorRoleMeta = const VerificationMeta(
    'actorRole',
  );
  @override
  late final GeneratedColumn<String> actorRole = GeneratedColumn<String>(
    'actor_role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (actor_role IS NULL OR actor_role = \'OWNER\')',
  );
  static const VerificationMeta _eventSourceMeta = const VerificationMeta(
    'eventSource',
  );
  @override
  late final GeneratedColumn<String> eventSource = GeneratedColumn<String>(
    'event_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (event_source IN (\'SCHEMA_MIGRATION\', \'OWNER_INITIAL_CLASSIFICATION\', \'OWNER_CORRECTION\'))',
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nozzleId,
    previousProductId,
    productId,
    actorAccountId,
    reason,
    actorRole,
    eventSource,
    occurredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nozzle_product_mapping_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<NozzleProductMappingEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nozzle_id')) {
      context.handle(
        _nozzleIdMeta,
        nozzleId.isAcceptableOrUnknown(data['nozzle_id']!, _nozzleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_nozzleIdMeta);
    }
    if (data.containsKey('previous_product_id')) {
      context.handle(
        _previousProductIdMeta,
        previousProductId.isAcceptableOrUnknown(
          data['previous_product_id']!,
          _previousProductIdMeta,
        ),
      );
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('actor_account_id')) {
      context.handle(
        _actorAccountIdMeta,
        actorAccountId.isAcceptableOrUnknown(
          data['actor_account_id']!,
          _actorAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('actor_role')) {
      context.handle(
        _actorRoleMeta,
        actorRole.isAcceptableOrUnknown(data['actor_role']!, _actorRoleMeta),
      );
    }
    if (data.containsKey('event_source')) {
      context.handle(
        _eventSourceMeta,
        eventSource.isAcceptableOrUnknown(
          data['event_source']!,
          _eventSourceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_eventSourceMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NozzleProductMappingEvent map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NozzleProductMappingEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nozzleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nozzle_id'],
      )!,
      previousProductId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_product_id'],
      ),
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      )!,
      actorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_account_id'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      actorRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_role'],
      ),
      eventSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_source'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
    );
  }

  @override
  $NozzleProductMappingEventsTable createAlias(String alias) {
    return $NozzleProductMappingEventsTable(attachedDatabase, alias);
  }
}

class NozzleProductMappingEvent extends DataClass
    implements Insertable<NozzleProductMappingEvent> {
  final String id;
  final String nozzleId;
  final String? previousProductId;
  final String productId;
  final String? actorAccountId;
  final String? reason;
  final String? actorRole;
  final String eventSource;
  final DateTime occurredAt;
  const NozzleProductMappingEvent({
    required this.id,
    required this.nozzleId,
    this.previousProductId,
    required this.productId,
    this.actorAccountId,
    this.reason,
    this.actorRole,
    required this.eventSource,
    required this.occurredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nozzle_id'] = Variable<String>(nozzleId);
    if (!nullToAbsent || previousProductId != null) {
      map['previous_product_id'] = Variable<String>(previousProductId);
    }
    map['product_id'] = Variable<String>(productId);
    if (!nullToAbsent || actorAccountId != null) {
      map['actor_account_id'] = Variable<String>(actorAccountId);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || actorRole != null) {
      map['actor_role'] = Variable<String>(actorRole);
    }
    map['event_source'] = Variable<String>(eventSource);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    return map;
  }

  NozzleProductMappingEventsCompanion toCompanion(bool nullToAbsent) {
    return NozzleProductMappingEventsCompanion(
      id: Value(id),
      nozzleId: Value(nozzleId),
      previousProductId: previousProductId == null && nullToAbsent
          ? const Value.absent()
          : Value(previousProductId),
      productId: Value(productId),
      actorAccountId: actorAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(actorAccountId),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      actorRole: actorRole == null && nullToAbsent
          ? const Value.absent()
          : Value(actorRole),
      eventSource: Value(eventSource),
      occurredAt: Value(occurredAt),
    );
  }

  factory NozzleProductMappingEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NozzleProductMappingEvent(
      id: serializer.fromJson<String>(json['id']),
      nozzleId: serializer.fromJson<String>(json['nozzleId']),
      previousProductId: serializer.fromJson<String?>(
        json['previousProductId'],
      ),
      productId: serializer.fromJson<String>(json['productId']),
      actorAccountId: serializer.fromJson<String?>(json['actorAccountId']),
      reason: serializer.fromJson<String?>(json['reason']),
      actorRole: serializer.fromJson<String?>(json['actorRole']),
      eventSource: serializer.fromJson<String>(json['eventSource']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nozzleId': serializer.toJson<String>(nozzleId),
      'previousProductId': serializer.toJson<String?>(previousProductId),
      'productId': serializer.toJson<String>(productId),
      'actorAccountId': serializer.toJson<String?>(actorAccountId),
      'reason': serializer.toJson<String?>(reason),
      'actorRole': serializer.toJson<String?>(actorRole),
      'eventSource': serializer.toJson<String>(eventSource),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
    };
  }

  NozzleProductMappingEvent copyWith({
    String? id,
    String? nozzleId,
    Value<String?> previousProductId = const Value.absent(),
    String? productId,
    Value<String?> actorAccountId = const Value.absent(),
    Value<String?> reason = const Value.absent(),
    Value<String?> actorRole = const Value.absent(),
    String? eventSource,
    DateTime? occurredAt,
  }) => NozzleProductMappingEvent(
    id: id ?? this.id,
    nozzleId: nozzleId ?? this.nozzleId,
    previousProductId: previousProductId.present
        ? previousProductId.value
        : this.previousProductId,
    productId: productId ?? this.productId,
    actorAccountId: actorAccountId.present
        ? actorAccountId.value
        : this.actorAccountId,
    reason: reason.present ? reason.value : this.reason,
    actorRole: actorRole.present ? actorRole.value : this.actorRole,
    eventSource: eventSource ?? this.eventSource,
    occurredAt: occurredAt ?? this.occurredAt,
  );
  NozzleProductMappingEvent copyWithCompanion(
    NozzleProductMappingEventsCompanion data,
  ) {
    return NozzleProductMappingEvent(
      id: data.id.present ? data.id.value : this.id,
      nozzleId: data.nozzleId.present ? data.nozzleId.value : this.nozzleId,
      previousProductId: data.previousProductId.present
          ? data.previousProductId.value
          : this.previousProductId,
      productId: data.productId.present ? data.productId.value : this.productId,
      actorAccountId: data.actorAccountId.present
          ? data.actorAccountId.value
          : this.actorAccountId,
      reason: data.reason.present ? data.reason.value : this.reason,
      actorRole: data.actorRole.present ? data.actorRole.value : this.actorRole,
      eventSource: data.eventSource.present
          ? data.eventSource.value
          : this.eventSource,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NozzleProductMappingEvent(')
          ..write('id: $id, ')
          ..write('nozzleId: $nozzleId, ')
          ..write('previousProductId: $previousProductId, ')
          ..write('productId: $productId, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('reason: $reason, ')
          ..write('actorRole: $actorRole, ')
          ..write('eventSource: $eventSource, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nozzleId,
    previousProductId,
    productId,
    actorAccountId,
    reason,
    actorRole,
    eventSource,
    occurredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NozzleProductMappingEvent &&
          other.id == this.id &&
          other.nozzleId == this.nozzleId &&
          other.previousProductId == this.previousProductId &&
          other.productId == this.productId &&
          other.actorAccountId == this.actorAccountId &&
          other.reason == this.reason &&
          other.actorRole == this.actorRole &&
          other.eventSource == this.eventSource &&
          other.occurredAt == this.occurredAt);
}

class NozzleProductMappingEventsCompanion
    extends UpdateCompanion<NozzleProductMappingEvent> {
  final Value<String> id;
  final Value<String> nozzleId;
  final Value<String?> previousProductId;
  final Value<String> productId;
  final Value<String?> actorAccountId;
  final Value<String?> reason;
  final Value<String?> actorRole;
  final Value<String> eventSource;
  final Value<DateTime> occurredAt;
  final Value<int> rowid;
  const NozzleProductMappingEventsCompanion({
    this.id = const Value.absent(),
    this.nozzleId = const Value.absent(),
    this.previousProductId = const Value.absent(),
    this.productId = const Value.absent(),
    this.actorAccountId = const Value.absent(),
    this.reason = const Value.absent(),
    this.actorRole = const Value.absent(),
    this.eventSource = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NozzleProductMappingEventsCompanion.insert({
    required String id,
    required String nozzleId,
    this.previousProductId = const Value.absent(),
    required String productId,
    this.actorAccountId = const Value.absent(),
    this.reason = const Value.absent(),
    this.actorRole = const Value.absent(),
    required String eventSource,
    required DateTime occurredAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nozzleId = Value(nozzleId),
       productId = Value(productId),
       eventSource = Value(eventSource),
       occurredAt = Value(occurredAt);
  static Insertable<NozzleProductMappingEvent> custom({
    Expression<String>? id,
    Expression<String>? nozzleId,
    Expression<String>? previousProductId,
    Expression<String>? productId,
    Expression<String>? actorAccountId,
    Expression<String>? reason,
    Expression<String>? actorRole,
    Expression<String>? eventSource,
    Expression<DateTime>? occurredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nozzleId != null) 'nozzle_id': nozzleId,
      if (previousProductId != null) 'previous_product_id': previousProductId,
      if (productId != null) 'product_id': productId,
      if (actorAccountId != null) 'actor_account_id': actorAccountId,
      if (reason != null) 'reason': reason,
      if (actorRole != null) 'actor_role': actorRole,
      if (eventSource != null) 'event_source': eventSource,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NozzleProductMappingEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? nozzleId,
    Value<String?>? previousProductId,
    Value<String>? productId,
    Value<String?>? actorAccountId,
    Value<String?>? reason,
    Value<String?>? actorRole,
    Value<String>? eventSource,
    Value<DateTime>? occurredAt,
    Value<int>? rowid,
  }) {
    return NozzleProductMappingEventsCompanion(
      id: id ?? this.id,
      nozzleId: nozzleId ?? this.nozzleId,
      previousProductId: previousProductId ?? this.previousProductId,
      productId: productId ?? this.productId,
      actorAccountId: actorAccountId ?? this.actorAccountId,
      reason: reason ?? this.reason,
      actorRole: actorRole ?? this.actorRole,
      eventSource: eventSource ?? this.eventSource,
      occurredAt: occurredAt ?? this.occurredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nozzleId.present) {
      map['nozzle_id'] = Variable<String>(nozzleId.value);
    }
    if (previousProductId.present) {
      map['previous_product_id'] = Variable<String>(previousProductId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (actorAccountId.present) {
      map['actor_account_id'] = Variable<String>(actorAccountId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (actorRole.present) {
      map['actor_role'] = Variable<String>(actorRole.value);
    }
    if (eventSource.present) {
      map['event_source'] = Variable<String>(eventSource.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NozzleProductMappingEventsCompanion(')
          ..write('id: $id, ')
          ..write('nozzleId: $nozzleId, ')
          ..write('previousProductId: $previousProductId, ')
          ..write('productId: $productId, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('reason: $reason, ')
          ..write('actorRole: $actorRole, ')
          ..write('eventSource: $eventSource, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CalibrationEditAuditEventsTable extends CalibrationEditAuditEvents
    with
        TableInfo<$CalibrationEditAuditEventsTable, CalibrationEditAuditEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalibrationEditAuditEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tankIdMeta = const VerificationMeta('tankId');
  @override
  late final GeneratedColumn<String> tankId = GeneratedColumn<String>(
    'tank_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _calibrationVersionIdMeta =
      const VerificationMeta('calibrationVersionId');
  @override
  late final GeneratedColumn<String> calibrationVersionId =
      GeneratedColumn<String>(
        'calibration_version_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _fieldNameMeta = const VerificationMeta(
    'fieldName',
  );
  @override
  late final GeneratedColumn<String> fieldName = GeneratedColumn<String>(
    'field_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wholeMillimetreMeta = const VerificationMeta(
    'wholeMillimetre',
  );
  @override
  late final GeneratedColumn<int> wholeMillimetre = GeneratedColumn<int>(
    'whole_millimetre',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _previousValueMeta = const VerificationMeta(
    'previousValue',
  );
  @override
  late final GeneratedColumn<int> previousValue = GeneratedColumn<int>(
    'previous_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctedValueMeta = const VerificationMeta(
    'correctedValue',
  );
  @override
  late final GeneratedColumn<int> correctedValue = GeneratedColumn<int>(
    'corrected_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorAccountIdMeta = const VerificationMeta(
    'actorAccountId',
  );
  @override
  late final GeneratedColumn<String> actorAccountId = GeneratedColumn<String>(
    'actor_account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id)',
    ),
  );
  static const VerificationMeta _actorRoleMeta = const VerificationMeta(
    'actorRole',
  );
  @override
  late final GeneratedColumn<String> actorRole = GeneratedColumn<String>(
    'actor_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (actor_role IN (\'OWNER\', \'MANAGER\'))',
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tankId,
    calibrationVersionId,
    fieldName,
    wholeMillimetre,
    previousValue,
    correctedValue,
    actorAccountId,
    actorRole,
    occurredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calibration_edit_audit_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalibrationEditAuditEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tank_id')) {
      context.handle(
        _tankIdMeta,
        tankId.isAcceptableOrUnknown(data['tank_id']!, _tankIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tankIdMeta);
    }
    if (data.containsKey('calibration_version_id')) {
      context.handle(
        _calibrationVersionIdMeta,
        calibrationVersionId.isAcceptableOrUnknown(
          data['calibration_version_id']!,
          _calibrationVersionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calibrationVersionIdMeta);
    }
    if (data.containsKey('field_name')) {
      context.handle(
        _fieldNameMeta,
        fieldName.isAcceptableOrUnknown(data['field_name']!, _fieldNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldNameMeta);
    }
    if (data.containsKey('whole_millimetre')) {
      context.handle(
        _wholeMillimetreMeta,
        wholeMillimetre.isAcceptableOrUnknown(
          data['whole_millimetre']!,
          _wholeMillimetreMeta,
        ),
      );
    }
    if (data.containsKey('previous_value')) {
      context.handle(
        _previousValueMeta,
        previousValue.isAcceptableOrUnknown(
          data['previous_value']!,
          _previousValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_previousValueMeta);
    }
    if (data.containsKey('corrected_value')) {
      context.handle(
        _correctedValueMeta,
        correctedValue.isAcceptableOrUnknown(
          data['corrected_value']!,
          _correctedValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_correctedValueMeta);
    }
    if (data.containsKey('actor_account_id')) {
      context.handle(
        _actorAccountIdMeta,
        actorAccountId.isAcceptableOrUnknown(
          data['actor_account_id']!,
          _actorAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actorAccountIdMeta);
    }
    if (data.containsKey('actor_role')) {
      context.handle(
        _actorRoleMeta,
        actorRole.isAcceptableOrUnknown(data['actor_role']!, _actorRoleMeta),
      );
    } else if (isInserting) {
      context.missing(_actorRoleMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CalibrationEditAuditEvent map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalibrationEditAuditEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tankId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_id'],
      )!,
      calibrationVersionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}calibration_version_id'],
      )!,
      fieldName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_name'],
      )!,
      wholeMillimetre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}whole_millimetre'],
      ),
      previousValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}previous_value'],
      )!,
      correctedValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}corrected_value'],
      )!,
      actorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_account_id'],
      )!,
      actorRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_role'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
    );
  }

  @override
  $CalibrationEditAuditEventsTable createAlias(String alias) {
    return $CalibrationEditAuditEventsTable(attachedDatabase, alias);
  }
}

class CalibrationEditAuditEvent extends DataClass
    implements Insertable<CalibrationEditAuditEvent> {
  final String id;
  final String tankId;
  final String calibrationVersionId;
  final String fieldName;
  final int? wholeMillimetre;
  final int previousValue;
  final int correctedValue;
  final String actorAccountId;
  final String actorRole;
  final DateTime occurredAt;
  const CalibrationEditAuditEvent({
    required this.id,
    required this.tankId,
    required this.calibrationVersionId,
    required this.fieldName,
    this.wholeMillimetre,
    required this.previousValue,
    required this.correctedValue,
    required this.actorAccountId,
    required this.actorRole,
    required this.occurredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tank_id'] = Variable<String>(tankId);
    map['calibration_version_id'] = Variable<String>(calibrationVersionId);
    map['field_name'] = Variable<String>(fieldName);
    if (!nullToAbsent || wholeMillimetre != null) {
      map['whole_millimetre'] = Variable<int>(wholeMillimetre);
    }
    map['previous_value'] = Variable<int>(previousValue);
    map['corrected_value'] = Variable<int>(correctedValue);
    map['actor_account_id'] = Variable<String>(actorAccountId);
    map['actor_role'] = Variable<String>(actorRole);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    return map;
  }

  CalibrationEditAuditEventsCompanion toCompanion(bool nullToAbsent) {
    return CalibrationEditAuditEventsCompanion(
      id: Value(id),
      tankId: Value(tankId),
      calibrationVersionId: Value(calibrationVersionId),
      fieldName: Value(fieldName),
      wholeMillimetre: wholeMillimetre == null && nullToAbsent
          ? const Value.absent()
          : Value(wholeMillimetre),
      previousValue: Value(previousValue),
      correctedValue: Value(correctedValue),
      actorAccountId: Value(actorAccountId),
      actorRole: Value(actorRole),
      occurredAt: Value(occurredAt),
    );
  }

  factory CalibrationEditAuditEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalibrationEditAuditEvent(
      id: serializer.fromJson<String>(json['id']),
      tankId: serializer.fromJson<String>(json['tankId']),
      calibrationVersionId: serializer.fromJson<String>(
        json['calibrationVersionId'],
      ),
      fieldName: serializer.fromJson<String>(json['fieldName']),
      wholeMillimetre: serializer.fromJson<int?>(json['wholeMillimetre']),
      previousValue: serializer.fromJson<int>(json['previousValue']),
      correctedValue: serializer.fromJson<int>(json['correctedValue']),
      actorAccountId: serializer.fromJson<String>(json['actorAccountId']),
      actorRole: serializer.fromJson<String>(json['actorRole']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tankId': serializer.toJson<String>(tankId),
      'calibrationVersionId': serializer.toJson<String>(calibrationVersionId),
      'fieldName': serializer.toJson<String>(fieldName),
      'wholeMillimetre': serializer.toJson<int?>(wholeMillimetre),
      'previousValue': serializer.toJson<int>(previousValue),
      'correctedValue': serializer.toJson<int>(correctedValue),
      'actorAccountId': serializer.toJson<String>(actorAccountId),
      'actorRole': serializer.toJson<String>(actorRole),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
    };
  }

  CalibrationEditAuditEvent copyWith({
    String? id,
    String? tankId,
    String? calibrationVersionId,
    String? fieldName,
    Value<int?> wholeMillimetre = const Value.absent(),
    int? previousValue,
    int? correctedValue,
    String? actorAccountId,
    String? actorRole,
    DateTime? occurredAt,
  }) => CalibrationEditAuditEvent(
    id: id ?? this.id,
    tankId: tankId ?? this.tankId,
    calibrationVersionId: calibrationVersionId ?? this.calibrationVersionId,
    fieldName: fieldName ?? this.fieldName,
    wholeMillimetre: wholeMillimetre.present
        ? wholeMillimetre.value
        : this.wholeMillimetre,
    previousValue: previousValue ?? this.previousValue,
    correctedValue: correctedValue ?? this.correctedValue,
    actorAccountId: actorAccountId ?? this.actorAccountId,
    actorRole: actorRole ?? this.actorRole,
    occurredAt: occurredAt ?? this.occurredAt,
  );
  CalibrationEditAuditEvent copyWithCompanion(
    CalibrationEditAuditEventsCompanion data,
  ) {
    return CalibrationEditAuditEvent(
      id: data.id.present ? data.id.value : this.id,
      tankId: data.tankId.present ? data.tankId.value : this.tankId,
      calibrationVersionId: data.calibrationVersionId.present
          ? data.calibrationVersionId.value
          : this.calibrationVersionId,
      fieldName: data.fieldName.present ? data.fieldName.value : this.fieldName,
      wholeMillimetre: data.wholeMillimetre.present
          ? data.wholeMillimetre.value
          : this.wholeMillimetre,
      previousValue: data.previousValue.present
          ? data.previousValue.value
          : this.previousValue,
      correctedValue: data.correctedValue.present
          ? data.correctedValue.value
          : this.correctedValue,
      actorAccountId: data.actorAccountId.present
          ? data.actorAccountId.value
          : this.actorAccountId,
      actorRole: data.actorRole.present ? data.actorRole.value : this.actorRole,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalibrationEditAuditEvent(')
          ..write('id: $id, ')
          ..write('tankId: $tankId, ')
          ..write('calibrationVersionId: $calibrationVersionId, ')
          ..write('fieldName: $fieldName, ')
          ..write('wholeMillimetre: $wholeMillimetre, ')
          ..write('previousValue: $previousValue, ')
          ..write('correctedValue: $correctedValue, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('actorRole: $actorRole, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tankId,
    calibrationVersionId,
    fieldName,
    wholeMillimetre,
    previousValue,
    correctedValue,
    actorAccountId,
    actorRole,
    occurredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalibrationEditAuditEvent &&
          other.id == this.id &&
          other.tankId == this.tankId &&
          other.calibrationVersionId == this.calibrationVersionId &&
          other.fieldName == this.fieldName &&
          other.wholeMillimetre == this.wholeMillimetre &&
          other.previousValue == this.previousValue &&
          other.correctedValue == this.correctedValue &&
          other.actorAccountId == this.actorAccountId &&
          other.actorRole == this.actorRole &&
          other.occurredAt == this.occurredAt);
}

class CalibrationEditAuditEventsCompanion
    extends UpdateCompanion<CalibrationEditAuditEvent> {
  final Value<String> id;
  final Value<String> tankId;
  final Value<String> calibrationVersionId;
  final Value<String> fieldName;
  final Value<int?> wholeMillimetre;
  final Value<int> previousValue;
  final Value<int> correctedValue;
  final Value<String> actorAccountId;
  final Value<String> actorRole;
  final Value<DateTime> occurredAt;
  final Value<int> rowid;
  const CalibrationEditAuditEventsCompanion({
    this.id = const Value.absent(),
    this.tankId = const Value.absent(),
    this.calibrationVersionId = const Value.absent(),
    this.fieldName = const Value.absent(),
    this.wholeMillimetre = const Value.absent(),
    this.previousValue = const Value.absent(),
    this.correctedValue = const Value.absent(),
    this.actorAccountId = const Value.absent(),
    this.actorRole = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CalibrationEditAuditEventsCompanion.insert({
    required String id,
    required String tankId,
    required String calibrationVersionId,
    required String fieldName,
    this.wholeMillimetre = const Value.absent(),
    required int previousValue,
    required int correctedValue,
    required String actorAccountId,
    required String actorRole,
    required DateTime occurredAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tankId = Value(tankId),
       calibrationVersionId = Value(calibrationVersionId),
       fieldName = Value(fieldName),
       previousValue = Value(previousValue),
       correctedValue = Value(correctedValue),
       actorAccountId = Value(actorAccountId),
       actorRole = Value(actorRole),
       occurredAt = Value(occurredAt);
  static Insertable<CalibrationEditAuditEvent> custom({
    Expression<String>? id,
    Expression<String>? tankId,
    Expression<String>? calibrationVersionId,
    Expression<String>? fieldName,
    Expression<int>? wholeMillimetre,
    Expression<int>? previousValue,
    Expression<int>? correctedValue,
    Expression<String>? actorAccountId,
    Expression<String>? actorRole,
    Expression<DateTime>? occurredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tankId != null) 'tank_id': tankId,
      if (calibrationVersionId != null)
        'calibration_version_id': calibrationVersionId,
      if (fieldName != null) 'field_name': fieldName,
      if (wholeMillimetre != null) 'whole_millimetre': wholeMillimetre,
      if (previousValue != null) 'previous_value': previousValue,
      if (correctedValue != null) 'corrected_value': correctedValue,
      if (actorAccountId != null) 'actor_account_id': actorAccountId,
      if (actorRole != null) 'actor_role': actorRole,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CalibrationEditAuditEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? tankId,
    Value<String>? calibrationVersionId,
    Value<String>? fieldName,
    Value<int?>? wholeMillimetre,
    Value<int>? previousValue,
    Value<int>? correctedValue,
    Value<String>? actorAccountId,
    Value<String>? actorRole,
    Value<DateTime>? occurredAt,
    Value<int>? rowid,
  }) {
    return CalibrationEditAuditEventsCompanion(
      id: id ?? this.id,
      tankId: tankId ?? this.tankId,
      calibrationVersionId: calibrationVersionId ?? this.calibrationVersionId,
      fieldName: fieldName ?? this.fieldName,
      wholeMillimetre: wholeMillimetre ?? this.wholeMillimetre,
      previousValue: previousValue ?? this.previousValue,
      correctedValue: correctedValue ?? this.correctedValue,
      actorAccountId: actorAccountId ?? this.actorAccountId,
      actorRole: actorRole ?? this.actorRole,
      occurredAt: occurredAt ?? this.occurredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tankId.present) {
      map['tank_id'] = Variable<String>(tankId.value);
    }
    if (calibrationVersionId.present) {
      map['calibration_version_id'] = Variable<String>(
        calibrationVersionId.value,
      );
    }
    if (fieldName.present) {
      map['field_name'] = Variable<String>(fieldName.value);
    }
    if (wholeMillimetre.present) {
      map['whole_millimetre'] = Variable<int>(wholeMillimetre.value);
    }
    if (previousValue.present) {
      map['previous_value'] = Variable<int>(previousValue.value);
    }
    if (correctedValue.present) {
      map['corrected_value'] = Variable<int>(correctedValue.value);
    }
    if (actorAccountId.present) {
      map['actor_account_id'] = Variable<String>(actorAccountId.value);
    }
    if (actorRole.present) {
      map['actor_role'] = Variable<String>(actorRole.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalibrationEditAuditEventsCompanion(')
          ..write('id: $id, ')
          ..write('tankId: $tankId, ')
          ..write('calibrationVersionId: $calibrationVersionId, ')
          ..write('fieldName: $fieldName, ')
          ..write('wholeMillimetre: $wholeMillimetre, ')
          ..write('previousValue: $previousValue, ')
          ..write('correctedValue: $correctedValue, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('actorRole: $actorRole, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShiftOperatorMappingEventsTable extends ShiftOperatorMappingEvents
    with
        TableInfo<$ShiftOperatorMappingEventsTable, ShiftOperatorMappingEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShiftOperatorMappingEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shiftIdMeta = const VerificationMeta(
    'shiftId',
  );
  @override
  late final GeneratedColumn<String> shiftId = GeneratedColumn<String>(
    'shift_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES shifts (id)',
    ),
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES outlets (id)',
    ),
  );
  static const VerificationMeta _previousOperatorAccountIdMeta =
      const VerificationMeta('previousOperatorAccountId');
  @override
  late final GeneratedColumn<String> previousOperatorAccountId =
      GeneratedColumn<String>(
        'previous_operator_account_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _operatorAccountIdMeta = const VerificationMeta(
    'operatorAccountId',
  );
  @override
  late final GeneratedColumn<String> operatorAccountId =
      GeneratedColumn<String>(
        'operator_account_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _actorAccountIdMeta = const VerificationMeta(
    'actorAccountId',
  );
  @override
  late final GeneratedColumn<String> actorAccountId = GeneratedColumn<String>(
    'actor_account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorRoleMeta = const VerificationMeta(
    'actorRole',
  );
  @override
  late final GeneratedColumn<String> actorRole = GeneratedColumn<String>(
    'actor_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (actor_role IN (\'owner\', \'manager\'))',
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(trim(reason)) > 0)',
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    shiftId,
    outletId,
    previousOperatorAccountId,
    operatorAccountId,
    actorAccountId,
    actorRole,
    reason,
    occurredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shift_operator_mapping_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShiftOperatorMappingEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('shift_id')) {
      context.handle(
        _shiftIdMeta,
        shiftId.isAcceptableOrUnknown(data['shift_id']!, _shiftIdMeta),
      );
    } else if (isInserting) {
      context.missing(_shiftIdMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('previous_operator_account_id')) {
      context.handle(
        _previousOperatorAccountIdMeta,
        previousOperatorAccountId.isAcceptableOrUnknown(
          data['previous_operator_account_id']!,
          _previousOperatorAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('operator_account_id')) {
      context.handle(
        _operatorAccountIdMeta,
        operatorAccountId.isAcceptableOrUnknown(
          data['operator_account_id']!,
          _operatorAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operatorAccountIdMeta);
    }
    if (data.containsKey('actor_account_id')) {
      context.handle(
        _actorAccountIdMeta,
        actorAccountId.isAcceptableOrUnknown(
          data['actor_account_id']!,
          _actorAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actorAccountIdMeta);
    }
    if (data.containsKey('actor_role')) {
      context.handle(
        _actorRoleMeta,
        actorRole.isAcceptableOrUnknown(data['actor_role']!, _actorRoleMeta),
      );
    } else if (isInserting) {
      context.missing(_actorRoleMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShiftOperatorMappingEvent map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShiftOperatorMappingEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      shiftId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shift_id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      previousOperatorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_operator_account_id'],
      ),
      operatorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operator_account_id'],
      )!,
      actorAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_account_id'],
      )!,
      actorRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_role'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
    );
  }

  @override
  $ShiftOperatorMappingEventsTable createAlias(String alias) {
    return $ShiftOperatorMappingEventsTable(attachedDatabase, alias);
  }
}

class ShiftOperatorMappingEvent extends DataClass
    implements Insertable<ShiftOperatorMappingEvent> {
  final String id;
  final String shiftId;
  final String outletId;
  final String? previousOperatorAccountId;
  final String operatorAccountId;
  final String actorAccountId;
  final String actorRole;
  final String reason;
  final DateTime occurredAt;
  const ShiftOperatorMappingEvent({
    required this.id,
    required this.shiftId,
    required this.outletId,
    this.previousOperatorAccountId,
    required this.operatorAccountId,
    required this.actorAccountId,
    required this.actorRole,
    required this.reason,
    required this.occurredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['shift_id'] = Variable<String>(shiftId);
    map['outlet_id'] = Variable<String>(outletId);
    if (!nullToAbsent || previousOperatorAccountId != null) {
      map['previous_operator_account_id'] = Variable<String>(
        previousOperatorAccountId,
      );
    }
    map['operator_account_id'] = Variable<String>(operatorAccountId);
    map['actor_account_id'] = Variable<String>(actorAccountId);
    map['actor_role'] = Variable<String>(actorRole);
    map['reason'] = Variable<String>(reason);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    return map;
  }

  ShiftOperatorMappingEventsCompanion toCompanion(bool nullToAbsent) {
    return ShiftOperatorMappingEventsCompanion(
      id: Value(id),
      shiftId: Value(shiftId),
      outletId: Value(outletId),
      previousOperatorAccountId:
          previousOperatorAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(previousOperatorAccountId),
      operatorAccountId: Value(operatorAccountId),
      actorAccountId: Value(actorAccountId),
      actorRole: Value(actorRole),
      reason: Value(reason),
      occurredAt: Value(occurredAt),
    );
  }

  factory ShiftOperatorMappingEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShiftOperatorMappingEvent(
      id: serializer.fromJson<String>(json['id']),
      shiftId: serializer.fromJson<String>(json['shiftId']),
      outletId: serializer.fromJson<String>(json['outletId']),
      previousOperatorAccountId: serializer.fromJson<String?>(
        json['previousOperatorAccountId'],
      ),
      operatorAccountId: serializer.fromJson<String>(json['operatorAccountId']),
      actorAccountId: serializer.fromJson<String>(json['actorAccountId']),
      actorRole: serializer.fromJson<String>(json['actorRole']),
      reason: serializer.fromJson<String>(json['reason']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'shiftId': serializer.toJson<String>(shiftId),
      'outletId': serializer.toJson<String>(outletId),
      'previousOperatorAccountId': serializer.toJson<String?>(
        previousOperatorAccountId,
      ),
      'operatorAccountId': serializer.toJson<String>(operatorAccountId),
      'actorAccountId': serializer.toJson<String>(actorAccountId),
      'actorRole': serializer.toJson<String>(actorRole),
      'reason': serializer.toJson<String>(reason),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
    };
  }

  ShiftOperatorMappingEvent copyWith({
    String? id,
    String? shiftId,
    String? outletId,
    Value<String?> previousOperatorAccountId = const Value.absent(),
    String? operatorAccountId,
    String? actorAccountId,
    String? actorRole,
    String? reason,
    DateTime? occurredAt,
  }) => ShiftOperatorMappingEvent(
    id: id ?? this.id,
    shiftId: shiftId ?? this.shiftId,
    outletId: outletId ?? this.outletId,
    previousOperatorAccountId: previousOperatorAccountId.present
        ? previousOperatorAccountId.value
        : this.previousOperatorAccountId,
    operatorAccountId: operatorAccountId ?? this.operatorAccountId,
    actorAccountId: actorAccountId ?? this.actorAccountId,
    actorRole: actorRole ?? this.actorRole,
    reason: reason ?? this.reason,
    occurredAt: occurredAt ?? this.occurredAt,
  );
  ShiftOperatorMappingEvent copyWithCompanion(
    ShiftOperatorMappingEventsCompanion data,
  ) {
    return ShiftOperatorMappingEvent(
      id: data.id.present ? data.id.value : this.id,
      shiftId: data.shiftId.present ? data.shiftId.value : this.shiftId,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      previousOperatorAccountId: data.previousOperatorAccountId.present
          ? data.previousOperatorAccountId.value
          : this.previousOperatorAccountId,
      operatorAccountId: data.operatorAccountId.present
          ? data.operatorAccountId.value
          : this.operatorAccountId,
      actorAccountId: data.actorAccountId.present
          ? data.actorAccountId.value
          : this.actorAccountId,
      actorRole: data.actorRole.present ? data.actorRole.value : this.actorRole,
      reason: data.reason.present ? data.reason.value : this.reason,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShiftOperatorMappingEvent(')
          ..write('id: $id, ')
          ..write('shiftId: $shiftId, ')
          ..write('outletId: $outletId, ')
          ..write('previousOperatorAccountId: $previousOperatorAccountId, ')
          ..write('operatorAccountId: $operatorAccountId, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('actorRole: $actorRole, ')
          ..write('reason: $reason, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    shiftId,
    outletId,
    previousOperatorAccountId,
    operatorAccountId,
    actorAccountId,
    actorRole,
    reason,
    occurredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShiftOperatorMappingEvent &&
          other.id == this.id &&
          other.shiftId == this.shiftId &&
          other.outletId == this.outletId &&
          other.previousOperatorAccountId == this.previousOperatorAccountId &&
          other.operatorAccountId == this.operatorAccountId &&
          other.actorAccountId == this.actorAccountId &&
          other.actorRole == this.actorRole &&
          other.reason == this.reason &&
          other.occurredAt == this.occurredAt);
}

class ShiftOperatorMappingEventsCompanion
    extends UpdateCompanion<ShiftOperatorMappingEvent> {
  final Value<String> id;
  final Value<String> shiftId;
  final Value<String> outletId;
  final Value<String?> previousOperatorAccountId;
  final Value<String> operatorAccountId;
  final Value<String> actorAccountId;
  final Value<String> actorRole;
  final Value<String> reason;
  final Value<DateTime> occurredAt;
  final Value<int> rowid;
  const ShiftOperatorMappingEventsCompanion({
    this.id = const Value.absent(),
    this.shiftId = const Value.absent(),
    this.outletId = const Value.absent(),
    this.previousOperatorAccountId = const Value.absent(),
    this.operatorAccountId = const Value.absent(),
    this.actorAccountId = const Value.absent(),
    this.actorRole = const Value.absent(),
    this.reason = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShiftOperatorMappingEventsCompanion.insert({
    required String id,
    required String shiftId,
    required String outletId,
    this.previousOperatorAccountId = const Value.absent(),
    required String operatorAccountId,
    required String actorAccountId,
    required String actorRole,
    required String reason,
    required DateTime occurredAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       shiftId = Value(shiftId),
       outletId = Value(outletId),
       operatorAccountId = Value(operatorAccountId),
       actorAccountId = Value(actorAccountId),
       actorRole = Value(actorRole),
       reason = Value(reason),
       occurredAt = Value(occurredAt);
  static Insertable<ShiftOperatorMappingEvent> custom({
    Expression<String>? id,
    Expression<String>? shiftId,
    Expression<String>? outletId,
    Expression<String>? previousOperatorAccountId,
    Expression<String>? operatorAccountId,
    Expression<String>? actorAccountId,
    Expression<String>? actorRole,
    Expression<String>? reason,
    Expression<DateTime>? occurredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shiftId != null) 'shift_id': shiftId,
      if (outletId != null) 'outlet_id': outletId,
      if (previousOperatorAccountId != null)
        'previous_operator_account_id': previousOperatorAccountId,
      if (operatorAccountId != null) 'operator_account_id': operatorAccountId,
      if (actorAccountId != null) 'actor_account_id': actorAccountId,
      if (actorRole != null) 'actor_role': actorRole,
      if (reason != null) 'reason': reason,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShiftOperatorMappingEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? shiftId,
    Value<String>? outletId,
    Value<String?>? previousOperatorAccountId,
    Value<String>? operatorAccountId,
    Value<String>? actorAccountId,
    Value<String>? actorRole,
    Value<String>? reason,
    Value<DateTime>? occurredAt,
    Value<int>? rowid,
  }) {
    return ShiftOperatorMappingEventsCompanion(
      id: id ?? this.id,
      shiftId: shiftId ?? this.shiftId,
      outletId: outletId ?? this.outletId,
      previousOperatorAccountId:
          previousOperatorAccountId ?? this.previousOperatorAccountId,
      operatorAccountId: operatorAccountId ?? this.operatorAccountId,
      actorAccountId: actorAccountId ?? this.actorAccountId,
      actorRole: actorRole ?? this.actorRole,
      reason: reason ?? this.reason,
      occurredAt: occurredAt ?? this.occurredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (shiftId.present) {
      map['shift_id'] = Variable<String>(shiftId.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (previousOperatorAccountId.present) {
      map['previous_operator_account_id'] = Variable<String>(
        previousOperatorAccountId.value,
      );
    }
    if (operatorAccountId.present) {
      map['operator_account_id'] = Variable<String>(operatorAccountId.value);
    }
    if (actorAccountId.present) {
      map['actor_account_id'] = Variable<String>(actorAccountId.value);
    }
    if (actorRole.present) {
      map['actor_role'] = Variable<String>(actorRole.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShiftOperatorMappingEventsCompanion(')
          ..write('id: $id, ')
          ..write('shiftId: $shiftId, ')
          ..write('outletId: $outletId, ')
          ..write('previousOperatorAccountId: $previousOperatorAccountId, ')
          ..write('operatorAccountId: $operatorAccountId, ')
          ..write('actorAccountId: $actorAccountId, ')
          ..write('actorRole: $actorRole, ')
          ..write('reason: $reason, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $OutletsTable outlets = $OutletsTable(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $PumpsTable pumps = $PumpsTable(this);
  late final $PumpFacesTable pumpFaces = $PumpFacesTable(this);
  late final $NozzlesTable nozzles = $NozzlesTable(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $ShiftsTable shifts = $ShiftsTable(this);
  late final $ShiftNozzleAssignmentsTable shiftNozzleAssignments =
      $ShiftNozzleAssignmentsTable(this);
  late final $NozzleReadingsTable nozzleReadings = $NozzleReadingsTable(this);
  late final $AccountAuditEventsTable accountAuditEvents =
      $AccountAuditEventsTable(this);
  late final $ProductPricesTable productPrices = $ProductPricesTable(this);
  late final $TanksTable tanks = $TanksTable(this);
  late final $CalibrationVersionsTable calibrationVersions =
      $CalibrationVersionsTable(this);
  late final $CalibrationPointsTable calibrationPoints =
      $CalibrationPointsTable(this);
  late final $CurrentTankCalibrationsTable currentTankCalibrations =
      $CurrentTankCalibrationsTable(this);
  late final $DipReadingsTable dipReadings = $DipReadingsTable(this);
  late final $DipReadingCorrectionsTable dipReadingCorrections =
      $DipReadingCorrectionsTable(this);
  late final $TankAuditEventsTable tankAuditEvents = $TankAuditEventsTable(
    this,
  );
  late final $NozzleProductMappingEventsTable nozzleProductMappingEvents =
      $NozzleProductMappingEventsTable(this);
  late final $CalibrationEditAuditEventsTable calibrationEditAuditEvents =
      $CalibrationEditAuditEventsTable(this);
  late final $ShiftOperatorMappingEventsTable shiftOperatorMappingEvents =
      $ShiftOperatorMappingEventsTable(this);
  late final Index nozzlesProductLookupIdx = Index(
    'nozzles_product_lookup_idx',
    'CREATE INDEX nozzles_product_lookup_idx ON nozzles (outlet_id, product_id)',
  );
  late final Index productPricesHistoryIdx = Index(
    'product_prices_history_idx',
    'CREATE INDEX product_prices_history_idx ON product_prices (outlet_id, product_id, effective_at)',
  );
  late final Index calibrationsTankHistoryIdx = Index(
    'calibrations_tank_history_idx',
    'CREATE INDEX calibrations_tank_history_idx ON calibration_versions (tank_id, version_number)',
  );
  late final Index dipReadingsTankHistoryIdx = Index(
    'dip_readings_tank_history_idx',
    'CREATE INDEX dip_readings_tank_history_idx ON dip_readings (tank_id, recorded_at)',
  );
  late final Index dipCorrectionsHistoryIdx = Index(
    'dip_corrections_history_idx',
    'CREATE INDEX dip_corrections_history_idx ON dip_reading_corrections (dip_reading_id, revision_number)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    outlets,
    products,
    pumps,
    pumpFaces,
    nozzles,
    accounts,
    shifts,
    shiftNozzleAssignments,
    nozzleReadings,
    accountAuditEvents,
    productPrices,
    tanks,
    calibrationVersions,
    calibrationPoints,
    currentTankCalibrations,
    dipReadings,
    dipReadingCorrections,
    tankAuditEvents,
    nozzleProductMappingEvents,
    calibrationEditAuditEvents,
    shiftOperatorMappingEvents,
    nozzlesProductLookupIdx,
    productPricesHistoryIdx,
    calibrationsTankHistoryIdx,
    dipReadingsTankHistoryIdx,
    dipCorrectionsHistoryIdx,
  ];
}

typedef $$OutletsTableCreateCompanionBuilder = OutletsCompanion Function({
  required String id,
  required String ownerName,
  required String name,
  required String dealerCode,
  required String oilCompany,
  required String address,
  required String city,
  required String state,
  required String pinCode,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$OutletsTableUpdateCompanionBuilder = OutletsCompanion Function({
  Value<String> id,
  Value<String> ownerName,
  Value<String> name,
  Value<String> dealerCode,
  Value<String> oilCompany,
  Value<String> address,
  Value<String> city,
  Value<String> state,
  Value<String> pinCode,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$OutletsTableReferences
    extends BaseReferences<_$AppDatabase, $OutletsTable, Outlet> {
  $$OutletsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PumpsTable, List<Pump>> _pumpsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.pumps,
    aliasName: 'outlets__id__pumps__outlet_id',
  );

  $$PumpsTableProcessedTableManager get pumpsRefs {
    final manager = $$PumpsTableTableManager(
      $_db,
      $_db.pumps,
    ).filter((f) => f.outletId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pumpsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NozzlesTable, List<Nozzle>> _nozzlesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.nozzles,
    aliasName: 'outlets__id__nozzles__outlet_id',
  );

  $$NozzlesTableProcessedTableManager get nozzlesRefs {
    final manager = $$NozzlesTableTableManager(
      $_db,
      $_db.nozzles,
    ).filter((f) => f.outletId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_nozzlesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AccountsTable, List<Account>> _accountsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.accounts,
    aliasName: 'outlets__id__accounts__outlet_id',
  );

  $$AccountsTableProcessedTableManager get accountsRefs {
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.outletId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_accountsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ShiftsTable, List<Shift>> _shiftsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.shifts,
    aliasName: 'outlets__id__shifts__outlet_id',
  );

  $$ShiftsTableProcessedTableManager get shiftsRefs {
    final manager = $$ShiftsTableTableManager(
      $_db,
      $_db.shifts,
    ).filter((f) => f.outletId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_shiftsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NozzleReadingsTable, List<NozzleReading>>
  _nozzleReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.nozzleReadings,
    aliasName: 'outlets__id__nozzle_readings__outlet_id',
  );

  $$NozzleReadingsTableProcessedTableManager get nozzleReadingsRefs {
    final manager = $$NozzleReadingsTableTableManager(
      $_db,
      $_db.nozzleReadings,
    ).filter((f) => f.outletId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_nozzleReadingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProductPricesTable, List<ProductPrice>>
  _productPricesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.productPrices,
    aliasName: 'outlets__id__product_prices__outlet_id',
  );

  $$ProductPricesTableProcessedTableManager get productPricesRefs {
    final manager = $$ProductPricesTableTableManager(
      $_db,
      $_db.productPrices,
    ).filter((f) => f.outletId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_productPricesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TanksTable, List<Tank>> _tanksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.tanks,
    aliasName: 'outlets__id__tanks__outlet_id',
  );

  $$TanksTableProcessedTableManager get tanksRefs {
    final manager = $$TanksTableTableManager(
      $_db,
      $_db.tanks,
    ).filter((f) => f.outletId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_tanksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ShiftOperatorMappingEventsTable,
    List<ShiftOperatorMappingEvent>
  >
  _shiftOperatorMappingEventsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.shiftOperatorMappingEvents,
        aliasName: 'outlets__id__shift_operator_mapping_events__outlet_id',
      );

  $$ShiftOperatorMappingEventsTableProcessedTableManager
  get shiftOperatorMappingEventsRefs {
    final manager = $$ShiftOperatorMappingEventsTableTableManager(
      $_db,
      $_db.shiftOperatorMappingEvents,
    ).filter((f) => f.outletId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _shiftOperatorMappingEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OutletsTableFilterComposer
    extends Composer<_$AppDatabase, $OutletsTable> {
  $$OutletsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dealerCode => $composableBuilder(
    column: $table.dealerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oilCompany => $composableBuilder(
    column: $table.oilCompany,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinCode => $composableBuilder(
    column: $table.pinCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> pumpsRefs(
    Expression<bool> Function($$PumpsTableFilterComposer f) f,
  ) {
    final $$PumpsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pumps,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpsTableFilterComposer(
            $db: $db,
            $table: $db.pumps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> nozzlesRefs(
    Expression<bool> Function($$NozzlesTableFilterComposer f) f,
  ) {
    final $$NozzlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableFilterComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> accountsRefs(
    Expression<bool> Function($$AccountsTableFilterComposer f) f,
  ) {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> shiftsRefs(
    Expression<bool> Function($$ShiftsTableFilterComposer f) f,
  ) {
    final $$ShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableFilterComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> nozzleReadingsRefs(
    Expression<bool> Function($$NozzleReadingsTableFilterComposer f) f,
  ) {
    final $$NozzleReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzleReadings,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzleReadingsTableFilterComposer(
            $db: $db,
            $table: $db.nozzleReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> productPricesRefs(
    Expression<bool> Function($$ProductPricesTableFilterComposer f) f,
  ) {
    final $$ProductPricesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productPrices,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductPricesTableFilterComposer(
            $db: $db,
            $table: $db.productPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tanksRefs(
    Expression<bool> Function($$TanksTableFilterComposer f) f,
  ) {
    final $$TanksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableFilterComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> shiftOperatorMappingEventsRefs(
    Expression<bool> Function($$ShiftOperatorMappingEventsTableFilterComposer f)
    f,
  ) {
    final $$ShiftOperatorMappingEventsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shiftOperatorMappingEvents,
          getReferencedColumn: (t) => t.outletId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShiftOperatorMappingEventsTableFilterComposer(
                $db: $db,
                $table: $db.shiftOperatorMappingEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$OutletsTableOrderingComposer
    extends Composer<_$AppDatabase, $OutletsTable> {
  $$OutletsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dealerCode => $composableBuilder(
    column: $table.dealerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oilCompany => $composableBuilder(
    column: $table.oilCompany,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinCode => $composableBuilder(
    column: $table.pinCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutletsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutletsTable> {
  $$OutletsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get dealerCode => $composableBuilder(
    column: $table.dealerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get oilCompany => $composableBuilder(
    column: $table.oilCompany,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get pinCode =>
      $composableBuilder(column: $table.pinCode, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> pumpsRefs<T extends Object>(
    Expression<T> Function($$PumpsTableAnnotationComposer a) f,
  ) {
    final $$PumpsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pumps,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpsTableAnnotationComposer(
            $db: $db,
            $table: $db.pumps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> nozzlesRefs<T extends Object>(
    Expression<T> Function($$NozzlesTableAnnotationComposer a) f,
  ) {
    final $$NozzlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> accountsRefs<T extends Object>(
    Expression<T> Function($$AccountsTableAnnotationComposer a) f,
  ) {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> shiftsRefs<T extends Object>(
    Expression<T> Function($$ShiftsTableAnnotationComposer a) f,
  ) {
    final $$ShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> nozzleReadingsRefs<T extends Object>(
    Expression<T> Function($$NozzleReadingsTableAnnotationComposer a) f,
  ) {
    final $$NozzleReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzleReadings,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzleReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzleReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> productPricesRefs<T extends Object>(
    Expression<T> Function($$ProductPricesTableAnnotationComposer a) f,
  ) {
    final $$ProductPricesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productPrices,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductPricesTableAnnotationComposer(
            $db: $db,
            $table: $db.productPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tanksRefs<T extends Object>(
    Expression<T> Function($$TanksTableAnnotationComposer a) f,
  ) {
    final $$TanksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.outletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableAnnotationComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> shiftOperatorMappingEventsRefs<T extends Object>(
    Expression<T> Function(
      $$ShiftOperatorMappingEventsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ShiftOperatorMappingEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shiftOperatorMappingEvents,
          getReferencedColumn: (t) => t.outletId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShiftOperatorMappingEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.shiftOperatorMappingEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$OutletsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutletsTable,
          Outlet,
          $$OutletsTableFilterComposer,
          $$OutletsTableOrderingComposer,
          $$OutletsTableAnnotationComposer,
          $$OutletsTableCreateCompanionBuilder,
          $$OutletsTableUpdateCompanionBuilder,
          (Outlet, $$OutletsTableReferences),
          Outlet,
          PrefetchHooks Function({
            bool pumpsRefs,
            bool nozzlesRefs,
            bool accountsRefs,
            bool shiftsRefs,
            bool nozzleReadingsRefs,
            bool productPricesRefs,
            bool tanksRefs,
            bool shiftOperatorMappingEventsRefs,
          })
        > {
  $$OutletsTableTableManager(_$AppDatabase db, $OutletsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutletsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutletsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutletsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> dealerCode = const Value.absent(),
                Value<String> oilCompany = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> pinCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutletsCompanion(
                id: id,
                ownerName: ownerName,
                name: name,
                dealerCode: dealerCode,
                oilCompany: oilCompany,
                address: address,
                city: city,
                state: state,
                pinCode: pinCode,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String ownerName,
                required String name,
                required String dealerCode,
                required String oilCompany,
                required String address,
                required String city,
                required String state,
                required String pinCode,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => OutletsCompanion.insert(
                id: id,
                ownerName: ownerName,
                name: name,
                dealerCode: dealerCode,
                oilCompany: oilCompany,
                address: address,
                city: city,
                state: state,
                pinCode: pinCode,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OutletsTable, Outlet>(table),
                  $$OutletsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                pumpsRefs = false,
                nozzlesRefs = false,
                accountsRefs = false,
                shiftsRefs = false,
                nozzleReadingsRefs = false,
                productPricesRefs = false,
                tanksRefs = false,
                shiftOperatorMappingEventsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (pumpsRefs) db.pumps,
                    if (nozzlesRefs) db.nozzles,
                    if (accountsRefs) db.accounts,
                    if (shiftsRefs) db.shifts,
                    if (nozzleReadingsRefs) db.nozzleReadings,
                    if (productPricesRefs) db.productPrices,
                    if (tanksRefs) db.tanks,
                    if (shiftOperatorMappingEventsRefs)
                      db.shiftOperatorMappingEvents,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (pumpsRefs)
                        await $_getPrefetchedDataByColumns<
                          Outlet,
                          $OutletsTable,
                          Pump,
                          $PumpsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OutletsTableReferences
                              ._pumpsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OutletsTableReferences(db, table, p0).pumpsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'outlet_id',
                          typedResults: items,
                        ),
                      if (nozzlesRefs)
                        await $_getPrefetchedDataByColumns<
                          Outlet,
                          $OutletsTable,
                          Nozzle,
                          $NozzlesTable
                        >(
                          currentTable: table,
                          referencedTable: $$OutletsTableReferences
                              ._nozzlesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OutletsTableReferences(
                                db,
                                table,
                                p0,
                              ).nozzlesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'outlet_id',
                          typedResults: items,
                        ),
                      if (accountsRefs)
                        await $_getPrefetchedDataByColumns<
                          Outlet,
                          $OutletsTable,
                          Account,
                          $AccountsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OutletsTableReferences
                              ._accountsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OutletsTableReferences(
                                db,
                                table,
                                p0,
                              ).accountsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'outlet_id',
                          typedResults: items,
                        ),
                      if (shiftsRefs)
                        await $_getPrefetchedDataByColumns<
                          Outlet,
                          $OutletsTable,
                          Shift,
                          $ShiftsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OutletsTableReferences
                              ._shiftsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OutletsTableReferences(
                                db,
                                table,
                                p0,
                              ).shiftsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'outlet_id',
                          typedResults: items,
                        ),
                      if (nozzleReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Outlet,
                          $OutletsTable,
                          NozzleReading,
                          $NozzleReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OutletsTableReferences
                              ._nozzleReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OutletsTableReferences(
                                db,
                                table,
                                p0,
                              ).nozzleReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'outlet_id',
                          typedResults: items,
                        ),
                      if (productPricesRefs)
                        await $_getPrefetchedDataByColumns<
                          Outlet,
                          $OutletsTable,
                          ProductPrice,
                          $ProductPricesTable
                        >(
                          currentTable: table,
                          referencedTable: $$OutletsTableReferences
                              ._productPricesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OutletsTableReferences(
                                db,
                                table,
                                p0,
                              ).productPricesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'outlet_id',
                          typedResults: items,
                        ),
                      if (tanksRefs)
                        await $_getPrefetchedDataByColumns<
                          Outlet,
                          $OutletsTable,
                          Tank,
                          $TanksTable
                        >(
                          currentTable: table,
                          referencedTable: $$OutletsTableReferences
                              ._tanksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OutletsTableReferences(db, table, p0).tanksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'outlet_id',
                          typedResults: items,
                        ),
                      if (shiftOperatorMappingEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          Outlet,
                          $OutletsTable,
                          ShiftOperatorMappingEvent,
                          $ShiftOperatorMappingEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OutletsTableReferences
                              ._shiftOperatorMappingEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OutletsTableReferences(
                                db,
                                table,
                                p0,
                              ).shiftOperatorMappingEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'outlet_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OutletsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutletsTable,
      Outlet,
      $$OutletsTableFilterComposer,
      $$OutletsTableOrderingComposer,
      $$OutletsTableAnnotationComposer,
      $$OutletsTableCreateCompanionBuilder,
      $$OutletsTableUpdateCompanionBuilder,
      (Outlet, $$OutletsTableReferences),
      Outlet,
      PrefetchHooks Function({
        bool pumpsRefs,
        bool nozzlesRefs,
        bool accountsRefs,
        bool shiftsRefs,
        bool nozzleReadingsRefs,
        bool productPricesRefs,
        bool tanksRefs,
        bool shiftOperatorMappingEventsRefs,
      })
    >;
typedef $$ProductsTableCreateCompanionBuilder = ProductsCompanion Function({
  required String id,
  required String code,
  required String displayName,
  required String fuelCategory,
  Value<int> rowid,
});
typedef $$ProductsTableUpdateCompanionBuilder = ProductsCompanion Function({
  Value<String> id,
  Value<String> code,
  Value<String> displayName,
  Value<String> fuelCategory,
  Value<int> rowid,
});

final class $$ProductsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductsTable, Product> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$NozzlesTable, List<Nozzle>>
  _currentProductNozzlesTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.nozzles,
        aliasName: 'products__id__nozzles__product_id',
      );

  $$NozzlesTableProcessedTableManager get currentProductNozzles {
    final manager = $$NozzlesTableTableManager(
      $_db,
      $_db.nozzles,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _currentProductNozzlesTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NozzlesTable, List<Nozzle>>
  _verifiedProductNozzlesTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.nozzles,
        aliasName: 'products__id__nozzles__physically_verified_product_id',
      );

  $$NozzlesTableProcessedTableManager get verifiedProductNozzles {
    final manager = $$NozzlesTableTableManager($_db, $_db.nozzles).filter(
      (f) => f.physicallyVerifiedProductId.id.sqlEquals(
        $_itemColumn<String>('id')!,
      ),
    );

    final cache = $_typedResult.readTableOrNull(
      _verifiedProductNozzlesTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NozzleReadingsTable, List<NozzleReading>>
  _nozzleReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.nozzleReadings,
    aliasName: 'products__id__nozzle_readings__product_id',
  );

  $$NozzleReadingsTableProcessedTableManager get nozzleReadingsRefs {
    final manager = $$NozzleReadingsTableTableManager(
      $_db,
      $_db.nozzleReadings,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_nozzleReadingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProductPricesTable, List<ProductPrice>>
  _productPricesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.productPrices,
    aliasName: 'products__id__product_prices__product_id',
  );

  $$ProductPricesTableProcessedTableManager get productPricesRefs {
    final manager = $$ProductPricesTableTableManager(
      $_db,
      $_db.productPrices,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_productPricesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TanksTable, List<Tank>> _tanksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.tanks,
    aliasName: 'products__id__tanks__product_id',
  );

  $$TanksTableProcessedTableManager get tanksRefs {
    final manager = $$TanksTableTableManager(
      $_db,
      $_db.tanks,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_tanksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $NozzleProductMappingEventsTable,
    List<NozzleProductMappingEvent>
  >
  _previousMappingProductTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.nozzleProductMappingEvents,
        aliasName:
            'products__id__nozzle_product_mapping_events__previous_product_id',
      );

  $$NozzleProductMappingEventsTableProcessedTableManager
  get previousMappingProduct {
    final manager =
        $$NozzleProductMappingEventsTableTableManager(
          $_db,
          $_db.nozzleProductMappingEvents,
        ).filter(
          (f) => f.previousProductId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _previousMappingProductTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $NozzleProductMappingEventsTable,
    List<NozzleProductMappingEvent>
  >
  _newMappingProductTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.nozzleProductMappingEvents,
    aliasName: 'products__id__nozzle_product_mapping_events__product_id',
  );

  $$NozzleProductMappingEventsTableProcessedTableManager get newMappingProduct {
    final manager = $$NozzleProductMappingEventsTableTableManager(
      $_db,
      $_db.nozzleProductMappingEvents,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_newMappingProductTable($_db));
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
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuelCategory => $composableBuilder(
    column: $table.fuelCategory,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> currentProductNozzles(
    Expression<bool> Function($$NozzlesTableFilterComposer f) f,
  ) {
    final $$NozzlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableFilterComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> verifiedProductNozzles(
    Expression<bool> Function($$NozzlesTableFilterComposer f) f,
  ) {
    final $$NozzlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.physicallyVerifiedProductId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableFilterComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> nozzleReadingsRefs(
    Expression<bool> Function($$NozzleReadingsTableFilterComposer f) f,
  ) {
    final $$NozzleReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzleReadings,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzleReadingsTableFilterComposer(
            $db: $db,
            $table: $db.nozzleReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> productPricesRefs(
    Expression<bool> Function($$ProductPricesTableFilterComposer f) f,
  ) {
    final $$ProductPricesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productPrices,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductPricesTableFilterComposer(
            $db: $db,
            $table: $db.productPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tanksRefs(
    Expression<bool> Function($$TanksTableFilterComposer f) f,
  ) {
    final $$TanksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableFilterComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> previousMappingProduct(
    Expression<bool> Function($$NozzleProductMappingEventsTableFilterComposer f)
    f,
  ) {
    final $$NozzleProductMappingEventsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.nozzleProductMappingEvents,
          getReferencedColumn: (t) => t.previousProductId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NozzleProductMappingEventsTableFilterComposer(
                $db: $db,
                $table: $db.nozzleProductMappingEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> newMappingProduct(
    Expression<bool> Function($$NozzleProductMappingEventsTableFilterComposer f)
    f,
  ) {
    final $$NozzleProductMappingEventsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.nozzleProductMappingEvents,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NozzleProductMappingEventsTableFilterComposer(
                $db: $db,
                $table: $db.nozzleProductMappingEvents,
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
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuelCategory => $composableBuilder(
    column: $table.fuelCategory,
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
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fuelCategory => $composableBuilder(
    column: $table.fuelCategory,
    builder: (column) => column,
  );

  Expression<T> currentProductNozzles<T extends Object>(
    Expression<T> Function($$NozzlesTableAnnotationComposer a) f,
  ) {
    final $$NozzlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> verifiedProductNozzles<T extends Object>(
    Expression<T> Function($$NozzlesTableAnnotationComposer a) f,
  ) {
    final $$NozzlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.physicallyVerifiedProductId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> nozzleReadingsRefs<T extends Object>(
    Expression<T> Function($$NozzleReadingsTableAnnotationComposer a) f,
  ) {
    final $$NozzleReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzleReadings,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzleReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzleReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> productPricesRefs<T extends Object>(
    Expression<T> Function($$ProductPricesTableAnnotationComposer a) f,
  ) {
    final $$ProductPricesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productPrices,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductPricesTableAnnotationComposer(
            $db: $db,
            $table: $db.productPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tanksRefs<T extends Object>(
    Expression<T> Function($$TanksTableAnnotationComposer a) f,
  ) {
    final $$TanksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableAnnotationComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> previousMappingProduct<T extends Object>(
    Expression<T> Function(
      $$NozzleProductMappingEventsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$NozzleProductMappingEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.nozzleProductMappingEvents,
          getReferencedColumn: (t) => t.previousProductId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NozzleProductMappingEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.nozzleProductMappingEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> newMappingProduct<T extends Object>(
    Expression<T> Function(
      $$NozzleProductMappingEventsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$NozzleProductMappingEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.nozzleProductMappingEvents,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NozzleProductMappingEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.nozzleProductMappingEvents,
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
          PrefetchHooks Function({
            bool currentProductNozzles,
            bool verifiedProductNozzles,
            bool nozzleReadingsRefs,
            bool productPricesRefs,
            bool tanksRefs,
            bool previousMappingProduct,
            bool newMappingProduct,
          })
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
                Value<String> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> fuelCategory = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                code: code,
                displayName: displayName,
                fuelCategory: fuelCategory,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String code,
                required String displayName,
                required String fuelCategory,
                Value<int> rowid = const Value.absent(),
              }) => ProductsCompanion.insert(
                id: id,
                code: code,
                displayName: displayName,
                fuelCategory: fuelCategory,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductsTable, Product>(table),
                  $$ProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                currentProductNozzles = false,
                verifiedProductNozzles = false,
                nozzleReadingsRefs = false,
                productPricesRefs = false,
                tanksRefs = false,
                previousMappingProduct = false,
                newMappingProduct = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (currentProductNozzles) db.nozzles,
                    if (verifiedProductNozzles) db.nozzles,
                    if (nozzleReadingsRefs) db.nozzleReadings,
                    if (productPricesRefs) db.productPrices,
                    if (tanksRefs) db.tanks,
                    if (previousMappingProduct) db.nozzleProductMappingEvents,
                    if (newMappingProduct) db.nozzleProductMappingEvents,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (currentProductNozzles)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          Nozzle,
                          $NozzlesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._currentProductNozzlesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).currentProductNozzles,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (verifiedProductNozzles)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          Nozzle,
                          $NozzlesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._verifiedProductNozzlesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).verifiedProductNozzles,
                          currentColumn: 'id',
                          referencedColumn: 'physically_verified_product_id',
                          typedResults: items,
                        ),
                      if (nozzleReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          NozzleReading,
                          $NozzleReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._nozzleReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).nozzleReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (productPricesRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          ProductPrice,
                          $ProductPricesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._productPricesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).productPricesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (tanksRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          Tank,
                          $TanksTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._tanksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).tanksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (previousMappingProduct)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          NozzleProductMappingEvent,
                          $NozzleProductMappingEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._previousMappingProductTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).previousMappingProduct,
                          currentColumn: 'id',
                          referencedColumn: 'previous_product_id',
                          typedResults: items,
                        ),
                      if (newMappingProduct)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          NozzleProductMappingEvent,
                          $NozzleProductMappingEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._newMappingProductTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).newMappingProduct,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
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
      PrefetchHooks Function({
        bool currentProductNozzles,
        bool verifiedProductNozzles,
        bool nozzleReadingsRefs,
        bool productPricesRefs,
        bool tanksRefs,
        bool previousMappingProduct,
        bool newMappingProduct,
      })
    >;
typedef $$PumpsTableCreateCompanionBuilder = PumpsCompanion Function({
  required String id,
  required String outletId,
  required int pumpNumber,
  Value<String?> installationLabel,
  Value<int> rowid,
});
typedef $$PumpsTableUpdateCompanionBuilder = PumpsCompanion Function({
  Value<String> id,
  Value<String> outletId,
  Value<int> pumpNumber,
  Value<String?> installationLabel,
  Value<int> rowid,
});

final class $$PumpsTableReferences
    extends BaseReferences<_$AppDatabase, $PumpsTable, Pump> {
  $$PumpsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OutletsTable _outletIdTable(_$AppDatabase db) =>
      db.outlets.createAlias('pumps__outlet_id__outlets__id');

  $$OutletsTableProcessedTableManager get outletId {
    final $_column = $_itemColumn<String>('outlet_id')!;

    final manager = $$OutletsTableTableManager(
      $_db,
      $_db.outlets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_outletIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PumpFacesTable, List<PumpFace>>
  _pumpFacesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pumpFaces,
    aliasName: 'pumps__id__pump_faces__pump_id',
  );

  $$PumpFacesTableProcessedTableManager get pumpFacesRefs {
    final manager = $$PumpFacesTableTableManager(
      $_db,
      $_db.pumpFaces,
    ).filter((f) => f.pumpId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pumpFacesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NozzlesTable, List<Nozzle>> _nozzlesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.nozzles,
    aliasName: 'pumps__id__nozzles__pump_id',
  );

  $$NozzlesTableProcessedTableManager get nozzlesRefs {
    final manager = $$NozzlesTableTableManager(
      $_db,
      $_db.nozzles,
    ).filter((f) => f.pumpId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_nozzlesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PumpsTableFilterComposer extends Composer<_$AppDatabase, $PumpsTable> {
  $$PumpsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pumpNumber => $composableBuilder(
    column: $table.pumpNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get installationLabel => $composableBuilder(
    column: $table.installationLabel,
    builder: (column) => ColumnFilters(column),
  );

  $$OutletsTableFilterComposer get outletId {
    final $$OutletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableFilterComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> pumpFacesRefs(
    Expression<bool> Function($$PumpFacesTableFilterComposer f) f,
  ) {
    final $$PumpFacesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pumpFaces,
      getReferencedColumn: (t) => t.pumpId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpFacesTableFilterComposer(
            $db: $db,
            $table: $db.pumpFaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> nozzlesRefs(
    Expression<bool> Function($$NozzlesTableFilterComposer f) f,
  ) {
    final $$NozzlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.pumpId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableFilterComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PumpsTableOrderingComposer
    extends Composer<_$AppDatabase, $PumpsTable> {
  $$PumpsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pumpNumber => $composableBuilder(
    column: $table.pumpNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get installationLabel => $composableBuilder(
    column: $table.installationLabel,
    builder: (column) => ColumnOrderings(column),
  );

  $$OutletsTableOrderingComposer get outletId {
    final $$OutletsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableOrderingComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PumpsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PumpsTable> {
  $$PumpsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get pumpNumber => $composableBuilder(
    column: $table.pumpNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get installationLabel => $composableBuilder(
    column: $table.installationLabel,
    builder: (column) => column,
  );

  $$OutletsTableAnnotationComposer get outletId {
    final $$OutletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableAnnotationComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> pumpFacesRefs<T extends Object>(
    Expression<T> Function($$PumpFacesTableAnnotationComposer a) f,
  ) {
    final $$PumpFacesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pumpFaces,
      getReferencedColumn: (t) => t.pumpId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpFacesTableAnnotationComposer(
            $db: $db,
            $table: $db.pumpFaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> nozzlesRefs<T extends Object>(
    Expression<T> Function($$NozzlesTableAnnotationComposer a) f,
  ) {
    final $$NozzlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.pumpId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PumpsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PumpsTable,
          Pump,
          $$PumpsTableFilterComposer,
          $$PumpsTableOrderingComposer,
          $$PumpsTableAnnotationComposer,
          $$PumpsTableCreateCompanionBuilder,
          $$PumpsTableUpdateCompanionBuilder,
          (Pump, $$PumpsTableReferences),
          Pump,
          PrefetchHooks Function({
            bool outletId,
            bool pumpFacesRefs,
            bool nozzlesRefs,
          })
        > {
  $$PumpsTableTableManager(_$AppDatabase db, $PumpsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PumpsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PumpsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PumpsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<int> pumpNumber = const Value.absent(),
                Value<String?> installationLabel = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PumpsCompanion(
                id: id,
                outletId: outletId,
                pumpNumber: pumpNumber,
                installationLabel: installationLabel,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required int pumpNumber,
                Value<String?> installationLabel = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PumpsCompanion.insert(
                id: id,
                outletId: outletId,
                pumpNumber: pumpNumber,
                installationLabel: installationLabel,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PumpsTable, Pump>(table),
                  $$PumpsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({outletId = false, pumpFacesRefs = false, nozzlesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (pumpFacesRefs) db.pumpFaces,
                    if (nozzlesRefs) db.nozzles,
                  ],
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
                        if (outletId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.outletId,
                            referencedTable: $$PumpsTableReferences
                                ._outletIdTable(db),
                            referencedColumn: $$PumpsTableReferences
                                ._outletIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (pumpFacesRefs)
                        await $_getPrefetchedDataByColumns<
                          Pump,
                          $PumpsTable,
                          PumpFace,
                          $PumpFacesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PumpsTableReferences
                              ._pumpFacesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PumpsTableReferences(
                                db,
                                table,
                                p0,
                              ).pumpFacesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pump_id',
                          typedResults: items,
                        ),
                      if (nozzlesRefs)
                        await $_getPrefetchedDataByColumns<
                          Pump,
                          $PumpsTable,
                          Nozzle,
                          $NozzlesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PumpsTableReferences
                              ._nozzlesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PumpsTableReferences(db, table, p0).nozzlesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pump_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PumpsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PumpsTable,
      Pump,
      $$PumpsTableFilterComposer,
      $$PumpsTableOrderingComposer,
      $$PumpsTableAnnotationComposer,
      $$PumpsTableCreateCompanionBuilder,
      $$PumpsTableUpdateCompanionBuilder,
      (Pump, $$PumpsTableReferences),
      Pump,
      PrefetchHooks Function({
        bool outletId,
        bool pumpFacesRefs,
        bool nozzlesRefs,
      })
    >;
typedef $$PumpFacesTableCreateCompanionBuilder = PumpFacesCompanion Function({
  required String id,
  required String pumpId,
  required String faceName,
  required int faceOrder,
  Value<int> rowid,
});
typedef $$PumpFacesTableUpdateCompanionBuilder = PumpFacesCompanion Function({
  Value<String> id,
  Value<String> pumpId,
  Value<String> faceName,
  Value<int> faceOrder,
  Value<int> rowid,
});

final class $$PumpFacesTableReferences
    extends BaseReferences<_$AppDatabase, $PumpFacesTable, PumpFace> {
  $$PumpFacesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PumpsTable _pumpIdTable(_$AppDatabase db) =>
      db.pumps.createAlias('pump_faces__pump_id__pumps__id');

  $$PumpsTableProcessedTableManager get pumpId {
    final $_column = $_itemColumn<String>('pump_id')!;

    final manager = $$PumpsTableTableManager(
      $_db,
      $_db.pumps,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pumpIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$NozzlesTable, List<Nozzle>> _nozzlesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.nozzles,
    aliasName: 'pump_faces__id__nozzles__face_id',
  );

  $$NozzlesTableProcessedTableManager get nozzlesRefs {
    final manager = $$NozzlesTableTableManager(
      $_db,
      $_db.nozzles,
    ).filter((f) => f.faceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_nozzlesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PumpFacesTableFilterComposer
    extends Composer<_$AppDatabase, $PumpFacesTable> {
  $$PumpFacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get faceName => $composableBuilder(
    column: $table.faceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get faceOrder => $composableBuilder(
    column: $table.faceOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$PumpsTableFilterComposer get pumpId {
    final $$PumpsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pumpId,
      referencedTable: $db.pumps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpsTableFilterComposer(
            $db: $db,
            $table: $db.pumps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> nozzlesRefs(
    Expression<bool> Function($$NozzlesTableFilterComposer f) f,
  ) {
    final $$NozzlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.faceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableFilterComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PumpFacesTableOrderingComposer
    extends Composer<_$AppDatabase, $PumpFacesTable> {
  $$PumpFacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get faceName => $composableBuilder(
    column: $table.faceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get faceOrder => $composableBuilder(
    column: $table.faceOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$PumpsTableOrderingComposer get pumpId {
    final $$PumpsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pumpId,
      referencedTable: $db.pumps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpsTableOrderingComposer(
            $db: $db,
            $table: $db.pumps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PumpFacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PumpFacesTable> {
  $$PumpFacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get faceName =>
      $composableBuilder(column: $table.faceName, builder: (column) => column);

  GeneratedColumn<int> get faceOrder =>
      $composableBuilder(column: $table.faceOrder, builder: (column) => column);

  $$PumpsTableAnnotationComposer get pumpId {
    final $$PumpsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pumpId,
      referencedTable: $db.pumps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpsTableAnnotationComposer(
            $db: $db,
            $table: $db.pumps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> nozzlesRefs<T extends Object>(
    Expression<T> Function($$NozzlesTableAnnotationComposer a) f,
  ) {
    final $$NozzlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.faceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PumpFacesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PumpFacesTable,
          PumpFace,
          $$PumpFacesTableFilterComposer,
          $$PumpFacesTableOrderingComposer,
          $$PumpFacesTableAnnotationComposer,
          $$PumpFacesTableCreateCompanionBuilder,
          $$PumpFacesTableUpdateCompanionBuilder,
          (PumpFace, $$PumpFacesTableReferences),
          PumpFace,
          PrefetchHooks Function({bool pumpId, bool nozzlesRefs})
        > {
  $$PumpFacesTableTableManager(_$AppDatabase db, $PumpFacesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PumpFacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PumpFacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PumpFacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> pumpId = const Value.absent(),
                Value<String> faceName = const Value.absent(),
                Value<int> faceOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PumpFacesCompanion(
                id: id,
                pumpId: pumpId,
                faceName: faceName,
                faceOrder: faceOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String pumpId,
                required String faceName,
                required int faceOrder,
                Value<int> rowid = const Value.absent(),
              }) => PumpFacesCompanion.insert(
                id: id,
                pumpId: pumpId,
                faceName: faceName,
                faceOrder: faceOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PumpFacesTable, PumpFace>(table),
                  $$PumpFacesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pumpId = false, nozzlesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (nozzlesRefs) db.nozzles],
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
                    if (pumpId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pumpId,
                        referencedTable: $$PumpFacesTableReferences
                            ._pumpIdTable(db),
                        referencedColumn: $$PumpFacesTableReferences
                            ._pumpIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (nozzlesRefs)
                    await $_getPrefetchedDataByColumns<
                      PumpFace,
                      $PumpFacesTable,
                      Nozzle,
                      $NozzlesTable
                    >(
                      currentTable: table,
                      referencedTable: $$PumpFacesTableReferences
                          ._nozzlesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PumpFacesTableReferences(db, table, p0).nozzlesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'face_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PumpFacesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PumpFacesTable,
      PumpFace,
      $$PumpFacesTableFilterComposer,
      $$PumpFacesTableOrderingComposer,
      $$PumpFacesTableAnnotationComposer,
      $$PumpFacesTableCreateCompanionBuilder,
      $$PumpFacesTableUpdateCompanionBuilder,
      (PumpFace, $$PumpFacesTableReferences),
      PumpFace,
      PrefetchHooks Function({bool pumpId, bool nozzlesRefs})
    >;
typedef $$NozzlesTableCreateCompanionBuilder = NozzlesCompanion Function({
  required String id,
  required String outletId,
  required String pumpId,
  required String nozzleNumber,
  required String fuelType,
  Value<String?> faceId,
  Value<int> positionNumber,
  Value<String?> physicallyVerifiedFuelType,
  Value<String?> productId,
  Value<String?> physicallyVerifiedProductId,
  Value<bool> isVerified,
  Value<bool> isActive,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$NozzlesTableUpdateCompanionBuilder = NozzlesCompanion Function({
  Value<String> id,
  Value<String> outletId,
  Value<String> pumpId,
  Value<String> nozzleNumber,
  Value<String> fuelType,
  Value<String?> faceId,
  Value<int> positionNumber,
  Value<String?> physicallyVerifiedFuelType,
  Value<String?> productId,
  Value<String?> physicallyVerifiedProductId,
  Value<bool> isVerified,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$NozzlesTableReferences
    extends BaseReferences<_$AppDatabase, $NozzlesTable, Nozzle> {
  $$NozzlesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OutletsTable _outletIdTable(_$AppDatabase db) =>
      db.outlets.createAlias('nozzles__outlet_id__outlets__id');

  $$OutletsTableProcessedTableManager get outletId {
    final $_column = $_itemColumn<String>('outlet_id')!;

    final manager = $$OutletsTableTableManager(
      $_db,
      $_db.outlets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_outletIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PumpsTable _pumpIdTable(_$AppDatabase db) =>
      db.pumps.createAlias('nozzles__pump_id__pumps__id');

  $$PumpsTableProcessedTableManager get pumpId {
    final $_column = $_itemColumn<String>('pump_id')!;

    final manager = $$PumpsTableTableManager(
      $_db,
      $_db.pumps,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pumpIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PumpFacesTable _faceIdTable(_$AppDatabase db) =>
      db.pumpFaces.createAlias('nozzles__face_id__pump_faces__id');

  $$PumpFacesTableProcessedTableManager? get faceId {
    final $_column = $_itemColumn<String>('face_id');
    if ($_column == null) return null;
    final manager = $$PumpFacesTableTableManager(
      $_db,
      $_db.pumpFaces,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_faceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('nozzles__product_id__products__id');

  $$ProductsTableProcessedTableManager? get productId {
    final $_column = $_itemColumn<String>('product_id');
    if ($_column == null) return null;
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

  static $ProductsTable _physicallyVerifiedProductIdTable(_$AppDatabase db) =>
      db.products.createAlias(
        'nozzles__physically_verified_product_id__products__id',
      );

  $$ProductsTableProcessedTableManager? get physicallyVerifiedProductId {
    final $_column = $_itemColumn<String>('physically_verified_product_id');
    if ($_column == null) return null;
    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _physicallyVerifiedProductIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ShiftNozzleAssignmentsTable,
    List<ShiftNozzleAssignment>
  >
  _shiftNozzleAssignmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.shiftNozzleAssignments,
        aliasName: 'nozzles__id__shift_nozzle_assignments__nozzle_id',
      );

  $$ShiftNozzleAssignmentsTableProcessedTableManager
  get shiftNozzleAssignmentsRefs {
    final manager = $$ShiftNozzleAssignmentsTableTableManager(
      $_db,
      $_db.shiftNozzleAssignments,
    ).filter((f) => f.nozzleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _shiftNozzleAssignmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NozzleReadingsTable, List<NozzleReading>>
  _nozzleReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.nozzleReadings,
    aliasName: 'nozzles__id__nozzle_readings__nozzle_id',
  );

  $$NozzleReadingsTableProcessedTableManager get nozzleReadingsRefs {
    final manager = $$NozzleReadingsTableTableManager(
      $_db,
      $_db.nozzleReadings,
    ).filter((f) => f.nozzleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_nozzleReadingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $NozzleProductMappingEventsTable,
    List<NozzleProductMappingEvent>
  >
  _nozzleProductMappingEventsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.nozzleProductMappingEvents,
        aliasName: 'nozzles__id__nozzle_product_mapping_events__nozzle_id',
      );

  $$NozzleProductMappingEventsTableProcessedTableManager
  get nozzleProductMappingEventsRefs {
    final manager = $$NozzleProductMappingEventsTableTableManager(
      $_db,
      $_db.nozzleProductMappingEvents,
    ).filter((f) => f.nozzleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _nozzleProductMappingEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NozzlesTableFilterComposer
    extends Composer<_$AppDatabase, $NozzlesTable> {
  $$NozzlesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nozzleNumber => $composableBuilder(
    column: $table.nozzleNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get positionNumber => $composableBuilder(
    column: $table.positionNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get physicallyVerifiedFuelType => $composableBuilder(
    column: $table.physicallyVerifiedFuelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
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

  $$OutletsTableFilterComposer get outletId {
    final $$OutletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableFilterComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PumpsTableFilterComposer get pumpId {
    final $$PumpsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pumpId,
      referencedTable: $db.pumps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpsTableFilterComposer(
            $db: $db,
            $table: $db.pumps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PumpFacesTableFilterComposer get faceId {
    final $$PumpFacesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.faceId,
      referencedTable: $db.pumpFaces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpFacesTableFilterComposer(
            $db: $db,
            $table: $db.pumpFaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$ProductsTableFilterComposer get physicallyVerifiedProductId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.physicallyVerifiedProductId,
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

  Expression<bool> shiftNozzleAssignmentsRefs(
    Expression<bool> Function($$ShiftNozzleAssignmentsTableFilterComposer f) f,
  ) {
    final $$ShiftNozzleAssignmentsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shiftNozzleAssignments,
          getReferencedColumn: (t) => t.nozzleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShiftNozzleAssignmentsTableFilterComposer(
                $db: $db,
                $table: $db.shiftNozzleAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> nozzleReadingsRefs(
    Expression<bool> Function($$NozzleReadingsTableFilterComposer f) f,
  ) {
    final $$NozzleReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzleReadings,
      getReferencedColumn: (t) => t.nozzleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzleReadingsTableFilterComposer(
            $db: $db,
            $table: $db.nozzleReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> nozzleProductMappingEventsRefs(
    Expression<bool> Function($$NozzleProductMappingEventsTableFilterComposer f)
    f,
  ) {
    final $$NozzleProductMappingEventsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.nozzleProductMappingEvents,
          getReferencedColumn: (t) => t.nozzleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NozzleProductMappingEventsTableFilterComposer(
                $db: $db,
                $table: $db.nozzleProductMappingEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$NozzlesTableOrderingComposer
    extends Composer<_$AppDatabase, $NozzlesTable> {
  $$NozzlesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nozzleNumber => $composableBuilder(
    column: $table.nozzleNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get positionNumber => $composableBuilder(
    column: $table.positionNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get physicallyVerifiedFuelType => $composableBuilder(
    column: $table.physicallyVerifiedFuelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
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

  $$OutletsTableOrderingComposer get outletId {
    final $$OutletsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableOrderingComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PumpsTableOrderingComposer get pumpId {
    final $$PumpsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pumpId,
      referencedTable: $db.pumps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpsTableOrderingComposer(
            $db: $db,
            $table: $db.pumps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PumpFacesTableOrderingComposer get faceId {
    final $$PumpFacesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.faceId,
      referencedTable: $db.pumpFaces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpFacesTableOrderingComposer(
            $db: $db,
            $table: $db.pumpFaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$ProductsTableOrderingComposer get physicallyVerifiedProductId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.physicallyVerifiedProductId,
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

class $$NozzlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NozzlesTable> {
  $$NozzlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nozzleNumber => $composableBuilder(
    column: $table.nozzleNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fuelType =>
      $composableBuilder(column: $table.fuelType, builder: (column) => column);

  GeneratedColumn<int> get positionNumber => $composableBuilder(
    column: $table.positionNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get physicallyVerifiedFuelType => $composableBuilder(
    column: $table.physicallyVerifiedFuelType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$OutletsTableAnnotationComposer get outletId {
    final $$OutletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableAnnotationComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PumpsTableAnnotationComposer get pumpId {
    final $$PumpsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pumpId,
      referencedTable: $db.pumps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpsTableAnnotationComposer(
            $db: $db,
            $table: $db.pumps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PumpFacesTableAnnotationComposer get faceId {
    final $$PumpFacesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.faceId,
      referencedTable: $db.pumpFaces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PumpFacesTableAnnotationComposer(
            $db: $db,
            $table: $db.pumpFaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$ProductsTableAnnotationComposer get physicallyVerifiedProductId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.physicallyVerifiedProductId,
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

  Expression<T> shiftNozzleAssignmentsRefs<T extends Object>(
    Expression<T> Function($$ShiftNozzleAssignmentsTableAnnotationComposer a) f,
  ) {
    final $$ShiftNozzleAssignmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shiftNozzleAssignments,
          getReferencedColumn: (t) => t.nozzleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShiftNozzleAssignmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.shiftNozzleAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> nozzleReadingsRefs<T extends Object>(
    Expression<T> Function($$NozzleReadingsTableAnnotationComposer a) f,
  ) {
    final $$NozzleReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzleReadings,
      getReferencedColumn: (t) => t.nozzleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzleReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzleReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> nozzleProductMappingEventsRefs<T extends Object>(
    Expression<T> Function(
      $$NozzleProductMappingEventsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$NozzleProductMappingEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.nozzleProductMappingEvents,
          getReferencedColumn: (t) => t.nozzleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NozzleProductMappingEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.nozzleProductMappingEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$NozzlesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NozzlesTable,
          Nozzle,
          $$NozzlesTableFilterComposer,
          $$NozzlesTableOrderingComposer,
          $$NozzlesTableAnnotationComposer,
          $$NozzlesTableCreateCompanionBuilder,
          $$NozzlesTableUpdateCompanionBuilder,
          (Nozzle, $$NozzlesTableReferences),
          Nozzle,
          PrefetchHooks Function({
            bool outletId,
            bool pumpId,
            bool faceId,
            bool productId,
            bool physicallyVerifiedProductId,
            bool shiftNozzleAssignmentsRefs,
            bool nozzleReadingsRefs,
            bool nozzleProductMappingEventsRefs,
          })
        > {
  $$NozzlesTableTableManager(_$AppDatabase db, $NozzlesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NozzlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NozzlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NozzlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> pumpId = const Value.absent(),
                Value<String> nozzleNumber = const Value.absent(),
                Value<String> fuelType = const Value.absent(),
                Value<String?> faceId = const Value.absent(),
                Value<int> positionNumber = const Value.absent(),
                Value<String?> physicallyVerifiedFuelType =
                    const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<String?> physicallyVerifiedProductId =
                    const Value.absent(),
                Value<bool> isVerified = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NozzlesCompanion(
                id: id,
                outletId: outletId,
                pumpId: pumpId,
                nozzleNumber: nozzleNumber,
                fuelType: fuelType,
                faceId: faceId,
                positionNumber: positionNumber,
                physicallyVerifiedFuelType: physicallyVerifiedFuelType,
                productId: productId,
                physicallyVerifiedProductId: physicallyVerifiedProductId,
                isVerified: isVerified,
                isActive: isActive,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String pumpId,
                required String nozzleNumber,
                required String fuelType,
                Value<String?> faceId = const Value.absent(),
                Value<int> positionNumber = const Value.absent(),
                Value<String?> physicallyVerifiedFuelType =
                    const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<String?> physicallyVerifiedProductId =
                    const Value.absent(),
                Value<bool> isVerified = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => NozzlesCompanion.insert(
                id: id,
                outletId: outletId,
                pumpId: pumpId,
                nozzleNumber: nozzleNumber,
                fuelType: fuelType,
                faceId: faceId,
                positionNumber: positionNumber,
                physicallyVerifiedFuelType: physicallyVerifiedFuelType,
                productId: productId,
                physicallyVerifiedProductId: physicallyVerifiedProductId,
                isVerified: isVerified,
                isActive: isActive,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NozzlesTable, Nozzle>(table),
                  $$NozzlesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                outletId = false,
                pumpId = false,
                faceId = false,
                productId = false,
                physicallyVerifiedProductId = false,
                shiftNozzleAssignmentsRefs = false,
                nozzleReadingsRefs = false,
                nozzleProductMappingEventsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (shiftNozzleAssignmentsRefs) db.shiftNozzleAssignments,
                    if (nozzleReadingsRefs) db.nozzleReadings,
                    if (nozzleProductMappingEventsRefs)
                      db.nozzleProductMappingEvents,
                  ],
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
                        if (outletId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.outletId,
                            referencedTable: $$NozzlesTableReferences
                                ._outletIdTable(db),
                            referencedColumn: $$NozzlesTableReferences
                                ._outletIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (pumpId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.pumpId,
                            referencedTable: $$NozzlesTableReferences
                                ._pumpIdTable(db),
                            referencedColumn: $$NozzlesTableReferences
                                ._pumpIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (faceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.faceId,
                            referencedTable: $$NozzlesTableReferences
                                ._faceIdTable(db),
                            referencedColumn: $$NozzlesTableReferences
                                ._faceIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$NozzlesTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$NozzlesTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (physicallyVerifiedProductId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.physicallyVerifiedProductId,
                            referencedTable: $$NozzlesTableReferences
                                ._physicallyVerifiedProductIdTable(db),
                            referencedColumn: $$NozzlesTableReferences
                                ._physicallyVerifiedProductIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (shiftNozzleAssignmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Nozzle,
                          $NozzlesTable,
                          ShiftNozzleAssignment,
                          $ShiftNozzleAssignmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$NozzlesTableReferences
                              ._shiftNozzleAssignmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NozzlesTableReferences(
                                db,
                                table,
                                p0,
                              ).shiftNozzleAssignmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'nozzle_id',
                          typedResults: items,
                        ),
                      if (nozzleReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Nozzle,
                          $NozzlesTable,
                          NozzleReading,
                          $NozzleReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$NozzlesTableReferences
                              ._nozzleReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NozzlesTableReferences(
                                db,
                                table,
                                p0,
                              ).nozzleReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'nozzle_id',
                          typedResults: items,
                        ),
                      if (nozzleProductMappingEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          Nozzle,
                          $NozzlesTable,
                          NozzleProductMappingEvent,
                          $NozzleProductMappingEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$NozzlesTableReferences
                              ._nozzleProductMappingEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NozzlesTableReferences(
                                db,
                                table,
                                p0,
                              ).nozzleProductMappingEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'nozzle_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$NozzlesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NozzlesTable,
      Nozzle,
      $$NozzlesTableFilterComposer,
      $$NozzlesTableOrderingComposer,
      $$NozzlesTableAnnotationComposer,
      $$NozzlesTableCreateCompanionBuilder,
      $$NozzlesTableUpdateCompanionBuilder,
      (Nozzle, $$NozzlesTableReferences),
      Nozzle,
      PrefetchHooks Function({
        bool outletId,
        bool pumpId,
        bool faceId,
        bool productId,
        bool physicallyVerifiedProductId,
        bool shiftNozzleAssignmentsRefs,
        bool nozzleReadingsRefs,
        bool nozzleProductMappingEventsRefs,
      })
    >;
typedef $$AccountsTableCreateCompanionBuilder = AccountsCompanion Function({
  required String id,
  Value<String?> outletId,
  required String displayName,
  required String mobileNumber,
  Value<String?> email,
  required String role,
  required String credentialHash,
  required String credentialSalt,
  Value<bool> isActive,
  Value<int> failedLoginAttempts,
  Value<DateTime?> lockedUntil,
  Value<String?> createdByAccountId,
  required DateTime createdAt,
  Value<DateTime?> deactivatedAt,
  Value<int> rowid,
});
typedef $$AccountsTableUpdateCompanionBuilder = AccountsCompanion Function({
  Value<String> id,
  Value<String?> outletId,
  Value<String> displayName,
  Value<String> mobileNumber,
  Value<String?> email,
  Value<String> role,
  Value<String> credentialHash,
  Value<String> credentialSalt,
  Value<bool> isActive,
  Value<int> failedLoginAttempts,
  Value<DateTime?> lockedUntil,
  Value<String?> createdByAccountId,
  Value<DateTime> createdAt,
  Value<DateTime?> deactivatedAt,
  Value<int> rowid,
});

final class $$AccountsTableReferences
    extends BaseReferences<_$AppDatabase, $AccountsTable, Account> {
  $$AccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OutletsTable _outletIdTable(_$AppDatabase db) =>
      db.outlets.createAlias('accounts__outlet_id__outlets__id');

  $$OutletsTableProcessedTableManager? get outletId {
    final $_column = $_itemColumn<String>('outlet_id');
    if ($_column == null) return null;
    final manager = $$OutletsTableTableManager(
      $_db,
      $_db.outlets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_outletIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AccountAuditEventsTable, List<AccountAuditEvent>>
  _accountAuditEventsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.accountAuditEvents,
        aliasName: 'accounts__id__account_audit_events__account_id',
      );

  $$AccountAuditEventsTableProcessedTableManager get accountAuditEventsRefs {
    final manager = $$AccountAuditEventsTableTableManager(
      $_db,
      $_db.accountAuditEvents,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _accountAuditEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AccountAuditEventsTable, List<AccountAuditEvent>>
  _actorAccountTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.accountAuditEvents,
    aliasName: 'accounts__id__account_audit_events__actor_account_id',
  );

  $$AccountAuditEventsTableProcessedTableManager get actorAccount {
    final manager = $$AccountAuditEventsTableTableManager(
      $_db,
      $_db.accountAuditEvents,
    ).filter((f) => f.actorAccountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_actorAccountTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProductPricesTable, List<ProductPrice>>
  _productPricesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.productPrices,
    aliasName: 'accounts__id__product_prices__actor_account_id',
  );

  $$ProductPricesTableProcessedTableManager get productPricesRefs {
    final manager = $$ProductPricesTableTableManager(
      $_db,
      $_db.productPrices,
    ).filter((f) => f.actorAccountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_productPricesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TanksTable, List<Tank>> _tanksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.tanks,
    aliasName: 'accounts__id__tanks__created_by_account_id',
  );

  $$TanksTableProcessedTableManager get tanksRefs {
    final manager = $$TanksTableTableManager($_db, $_db.tanks).filter(
      (f) => f.createdByAccountId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_tanksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CalibrationVersionsTable,
    List<CalibrationVersion>
  >
  _calibrationVersionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.calibrationVersions,
        aliasName: 'accounts__id__calibration_versions__created_by_account_id',
      );

  $$CalibrationVersionsTableProcessedTableManager get calibrationVersionsRefs {
    final manager =
        $$CalibrationVersionsTableTableManager(
          $_db,
          $_db.calibrationVersions,
        ).filter(
          (f) => f.createdByAccountId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _calibrationVersionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CurrentTankCalibrationsTable,
    List<CurrentTankCalibration>
  >
  _currentTankCalibrationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.currentTankCalibrations,
        aliasName:
            'accounts__id__current_tank_calibrations__published_by_account_id',
      );

  $$CurrentTankCalibrationsTableProcessedTableManager
  get currentTankCalibrationsRefs {
    final manager =
        $$CurrentTankCalibrationsTableTableManager(
          $_db,
          $_db.currentTankCalibrations,
        ).filter(
          (f) =>
              f.publishedByAccountId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _currentTankCalibrationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DipReadingsTable, List<DipReading>>
  _dipReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dipReadings,
    aliasName: 'accounts__id__dip_readings__actor_account_id',
  );

  $$DipReadingsTableProcessedTableManager get dipReadingsRefs {
    final manager = $$DipReadingsTableTableManager(
      $_db,
      $_db.dipReadings,
    ).filter((f) => f.actorAccountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_dipReadingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $DipReadingCorrectionsTable,
    List<DipReadingCorrection>
  >
  _dipReadingCorrectionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.dipReadingCorrections,
        aliasName: 'accounts__id__dip_reading_corrections__actor_account_id',
      );

  $$DipReadingCorrectionsTableProcessedTableManager
  get dipReadingCorrectionsRefs {
    final manager = $$DipReadingCorrectionsTableTableManager(
      $_db,
      $_db.dipReadingCorrections,
    ).filter((f) => f.actorAccountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _dipReadingCorrectionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TankAuditEventsTable, List<TankAuditEvent>>
  _tankAuditEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tankAuditEvents,
    aliasName: 'accounts__id__tank_audit_events__actor_account_id',
  );

  $$TankAuditEventsTableProcessedTableManager get tankAuditEventsRefs {
    final manager = $$TankAuditEventsTableTableManager(
      $_db,
      $_db.tankAuditEvents,
    ).filter((f) => f.actorAccountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _tankAuditEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $NozzleProductMappingEventsTable,
    List<NozzleProductMappingEvent>
  >
  _nozzleProductMappingEventsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.nozzleProductMappingEvents,
        aliasName:
            'accounts__id__nozzle_product_mapping_events__actor_account_id',
      );

  $$NozzleProductMappingEventsTableProcessedTableManager
  get nozzleProductMappingEventsRefs {
    final manager = $$NozzleProductMappingEventsTableTableManager(
      $_db,
      $_db.nozzleProductMappingEvents,
    ).filter((f) => f.actorAccountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _nozzleProductMappingEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CalibrationEditAuditEventsTable,
    List<CalibrationEditAuditEvent>
  >
  _calibrationEditAuditEventsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.calibrationEditAuditEvents,
        aliasName:
            'accounts__id__calibration_edit_audit_events__actor_account_id',
      );

  $$CalibrationEditAuditEventsTableProcessedTableManager
  get calibrationEditAuditEventsRefs {
    final manager = $$CalibrationEditAuditEventsTableTableManager(
      $_db,
      $_db.calibrationEditAuditEvents,
    ).filter((f) => f.actorAccountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _calibrationEditAuditEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get credentialHash => $composableBuilder(
    column: $table.credentialHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get credentialSalt => $composableBuilder(
    column: $table.credentialSalt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get failedLoginAttempts => $composableBuilder(
    column: $table.failedLoginAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lockedUntil => $composableBuilder(
    column: $table.lockedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdByAccountId => $composableBuilder(
    column: $table.createdByAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deactivatedAt => $composableBuilder(
    column: $table.deactivatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$OutletsTableFilterComposer get outletId {
    final $$OutletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableFilterComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> accountAuditEventsRefs(
    Expression<bool> Function($$AccountAuditEventsTableFilterComposer f) f,
  ) {
    final $$AccountAuditEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountAuditEvents,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountAuditEventsTableFilterComposer(
            $db: $db,
            $table: $db.accountAuditEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> actorAccount(
    Expression<bool> Function($$AccountAuditEventsTableFilterComposer f) f,
  ) {
    final $$AccountAuditEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountAuditEvents,
      getReferencedColumn: (t) => t.actorAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountAuditEventsTableFilterComposer(
            $db: $db,
            $table: $db.accountAuditEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> productPricesRefs(
    Expression<bool> Function($$ProductPricesTableFilterComposer f) f,
  ) {
    final $$ProductPricesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productPrices,
      getReferencedColumn: (t) => t.actorAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductPricesTableFilterComposer(
            $db: $db,
            $table: $db.productPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tanksRefs(
    Expression<bool> Function($$TanksTableFilterComposer f) f,
  ) {
    final $$TanksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.createdByAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableFilterComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> calibrationVersionsRefs(
    Expression<bool> Function($$CalibrationVersionsTableFilterComposer f) f,
  ) {
    final $$CalibrationVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.calibrationVersions,
      getReferencedColumn: (t) => t.createdByAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalibrationVersionsTableFilterComposer(
            $db: $db,
            $table: $db.calibrationVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> currentTankCalibrationsRefs(
    Expression<bool> Function($$CurrentTankCalibrationsTableFilterComposer f) f,
  ) {
    final $$CurrentTankCalibrationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.currentTankCalibrations,
          getReferencedColumn: (t) => t.publishedByAccountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CurrentTankCalibrationsTableFilterComposer(
                $db: $db,
                $table: $db.currentTankCalibrations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> dipReadingsRefs(
    Expression<bool> Function($$DipReadingsTableFilterComposer f) f,
  ) {
    final $$DipReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dipReadings,
      getReferencedColumn: (t) => t.actorAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DipReadingsTableFilterComposer(
            $db: $db,
            $table: $db.dipReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dipReadingCorrectionsRefs(
    Expression<bool> Function($$DipReadingCorrectionsTableFilterComposer f) f,
  ) {
    final $$DipReadingCorrectionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.dipReadingCorrections,
          getReferencedColumn: (t) => t.actorAccountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DipReadingCorrectionsTableFilterComposer(
                $db: $db,
                $table: $db.dipReadingCorrections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> tankAuditEventsRefs(
    Expression<bool> Function($$TankAuditEventsTableFilterComposer f) f,
  ) {
    final $$TankAuditEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tankAuditEvents,
      getReferencedColumn: (t) => t.actorAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TankAuditEventsTableFilterComposer(
            $db: $db,
            $table: $db.tankAuditEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> nozzleProductMappingEventsRefs(
    Expression<bool> Function($$NozzleProductMappingEventsTableFilterComposer f)
    f,
  ) {
    final $$NozzleProductMappingEventsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.nozzleProductMappingEvents,
          getReferencedColumn: (t) => t.actorAccountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NozzleProductMappingEventsTableFilterComposer(
                $db: $db,
                $table: $db.nozzleProductMappingEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> calibrationEditAuditEventsRefs(
    Expression<bool> Function($$CalibrationEditAuditEventsTableFilterComposer f)
    f,
  ) {
    final $$CalibrationEditAuditEventsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.calibrationEditAuditEvents,
          getReferencedColumn: (t) => t.actorAccountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CalibrationEditAuditEventsTableFilterComposer(
                $db: $db,
                $table: $db.calibrationEditAuditEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get credentialHash => $composableBuilder(
    column: $table.credentialHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get credentialSalt => $composableBuilder(
    column: $table.credentialSalt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get failedLoginAttempts => $composableBuilder(
    column: $table.failedLoginAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lockedUntil => $composableBuilder(
    column: $table.lockedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdByAccountId => $composableBuilder(
    column: $table.createdByAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deactivatedAt => $composableBuilder(
    column: $table.deactivatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$OutletsTableOrderingComposer get outletId {
    final $$OutletsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableOrderingComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mobileNumber => $composableBuilder(
    column: $table.mobileNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get credentialHash => $composableBuilder(
    column: $table.credentialHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get credentialSalt => $composableBuilder(
    column: $table.credentialSalt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get failedLoginAttempts => $composableBuilder(
    column: $table.failedLoginAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lockedUntil => $composableBuilder(
    column: $table.lockedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdByAccountId => $composableBuilder(
    column: $table.createdByAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deactivatedAt => $composableBuilder(
    column: $table.deactivatedAt,
    builder: (column) => column,
  );

  $$OutletsTableAnnotationComposer get outletId {
    final $$OutletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableAnnotationComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> accountAuditEventsRefs<T extends Object>(
    Expression<T> Function($$AccountAuditEventsTableAnnotationComposer a) f,
  ) {
    final $$AccountAuditEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.accountAuditEvents,
          getReferencedColumn: (t) => t.accountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AccountAuditEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.accountAuditEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> actorAccount<T extends Object>(
    Expression<T> Function($$AccountAuditEventsTableAnnotationComposer a) f,
  ) {
    final $$AccountAuditEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.accountAuditEvents,
          getReferencedColumn: (t) => t.actorAccountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AccountAuditEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.accountAuditEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> productPricesRefs<T extends Object>(
    Expression<T> Function($$ProductPricesTableAnnotationComposer a) f,
  ) {
    final $$ProductPricesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productPrices,
      getReferencedColumn: (t) => t.actorAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductPricesTableAnnotationComposer(
            $db: $db,
            $table: $db.productPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tanksRefs<T extends Object>(
    Expression<T> Function($$TanksTableAnnotationComposer a) f,
  ) {
    final $$TanksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.createdByAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableAnnotationComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> calibrationVersionsRefs<T extends Object>(
    Expression<T> Function($$CalibrationVersionsTableAnnotationComposer a) f,
  ) {
    final $$CalibrationVersionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.calibrationVersions,
          getReferencedColumn: (t) => t.createdByAccountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CalibrationVersionsTableAnnotationComposer(
                $db: $db,
                $table: $db.calibrationVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> currentTankCalibrationsRefs<T extends Object>(
    Expression<T> Function($$CurrentTankCalibrationsTableAnnotationComposer a)
    f,
  ) {
    final $$CurrentTankCalibrationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.currentTankCalibrations,
          getReferencedColumn: (t) => t.publishedByAccountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CurrentTankCalibrationsTableAnnotationComposer(
                $db: $db,
                $table: $db.currentTankCalibrations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> dipReadingsRefs<T extends Object>(
    Expression<T> Function($$DipReadingsTableAnnotationComposer a) f,
  ) {
    final $$DipReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dipReadings,
      getReferencedColumn: (t) => t.actorAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DipReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.dipReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dipReadingCorrectionsRefs<T extends Object>(
    Expression<T> Function($$DipReadingCorrectionsTableAnnotationComposer a) f,
  ) {
    final $$DipReadingCorrectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.dipReadingCorrections,
          getReferencedColumn: (t) => t.actorAccountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DipReadingCorrectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.dipReadingCorrections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> tankAuditEventsRefs<T extends Object>(
    Expression<T> Function($$TankAuditEventsTableAnnotationComposer a) f,
  ) {
    final $$TankAuditEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tankAuditEvents,
      getReferencedColumn: (t) => t.actorAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TankAuditEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.tankAuditEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> nozzleProductMappingEventsRefs<T extends Object>(
    Expression<T> Function(
      $$NozzleProductMappingEventsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$NozzleProductMappingEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.nozzleProductMappingEvents,
          getReferencedColumn: (t) => t.actorAccountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NozzleProductMappingEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.nozzleProductMappingEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> calibrationEditAuditEventsRefs<T extends Object>(
    Expression<T> Function(
      $$CalibrationEditAuditEventsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$CalibrationEditAuditEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.calibrationEditAuditEvents,
          getReferencedColumn: (t) => t.actorAccountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CalibrationEditAuditEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.calibrationEditAuditEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTable,
          Account,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (Account, $$AccountsTableReferences),
          Account,
          PrefetchHooks Function({
            bool outletId,
            bool accountAuditEventsRefs,
            bool actorAccount,
            bool productPricesRefs,
            bool tanksRefs,
            bool calibrationVersionsRefs,
            bool currentTankCalibrationsRefs,
            bool dipReadingsRefs,
            bool dipReadingCorrectionsRefs,
            bool tankAuditEventsRefs,
            bool nozzleProductMappingEventsRefs,
            bool calibrationEditAuditEventsRefs,
          })
        > {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> outletId = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> mobileNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> credentialHash = const Value.absent(),
                Value<String> credentialSalt = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> failedLoginAttempts = const Value.absent(),
                Value<DateTime?> lockedUntil = const Value.absent(),
                Value<String?> createdByAccountId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> deactivatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion(
                id: id,
                outletId: outletId,
                displayName: displayName,
                mobileNumber: mobileNumber,
                email: email,
                role: role,
                credentialHash: credentialHash,
                credentialSalt: credentialSalt,
                isActive: isActive,
                failedLoginAttempts: failedLoginAttempts,
                lockedUntil: lockedUntil,
                createdByAccountId: createdByAccountId,
                createdAt: createdAt,
                deactivatedAt: deactivatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> outletId = const Value.absent(),
                required String displayName,
                required String mobileNumber,
                Value<String?> email = const Value.absent(),
                required String role,
                required String credentialHash,
                required String credentialSalt,
                Value<bool> isActive = const Value.absent(),
                Value<int> failedLoginAttempts = const Value.absent(),
                Value<DateTime?> lockedUntil = const Value.absent(),
                Value<String?> createdByAccountId = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> deactivatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion.insert(
                id: id,
                outletId: outletId,
                displayName: displayName,
                mobileNumber: mobileNumber,
                email: email,
                role: role,
                credentialHash: credentialHash,
                credentialSalt: credentialSalt,
                isActive: isActive,
                failedLoginAttempts: failedLoginAttempts,
                lockedUntil: lockedUntil,
                createdByAccountId: createdByAccountId,
                createdAt: createdAt,
                deactivatedAt: deactivatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountsTable, Account>(table),
                  $$AccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                outletId = false,
                accountAuditEventsRefs = false,
                actorAccount = false,
                productPricesRefs = false,
                tanksRefs = false,
                calibrationVersionsRefs = false,
                currentTankCalibrationsRefs = false,
                dipReadingsRefs = false,
                dipReadingCorrectionsRefs = false,
                tankAuditEventsRefs = false,
                nozzleProductMappingEventsRefs = false,
                calibrationEditAuditEventsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (accountAuditEventsRefs) db.accountAuditEvents,
                    if (actorAccount) db.accountAuditEvents,
                    if (productPricesRefs) db.productPrices,
                    if (tanksRefs) db.tanks,
                    if (calibrationVersionsRefs) db.calibrationVersions,
                    if (currentTankCalibrationsRefs) db.currentTankCalibrations,
                    if (dipReadingsRefs) db.dipReadings,
                    if (dipReadingCorrectionsRefs) db.dipReadingCorrections,
                    if (tankAuditEventsRefs) db.tankAuditEvents,
                    if (nozzleProductMappingEventsRefs)
                      db.nozzleProductMappingEvents,
                    if (calibrationEditAuditEventsRefs)
                      db.calibrationEditAuditEvents,
                  ],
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
                        if (outletId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.outletId,
                            referencedTable: $$AccountsTableReferences
                                ._outletIdTable(db),
                            referencedColumn: $$AccountsTableReferences
                                ._outletIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (accountAuditEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          AccountAuditEvent,
                          $AccountAuditEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._accountAuditEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).accountAuditEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                      if (actorAccount)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          AccountAuditEvent,
                          $AccountAuditEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._actorAccountTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).actorAccount,
                          currentColumn: 'id',
                          referencedColumn: 'actor_account_id',
                          typedResults: items,
                        ),
                      if (productPricesRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          ProductPrice,
                          $ProductPricesTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._productPricesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).productPricesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'actor_account_id',
                          typedResults: items,
                        ),
                      if (tanksRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          Tank,
                          $TanksTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._tanksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).tanksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'created_by_account_id',
                          typedResults: items,
                        ),
                      if (calibrationVersionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          CalibrationVersion,
                          $CalibrationVersionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._calibrationVersionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).calibrationVersionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'created_by_account_id',
                          typedResults: items,
                        ),
                      if (currentTankCalibrationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          CurrentTankCalibration,
                          $CurrentTankCalibrationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._currentTankCalibrationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).currentTankCalibrationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'published_by_account_id',
                          typedResults: items,
                        ),
                      if (dipReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          DipReading,
                          $DipReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._dipReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).dipReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'actor_account_id',
                          typedResults: items,
                        ),
                      if (dipReadingCorrectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          DipReadingCorrection,
                          $DipReadingCorrectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._dipReadingCorrectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).dipReadingCorrectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'actor_account_id',
                          typedResults: items,
                        ),
                      if (tankAuditEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          TankAuditEvent,
                          $TankAuditEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._tankAuditEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).tankAuditEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'actor_account_id',
                          typedResults: items,
                        ),
                      if (nozzleProductMappingEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          NozzleProductMappingEvent,
                          $NozzleProductMappingEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._nozzleProductMappingEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).nozzleProductMappingEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'actor_account_id',
                          typedResults: items,
                        ),
                      if (calibrationEditAuditEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          CalibrationEditAuditEvent,
                          $CalibrationEditAuditEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._calibrationEditAuditEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).calibrationEditAuditEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'actor_account_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTable,
      Account,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (Account, $$AccountsTableReferences),
      Account,
      PrefetchHooks Function({
        bool outletId,
        bool accountAuditEventsRefs,
        bool actorAccount,
        bool productPricesRefs,
        bool tanksRefs,
        bool calibrationVersionsRefs,
        bool currentTankCalibrationsRefs,
        bool dipReadingsRefs,
        bool dipReadingCorrectionsRefs,
        bool tankAuditEventsRefs,
        bool nozzleProductMappingEventsRefs,
        bool calibrationEditAuditEventsRefs,
      })
    >;
typedef $$ShiftsTableCreateCompanionBuilder = ShiftsCompanion Function({
  required String id,
  required String outletId,
  Value<String?> operatorAccountId,
  required String employeeName,
  required DateTime startedAt,
  Value<DateTime?> endedAt,
  Value<String> status,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$ShiftsTableUpdateCompanionBuilder = ShiftsCompanion Function({
  Value<String> id,
  Value<String> outletId,
  Value<String?> operatorAccountId,
  Value<String> employeeName,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<String> status,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$ShiftsTableReferences
    extends BaseReferences<_$AppDatabase, $ShiftsTable, Shift> {
  $$ShiftsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OutletsTable _outletIdTable(_$AppDatabase db) =>
      db.outlets.createAlias('shifts__outlet_id__outlets__id');

  $$OutletsTableProcessedTableManager get outletId {
    final $_column = $_itemColumn<String>('outlet_id')!;

    final manager = $$OutletsTableTableManager(
      $_db,
      $_db.outlets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_outletIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ShiftNozzleAssignmentsTable,
    List<ShiftNozzleAssignment>
  >
  _shiftNozzleAssignmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.shiftNozzleAssignments,
        aliasName: 'shifts__id__shift_nozzle_assignments__shift_id',
      );

  $$ShiftNozzleAssignmentsTableProcessedTableManager
  get shiftNozzleAssignmentsRefs {
    final manager = $$ShiftNozzleAssignmentsTableTableManager(
      $_db,
      $_db.shiftNozzleAssignments,
    ).filter((f) => f.shiftId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _shiftNozzleAssignmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NozzleReadingsTable, List<NozzleReading>>
  _nozzleReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.nozzleReadings,
    aliasName: 'shifts__id__nozzle_readings__shift_id',
  );

  $$NozzleReadingsTableProcessedTableManager get nozzleReadingsRefs {
    final manager = $$NozzleReadingsTableTableManager(
      $_db,
      $_db.nozzleReadings,
    ).filter((f) => f.shiftId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_nozzleReadingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ShiftOperatorMappingEventsTable,
    List<ShiftOperatorMappingEvent>
  >
  _shiftOperatorMappingEventsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.shiftOperatorMappingEvents,
        aliasName: 'shifts__id__shift_operator_mapping_events__shift_id',
      );

  $$ShiftOperatorMappingEventsTableProcessedTableManager
  get shiftOperatorMappingEventsRefs {
    final manager = $$ShiftOperatorMappingEventsTableTableManager(
      $_db,
      $_db.shiftOperatorMappingEvents,
    ).filter((f) => f.shiftId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _shiftOperatorMappingEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ShiftsTableFilterComposer
    extends Composer<_$AppDatabase, $ShiftsTable> {
  $$ShiftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operatorAccountId => $composableBuilder(
    column: $table.operatorAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get employeeName => $composableBuilder(
    column: $table.employeeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$OutletsTableFilterComposer get outletId {
    final $$OutletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableFilterComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> shiftNozzleAssignmentsRefs(
    Expression<bool> Function($$ShiftNozzleAssignmentsTableFilterComposer f) f,
  ) {
    final $$ShiftNozzleAssignmentsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shiftNozzleAssignments,
          getReferencedColumn: (t) => t.shiftId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShiftNozzleAssignmentsTableFilterComposer(
                $db: $db,
                $table: $db.shiftNozzleAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> nozzleReadingsRefs(
    Expression<bool> Function($$NozzleReadingsTableFilterComposer f) f,
  ) {
    final $$NozzleReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzleReadings,
      getReferencedColumn: (t) => t.shiftId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzleReadingsTableFilterComposer(
            $db: $db,
            $table: $db.nozzleReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> shiftOperatorMappingEventsRefs(
    Expression<bool> Function($$ShiftOperatorMappingEventsTableFilterComposer f)
    f,
  ) {
    final $$ShiftOperatorMappingEventsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shiftOperatorMappingEvents,
          getReferencedColumn: (t) => t.shiftId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShiftOperatorMappingEventsTableFilterComposer(
                $db: $db,
                $table: $db.shiftOperatorMappingEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ShiftsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShiftsTable> {
  $$ShiftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operatorAccountId => $composableBuilder(
    column: $table.operatorAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get employeeName => $composableBuilder(
    column: $table.employeeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$OutletsTableOrderingComposer get outletId {
    final $$OutletsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableOrderingComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShiftsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShiftsTable> {
  $$ShiftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get operatorAccountId => $composableBuilder(
    column: $table.operatorAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get employeeName => $composableBuilder(
    column: $table.employeeName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$OutletsTableAnnotationComposer get outletId {
    final $$OutletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableAnnotationComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> shiftNozzleAssignmentsRefs<T extends Object>(
    Expression<T> Function($$ShiftNozzleAssignmentsTableAnnotationComposer a) f,
  ) {
    final $$ShiftNozzleAssignmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shiftNozzleAssignments,
          getReferencedColumn: (t) => t.shiftId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShiftNozzleAssignmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.shiftNozzleAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> nozzleReadingsRefs<T extends Object>(
    Expression<T> Function($$NozzleReadingsTableAnnotationComposer a) f,
  ) {
    final $$NozzleReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nozzleReadings,
      getReferencedColumn: (t) => t.shiftId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzleReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzleReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> shiftOperatorMappingEventsRefs<T extends Object>(
    Expression<T> Function(
      $$ShiftOperatorMappingEventsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ShiftOperatorMappingEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shiftOperatorMappingEvents,
          getReferencedColumn: (t) => t.shiftId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShiftOperatorMappingEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.shiftOperatorMappingEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ShiftsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShiftsTable,
          Shift,
          $$ShiftsTableFilterComposer,
          $$ShiftsTableOrderingComposer,
          $$ShiftsTableAnnotationComposer,
          $$ShiftsTableCreateCompanionBuilder,
          $$ShiftsTableUpdateCompanionBuilder,
          (Shift, $$ShiftsTableReferences),
          Shift,
          PrefetchHooks Function({
            bool outletId,
            bool shiftNozzleAssignmentsRefs,
            bool nozzleReadingsRefs,
            bool shiftOperatorMappingEventsRefs,
          })
        > {
  $$ShiftsTableTableManager(_$AppDatabase db, $ShiftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShiftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShiftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShiftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String?> operatorAccountId = const Value.absent(),
                Value<String> employeeName = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShiftsCompanion(
                id: id,
                outletId: outletId,
                operatorAccountId: operatorAccountId,
                employeeName: employeeName,
                startedAt: startedAt,
                endedAt: endedAt,
                status: status,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                Value<String?> operatorAccountId = const Value.absent(),
                required String employeeName,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ShiftsCompanion.insert(
                id: id,
                outletId: outletId,
                operatorAccountId: operatorAccountId,
                employeeName: employeeName,
                startedAt: startedAt,
                endedAt: endedAt,
                status: status,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShiftsTable, Shift>(table),
                  $$ShiftsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                outletId = false,
                shiftNozzleAssignmentsRefs = false,
                nozzleReadingsRefs = false,
                shiftOperatorMappingEventsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (shiftNozzleAssignmentsRefs) db.shiftNozzleAssignments,
                    if (nozzleReadingsRefs) db.nozzleReadings,
                    if (shiftOperatorMappingEventsRefs)
                      db.shiftOperatorMappingEvents,
                  ],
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
                        if (outletId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.outletId,
                            referencedTable: $$ShiftsTableReferences
                                ._outletIdTable(db),
                            referencedColumn: $$ShiftsTableReferences
                                ._outletIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (shiftNozzleAssignmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Shift,
                          $ShiftsTable,
                          ShiftNozzleAssignment,
                          $ShiftNozzleAssignmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ShiftsTableReferences
                              ._shiftNozzleAssignmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ShiftsTableReferences(
                                db,
                                table,
                                p0,
                              ).shiftNozzleAssignmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'shift_id',
                          typedResults: items,
                        ),
                      if (nozzleReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Shift,
                          $ShiftsTable,
                          NozzleReading,
                          $NozzleReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ShiftsTableReferences
                              ._nozzleReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ShiftsTableReferences(
                                db,
                                table,
                                p0,
                              ).nozzleReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'shift_id',
                          typedResults: items,
                        ),
                      if (shiftOperatorMappingEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          Shift,
                          $ShiftsTable,
                          ShiftOperatorMappingEvent,
                          $ShiftOperatorMappingEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ShiftsTableReferences
                              ._shiftOperatorMappingEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ShiftsTableReferences(
                                db,
                                table,
                                p0,
                              ).shiftOperatorMappingEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'shift_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ShiftsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShiftsTable,
      Shift,
      $$ShiftsTableFilterComposer,
      $$ShiftsTableOrderingComposer,
      $$ShiftsTableAnnotationComposer,
      $$ShiftsTableCreateCompanionBuilder,
      $$ShiftsTableUpdateCompanionBuilder,
      (Shift, $$ShiftsTableReferences),
      Shift,
      PrefetchHooks Function({
        bool outletId,
        bool shiftNozzleAssignmentsRefs,
        bool nozzleReadingsRefs,
        bool shiftOperatorMappingEventsRefs,
      })
    >;
typedef $$ShiftNozzleAssignmentsTableCreateCompanionBuilder =
    ShiftNozzleAssignmentsCompanion Function({
      required String id,
      required String shiftId,
      required String nozzleId,
      required DateTime assignedAt,
      Value<int> rowid,
    });
typedef $$ShiftNozzleAssignmentsTableUpdateCompanionBuilder =
    ShiftNozzleAssignmentsCompanion Function({
      Value<String> id,
      Value<String> shiftId,
      Value<String> nozzleId,
      Value<DateTime> assignedAt,
      Value<int> rowid,
    });

final class $$ShiftNozzleAssignmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ShiftNozzleAssignmentsTable,
          ShiftNozzleAssignment
        > {
  $$ShiftNozzleAssignmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ShiftsTable _shiftIdTable(_$AppDatabase db) =>
      db.shifts.createAlias('shift_nozzle_assignments__shift_id__shifts__id');

  $$ShiftsTableProcessedTableManager get shiftId {
    final $_column = $_itemColumn<String>('shift_id')!;

    final manager = $$ShiftsTableTableManager(
      $_db,
      $_db.shifts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shiftIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $NozzlesTable _nozzleIdTable(_$AppDatabase db) => db.nozzles
      .createAlias('shift_nozzle_assignments__nozzle_id__nozzles__id');

  $$NozzlesTableProcessedTableManager get nozzleId {
    final $_column = $_itemColumn<String>('nozzle_id')!;

    final manager = $$NozzlesTableTableManager(
      $_db,
      $_db.nozzles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_nozzleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ShiftNozzleAssignmentsTableFilterComposer
    extends Composer<_$AppDatabase, $ShiftNozzleAssignmentsTable> {
  $$ShiftNozzleAssignmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get assignedAt => $composableBuilder(
    column: $table.assignedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ShiftsTableFilterComposer get shiftId {
    final $$ShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableFilterComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NozzlesTableFilterComposer get nozzleId {
    final $$NozzlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nozzleId,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableFilterComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShiftNozzleAssignmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShiftNozzleAssignmentsTable> {
  $$ShiftNozzleAssignmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get assignedAt => $composableBuilder(
    column: $table.assignedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ShiftsTableOrderingComposer get shiftId {
    final $$ShiftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableOrderingComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NozzlesTableOrderingComposer get nozzleId {
    final $$NozzlesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nozzleId,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableOrderingComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShiftNozzleAssignmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShiftNozzleAssignmentsTable> {
  $$ShiftNozzleAssignmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get assignedAt => $composableBuilder(
    column: $table.assignedAt,
    builder: (column) => column,
  );

  $$ShiftsTableAnnotationComposer get shiftId {
    final $$ShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NozzlesTableAnnotationComposer get nozzleId {
    final $$NozzlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nozzleId,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShiftNozzleAssignmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShiftNozzleAssignmentsTable,
          ShiftNozzleAssignment,
          $$ShiftNozzleAssignmentsTableFilterComposer,
          $$ShiftNozzleAssignmentsTableOrderingComposer,
          $$ShiftNozzleAssignmentsTableAnnotationComposer,
          $$ShiftNozzleAssignmentsTableCreateCompanionBuilder,
          $$ShiftNozzleAssignmentsTableUpdateCompanionBuilder,
          (ShiftNozzleAssignment, $$ShiftNozzleAssignmentsTableReferences),
          ShiftNozzleAssignment,
          PrefetchHooks Function({bool shiftId, bool nozzleId})
        > {
  $$ShiftNozzleAssignmentsTableTableManager(
    _$AppDatabase db,
    $ShiftNozzleAssignmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShiftNozzleAssignmentsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ShiftNozzleAssignmentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ShiftNozzleAssignmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> shiftId = const Value.absent(),
                Value<String> nozzleId = const Value.absent(),
                Value<DateTime> assignedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShiftNozzleAssignmentsCompanion(
                id: id,
                shiftId: shiftId,
                nozzleId: nozzleId,
                assignedAt: assignedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String shiftId,
                required String nozzleId,
                required DateTime assignedAt,
                Value<int> rowid = const Value.absent(),
              }) => ShiftNozzleAssignmentsCompanion.insert(
                id: id,
                shiftId: shiftId,
                nozzleId: nozzleId,
                assignedAt: assignedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ShiftNozzleAssignmentsTable,
                    ShiftNozzleAssignment
                  >(table),
                  $$ShiftNozzleAssignmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({shiftId = false, nozzleId = false}) {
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
                    if (shiftId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.shiftId,
                        referencedTable: $$ShiftNozzleAssignmentsTableReferences
                            ._shiftIdTable(db),
                        referencedColumn:
                            $$ShiftNozzleAssignmentsTableReferences
                                ._shiftIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (nozzleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.nozzleId,
                        referencedTable: $$ShiftNozzleAssignmentsTableReferences
                            ._nozzleIdTable(db),
                        referencedColumn:
                            $$ShiftNozzleAssignmentsTableReferences
                                ._nozzleIdTable(db)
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

typedef $$ShiftNozzleAssignmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShiftNozzleAssignmentsTable,
      ShiftNozzleAssignment,
      $$ShiftNozzleAssignmentsTableFilterComposer,
      $$ShiftNozzleAssignmentsTableOrderingComposer,
      $$ShiftNozzleAssignmentsTableAnnotationComposer,
      $$ShiftNozzleAssignmentsTableCreateCompanionBuilder,
      $$ShiftNozzleAssignmentsTableUpdateCompanionBuilder,
      (ShiftNozzleAssignment, $$ShiftNozzleAssignmentsTableReferences),
      ShiftNozzleAssignment,
      PrefetchHooks Function({bool shiftId, bool nozzleId})
    >;
typedef $$NozzleReadingsTableCreateCompanionBuilder =
    NozzleReadingsCompanion Function({
      required String id,
      required String outletId,
      required String nozzleId,
      Value<String?> shiftId,
      Value<String?> productId,
      Value<String?> recordedByAccountId,
      required int openingMilliLitres,
      required int closingMilliLitres,
      required int ordinaryTestingDispensedMilliLitres,
      required int ordinaryTestingReturnedMilliLitres,
      required int densityTestingDispensedMilliLitres,
      required int densityTestingReturnedMilliLitres,
      required int fuelPricePaisePerLitre,
      required int netSalesMilliLitres,
      required int salesAmountPaise,
      required DateTime recordedAt,
      Value<int> rowid,
    });
typedef $$NozzleReadingsTableUpdateCompanionBuilder =
    NozzleReadingsCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> nozzleId,
      Value<String?> shiftId,
      Value<String?> productId,
      Value<String?> recordedByAccountId,
      Value<int> openingMilliLitres,
      Value<int> closingMilliLitres,
      Value<int> ordinaryTestingDispensedMilliLitres,
      Value<int> ordinaryTestingReturnedMilliLitres,
      Value<int> densityTestingDispensedMilliLitres,
      Value<int> densityTestingReturnedMilliLitres,
      Value<int> fuelPricePaisePerLitre,
      Value<int> netSalesMilliLitres,
      Value<int> salesAmountPaise,
      Value<DateTime> recordedAt,
      Value<int> rowid,
    });

final class $$NozzleReadingsTableReferences
    extends BaseReferences<_$AppDatabase, $NozzleReadingsTable, NozzleReading> {
  $$NozzleReadingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $OutletsTable _outletIdTable(_$AppDatabase db) =>
      db.outlets.createAlias('nozzle_readings__outlet_id__outlets__id');

  $$OutletsTableProcessedTableManager get outletId {
    final $_column = $_itemColumn<String>('outlet_id')!;

    final manager = $$OutletsTableTableManager(
      $_db,
      $_db.outlets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_outletIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $NozzlesTable _nozzleIdTable(_$AppDatabase db) =>
      db.nozzles.createAlias('nozzle_readings__nozzle_id__nozzles__id');

  $$NozzlesTableProcessedTableManager get nozzleId {
    final $_column = $_itemColumn<String>('nozzle_id')!;

    final manager = $$NozzlesTableTableManager(
      $_db,
      $_db.nozzles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_nozzleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ShiftsTable _shiftIdTable(_$AppDatabase db) =>
      db.shifts.createAlias('nozzle_readings__shift_id__shifts__id');

  $$ShiftsTableProcessedTableManager? get shiftId {
    final $_column = $_itemColumn<String>('shift_id');
    if ($_column == null) return null;
    final manager = $$ShiftsTableTableManager(
      $_db,
      $_db.shifts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shiftIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('nozzle_readings__product_id__products__id');

  $$ProductsTableProcessedTableManager? get productId {
    final $_column = $_itemColumn<String>('product_id');
    if ($_column == null) return null;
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

class $$NozzleReadingsTableFilterComposer
    extends Composer<_$AppDatabase, $NozzleReadingsTable> {
  $$NozzleReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordedByAccountId => $composableBuilder(
    column: $table.recordedByAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get openingMilliLitres => $composableBuilder(
    column: $table.openingMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get closingMilliLitres => $composableBuilder(
    column: $table.closingMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordinaryTestingDispensedMilliLitres =>
      $composableBuilder(
        column: $table.ordinaryTestingDispensedMilliLitres,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get ordinaryTestingReturnedMilliLitres =>
      $composableBuilder(
        column: $table.ordinaryTestingReturnedMilliLitres,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get densityTestingDispensedMilliLitres =>
      $composableBuilder(
        column: $table.densityTestingDispensedMilliLitres,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get densityTestingReturnedMilliLitres =>
      $composableBuilder(
        column: $table.densityTestingReturnedMilliLitres,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get fuelPricePaisePerLitre => $composableBuilder(
    column: $table.fuelPricePaisePerLitre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netSalesMilliLitres => $composableBuilder(
    column: $table.netSalesMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get salesAmountPaise => $composableBuilder(
    column: $table.salesAmountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$OutletsTableFilterComposer get outletId {
    final $$OutletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableFilterComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NozzlesTableFilterComposer get nozzleId {
    final $$NozzlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nozzleId,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableFilterComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ShiftsTableFilterComposer get shiftId {
    final $$ShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableFilterComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

class $$NozzleReadingsTableOrderingComposer
    extends Composer<_$AppDatabase, $NozzleReadingsTable> {
  $$NozzleReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordedByAccountId => $composableBuilder(
    column: $table.recordedByAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get openingMilliLitres => $composableBuilder(
    column: $table.openingMilliLitres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get closingMilliLitres => $composableBuilder(
    column: $table.closingMilliLitres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordinaryTestingDispensedMilliLitres =>
      $composableBuilder(
        column: $table.ordinaryTestingDispensedMilliLitres,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get ordinaryTestingReturnedMilliLitres =>
      $composableBuilder(
        column: $table.ordinaryTestingReturnedMilliLitres,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get densityTestingDispensedMilliLitres =>
      $composableBuilder(
        column: $table.densityTestingDispensedMilliLitres,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get densityTestingReturnedMilliLitres =>
      $composableBuilder(
        column: $table.densityTestingReturnedMilliLitres,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get fuelPricePaisePerLitre => $composableBuilder(
    column: $table.fuelPricePaisePerLitre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netSalesMilliLitres => $composableBuilder(
    column: $table.netSalesMilliLitres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get salesAmountPaise => $composableBuilder(
    column: $table.salesAmountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$OutletsTableOrderingComposer get outletId {
    final $$OutletsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableOrderingComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NozzlesTableOrderingComposer get nozzleId {
    final $$NozzlesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nozzleId,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableOrderingComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ShiftsTableOrderingComposer get shiftId {
    final $$ShiftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableOrderingComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

class $$NozzleReadingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NozzleReadingsTable> {
  $$NozzleReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get recordedByAccountId => $composableBuilder(
    column: $table.recordedByAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get openingMilliLitres => $composableBuilder(
    column: $table.openingMilliLitres,
    builder: (column) => column,
  );

  GeneratedColumn<int> get closingMilliLitres => $composableBuilder(
    column: $table.closingMilliLitres,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ordinaryTestingDispensedMilliLitres =>
      $composableBuilder(
        column: $table.ordinaryTestingDispensedMilliLitres,
        builder: (column) => column,
      );

  GeneratedColumn<int> get ordinaryTestingReturnedMilliLitres =>
      $composableBuilder(
        column: $table.ordinaryTestingReturnedMilliLitres,
        builder: (column) => column,
      );

  GeneratedColumn<int> get densityTestingDispensedMilliLitres =>
      $composableBuilder(
        column: $table.densityTestingDispensedMilliLitres,
        builder: (column) => column,
      );

  GeneratedColumn<int> get densityTestingReturnedMilliLitres =>
      $composableBuilder(
        column: $table.densityTestingReturnedMilliLitres,
        builder: (column) => column,
      );

  GeneratedColumn<int> get fuelPricePaisePerLitre => $composableBuilder(
    column: $table.fuelPricePaisePerLitre,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netSalesMilliLitres => $composableBuilder(
    column: $table.netSalesMilliLitres,
    builder: (column) => column,
  );

  GeneratedColumn<int> get salesAmountPaise => $composableBuilder(
    column: $table.salesAmountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  $$OutletsTableAnnotationComposer get outletId {
    final $$OutletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableAnnotationComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NozzlesTableAnnotationComposer get nozzleId {
    final $$NozzlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nozzleId,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ShiftsTableAnnotationComposer get shiftId {
    final $$ShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

class $$NozzleReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NozzleReadingsTable,
          NozzleReading,
          $$NozzleReadingsTableFilterComposer,
          $$NozzleReadingsTableOrderingComposer,
          $$NozzleReadingsTableAnnotationComposer,
          $$NozzleReadingsTableCreateCompanionBuilder,
          $$NozzleReadingsTableUpdateCompanionBuilder,
          (NozzleReading, $$NozzleReadingsTableReferences),
          NozzleReading,
          PrefetchHooks Function({
            bool outletId,
            bool nozzleId,
            bool shiftId,
            bool productId,
          })
        > {
  $$NozzleReadingsTableTableManager(
    _$AppDatabase db,
    $NozzleReadingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NozzleReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NozzleReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NozzleReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> nozzleId = const Value.absent(),
                Value<String?> shiftId = const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<String?> recordedByAccountId = const Value.absent(),
                Value<int> openingMilliLitres = const Value.absent(),
                Value<int> closingMilliLitres = const Value.absent(),
                Value<int> ordinaryTestingDispensedMilliLitres =
                    const Value.absent(),
                Value<int> ordinaryTestingReturnedMilliLitres =
                    const Value.absent(),
                Value<int> densityTestingDispensedMilliLitres =
                    const Value.absent(),
                Value<int> densityTestingReturnedMilliLitres =
                    const Value.absent(),
                Value<int> fuelPricePaisePerLitre = const Value.absent(),
                Value<int> netSalesMilliLitres = const Value.absent(),
                Value<int> salesAmountPaise = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NozzleReadingsCompanion(
                id: id,
                outletId: outletId,
                nozzleId: nozzleId,
                shiftId: shiftId,
                productId: productId,
                recordedByAccountId: recordedByAccountId,
                openingMilliLitres: openingMilliLitres,
                closingMilliLitres: closingMilliLitres,
                ordinaryTestingDispensedMilliLitres:
                    ordinaryTestingDispensedMilliLitres,
                ordinaryTestingReturnedMilliLitres:
                    ordinaryTestingReturnedMilliLitres,
                densityTestingDispensedMilliLitres:
                    densityTestingDispensedMilliLitres,
                densityTestingReturnedMilliLitres:
                    densityTestingReturnedMilliLitres,
                fuelPricePaisePerLitre: fuelPricePaisePerLitre,
                netSalesMilliLitres: netSalesMilliLitres,
                salesAmountPaise: salesAmountPaise,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String nozzleId,
                Value<String?> shiftId = const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<String?> recordedByAccountId = const Value.absent(),
                required int openingMilliLitres,
                required int closingMilliLitres,
                required int ordinaryTestingDispensedMilliLitres,
                required int ordinaryTestingReturnedMilliLitres,
                required int densityTestingDispensedMilliLitres,
                required int densityTestingReturnedMilliLitres,
                required int fuelPricePaisePerLitre,
                required int netSalesMilliLitres,
                required int salesAmountPaise,
                required DateTime recordedAt,
                Value<int> rowid = const Value.absent(),
              }) => NozzleReadingsCompanion.insert(
                id: id,
                outletId: outletId,
                nozzleId: nozzleId,
                shiftId: shiftId,
                productId: productId,
                recordedByAccountId: recordedByAccountId,
                openingMilliLitres: openingMilliLitres,
                closingMilliLitres: closingMilliLitres,
                ordinaryTestingDispensedMilliLitres:
                    ordinaryTestingDispensedMilliLitres,
                ordinaryTestingReturnedMilliLitres:
                    ordinaryTestingReturnedMilliLitres,
                densityTestingDispensedMilliLitres:
                    densityTestingDispensedMilliLitres,
                densityTestingReturnedMilliLitres:
                    densityTestingReturnedMilliLitres,
                fuelPricePaisePerLitre: fuelPricePaisePerLitre,
                netSalesMilliLitres: netSalesMilliLitres,
                salesAmountPaise: salesAmountPaise,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NozzleReadingsTable, NozzleReading>(table),
                  $$NozzleReadingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                outletId = false,
                nozzleId = false,
                shiftId = false,
                productId = false,
              }) {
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
                        if (outletId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.outletId,
                            referencedTable: $$NozzleReadingsTableReferences
                                ._outletIdTable(db),
                            referencedColumn: $$NozzleReadingsTableReferences
                                ._outletIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (nozzleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.nozzleId,
                            referencedTable: $$NozzleReadingsTableReferences
                                ._nozzleIdTable(db),
                            referencedColumn: $$NozzleReadingsTableReferences
                                ._nozzleIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (shiftId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.shiftId,
                            referencedTable: $$NozzleReadingsTableReferences
                                ._shiftIdTable(db),
                            referencedColumn: $$NozzleReadingsTableReferences
                                ._shiftIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$NozzleReadingsTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$NozzleReadingsTableReferences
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

typedef $$NozzleReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NozzleReadingsTable,
      NozzleReading,
      $$NozzleReadingsTableFilterComposer,
      $$NozzleReadingsTableOrderingComposer,
      $$NozzleReadingsTableAnnotationComposer,
      $$NozzleReadingsTableCreateCompanionBuilder,
      $$NozzleReadingsTableUpdateCompanionBuilder,
      (NozzleReading, $$NozzleReadingsTableReferences),
      NozzleReading,
      PrefetchHooks Function({
        bool outletId,
        bool nozzleId,
        bool shiftId,
        bool productId,
      })
    >;
typedef $$AccountAuditEventsTableCreateCompanionBuilder =
    AccountAuditEventsCompanion Function({
      required String id,
      required String accountId,
      required String actorAccountId,
      required String eventType,
      required DateTime occurredAt,
      Value<String?> details,
      Value<int> rowid,
    });
typedef $$AccountAuditEventsTableUpdateCompanionBuilder =
    AccountAuditEventsCompanion Function({
      Value<String> id,
      Value<String> accountId,
      Value<String> actorAccountId,
      Value<String> eventType,
      Value<DateTime> occurredAt,
      Value<String?> details,
      Value<int> rowid,
    });

final class $$AccountAuditEventsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AccountAuditEventsTable,
          AccountAuditEvent
        > {
  $$AccountAuditEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('account_audit_events__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<String>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _actorAccountIdTable(_$AppDatabase db) => db.accounts
      .createAlias('account_audit_events__actor_account_id__accounts__id');

  $$AccountsTableProcessedTableManager get actorAccountId {
    final $_column = $_itemColumn<String>('actor_account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actorAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AccountAuditEventsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountAuditEventsTable> {
  $$AccountAuditEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get actorAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountAuditEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountAuditEventsTable> {
  $$AccountAuditEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get actorAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountAuditEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountAuditEventsTable> {
  $$AccountAuditEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get actorAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountAuditEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountAuditEventsTable,
          AccountAuditEvent,
          $$AccountAuditEventsTableFilterComposer,
          $$AccountAuditEventsTableOrderingComposer,
          $$AccountAuditEventsTableAnnotationComposer,
          $$AccountAuditEventsTableCreateCompanionBuilder,
          $$AccountAuditEventsTableUpdateCompanionBuilder,
          (AccountAuditEvent, $$AccountAuditEventsTableReferences),
          AccountAuditEvent,
          PrefetchHooks Function({bool accountId, bool actorAccountId})
        > {
  $$AccountAuditEventsTableTableManager(
    _$AppDatabase db,
    $AccountAuditEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountAuditEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountAuditEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountAuditEventsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> accountId = const Value.absent(),
                Value<String> actorAccountId = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<String?> details = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountAuditEventsCompanion(
                id: id,
                accountId: accountId,
                actorAccountId: actorAccountId,
                eventType: eventType,
                occurredAt: occurredAt,
                details: details,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String accountId,
                required String actorAccountId,
                required String eventType,
                required DateTime occurredAt,
                Value<String?> details = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountAuditEventsCompanion.insert(
                id: id,
                accountId: accountId,
                actorAccountId: actorAccountId,
                eventType: eventType,
                occurredAt: occurredAt,
                details: details,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountAuditEventsTable, AccountAuditEvent>(
                    table,
                  ),
                  $$AccountAuditEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false, actorAccountId = false}) {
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
                    if (accountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.accountId,
                        referencedTable: $$AccountAuditEventsTableReferences
                            ._accountIdTable(db),
                        referencedColumn: $$AccountAuditEventsTableReferences
                            ._accountIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (actorAccountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.actorAccountId,
                        referencedTable: $$AccountAuditEventsTableReferences
                            ._actorAccountIdTable(db),
                        referencedColumn: $$AccountAuditEventsTableReferences
                            ._actorAccountIdTable(db)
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

typedef $$AccountAuditEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountAuditEventsTable,
      AccountAuditEvent,
      $$AccountAuditEventsTableFilterComposer,
      $$AccountAuditEventsTableOrderingComposer,
      $$AccountAuditEventsTableAnnotationComposer,
      $$AccountAuditEventsTableCreateCompanionBuilder,
      $$AccountAuditEventsTableUpdateCompanionBuilder,
      (AccountAuditEvent, $$AccountAuditEventsTableReferences),
      AccountAuditEvent,
      PrefetchHooks Function({bool accountId, bool actorAccountId})
    >;
typedef $$ProductPricesTableCreateCompanionBuilder =
    ProductPricesCompanion Function({
      required String id,
      required String outletId,
      required String productId,
      required int pricePaisePerLitre,
      required DateTime effectiveAt,
      required String actorAccountId,
      Value<int> rowid,
    });
typedef $$ProductPricesTableUpdateCompanionBuilder =
    ProductPricesCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> productId,
      Value<int> pricePaisePerLitre,
      Value<DateTime> effectiveAt,
      Value<String> actorAccountId,
      Value<int> rowid,
    });

final class $$ProductPricesTableReferences
    extends BaseReferences<_$AppDatabase, $ProductPricesTable, ProductPrice> {
  $$ProductPricesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $OutletsTable _outletIdTable(_$AppDatabase db) =>
      db.outlets.createAlias('product_prices__outlet_id__outlets__id');

  $$OutletsTableProcessedTableManager get outletId {
    final $_column = $_itemColumn<String>('outlet_id')!;

    final manager = $$OutletsTableTableManager(
      $_db,
      $_db.outlets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_outletIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('product_prices__product_id__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<String>('product_id')!;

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

  static $AccountsTable _actorAccountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('product_prices__actor_account_id__accounts__id');

  $$AccountsTableProcessedTableManager get actorAccountId {
    final $_column = $_itemColumn<String>('actor_account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actorAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProductPricesTableFilterComposer
    extends Composer<_$AppDatabase, $ProductPricesTable> {
  $$ProductPricesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pricePaisePerLitre => $composableBuilder(
    column: $table.pricePaisePerLitre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveAt => $composableBuilder(
    column: $table.effectiveAt,
    builder: (column) => ColumnFilters(column),
  );

  $$OutletsTableFilterComposer get outletId {
    final $$OutletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableFilterComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$AccountsTableFilterComposer get actorAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductPricesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductPricesTable> {
  $$ProductPricesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pricePaisePerLitre => $composableBuilder(
    column: $table.pricePaisePerLitre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveAt => $composableBuilder(
    column: $table.effectiveAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$OutletsTableOrderingComposer get outletId {
    final $$OutletsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableOrderingComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$AccountsTableOrderingComposer get actorAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductPricesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductPricesTable> {
  $$ProductPricesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get pricePaisePerLitre => $composableBuilder(
    column: $table.pricePaisePerLitre,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get effectiveAt => $composableBuilder(
    column: $table.effectiveAt,
    builder: (column) => column,
  );

  $$OutletsTableAnnotationComposer get outletId {
    final $$OutletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableAnnotationComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$AccountsTableAnnotationComposer get actorAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductPricesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductPricesTable,
          ProductPrice,
          $$ProductPricesTableFilterComposer,
          $$ProductPricesTableOrderingComposer,
          $$ProductPricesTableAnnotationComposer,
          $$ProductPricesTableCreateCompanionBuilder,
          $$ProductPricesTableUpdateCompanionBuilder,
          (ProductPrice, $$ProductPricesTableReferences),
          ProductPrice,
          PrefetchHooks Function({
            bool outletId,
            bool productId,
            bool actorAccountId,
          })
        > {
  $$ProductPricesTableTableManager(_$AppDatabase db, $ProductPricesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductPricesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductPricesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductPricesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> productId = const Value.absent(),
                Value<int> pricePaisePerLitre = const Value.absent(),
                Value<DateTime> effectiveAt = const Value.absent(),
                Value<String> actorAccountId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductPricesCompanion(
                id: id,
                outletId: outletId,
                productId: productId,
                pricePaisePerLitre: pricePaisePerLitre,
                effectiveAt: effectiveAt,
                actorAccountId: actorAccountId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String productId,
                required int pricePaisePerLitre,
                required DateTime effectiveAt,
                required String actorAccountId,
                Value<int> rowid = const Value.absent(),
              }) => ProductPricesCompanion.insert(
                id: id,
                outletId: outletId,
                productId: productId,
                pricePaisePerLitre: pricePaisePerLitre,
                effectiveAt: effectiveAt,
                actorAccountId: actorAccountId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductPricesTable, ProductPrice>(table),
                  $$ProductPricesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({outletId = false, productId = false, actorAccountId = false}) {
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
                        if (outletId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.outletId,
                            referencedTable: $$ProductPricesTableReferences
                                ._outletIdTable(db),
                            referencedColumn: $$ProductPricesTableReferences
                                ._outletIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$ProductPricesTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$ProductPricesTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (actorAccountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.actorAccountId,
                            referencedTable: $$ProductPricesTableReferences
                                ._actorAccountIdTable(db),
                            referencedColumn: $$ProductPricesTableReferences
                                ._actorAccountIdTable(db)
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

typedef $$ProductPricesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductPricesTable,
      ProductPrice,
      $$ProductPricesTableFilterComposer,
      $$ProductPricesTableOrderingComposer,
      $$ProductPricesTableAnnotationComposer,
      $$ProductPricesTableCreateCompanionBuilder,
      $$ProductPricesTableUpdateCompanionBuilder,
      (ProductPrice, $$ProductPricesTableReferences),
      ProductPrice,
      PrefetchHooks Function({
        bool outletId,
        bool productId,
        bool actorAccountId,
      })
    >;
typedef $$TanksTableCreateCompanionBuilder = TanksCompanion Function({
  required String id,
  required String outletId,
  required int tankNumber,
  required String productId,
  required String productCategory,
  required int capacityMilliLitres,
  Value<bool> isActive,
  required String createdByAccountId,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$TanksTableUpdateCompanionBuilder = TanksCompanion Function({
  Value<String> id,
  Value<String> outletId,
  Value<int> tankNumber,
  Value<String> productId,
  Value<String> productCategory,
  Value<int> capacityMilliLitres,
  Value<bool> isActive,
  Value<String> createdByAccountId,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$TanksTableReferences
    extends BaseReferences<_$AppDatabase, $TanksTable, Tank> {
  $$TanksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OutletsTable _outletIdTable(_$AppDatabase db) =>
      db.outlets.createAlias('tanks__outlet_id__outlets__id');

  $$OutletsTableProcessedTableManager get outletId {
    final $_column = $_itemColumn<String>('outlet_id')!;

    final manager = $$OutletsTableTableManager(
      $_db,
      $_db.outlets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_outletIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('tanks__product_id__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<String>('product_id')!;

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

  static $AccountsTable _createdByAccountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('tanks__created_by_account_id__accounts__id');

  $$AccountsTableProcessedTableManager get createdByAccountId {
    final $_column = $_itemColumn<String>('created_by_account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_createdByAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $CalibrationVersionsTable,
    List<CalibrationVersion>
  >
  _calibrationVersionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.calibrationVersions,
        aliasName: 'tanks__id__calibration_versions__tank_id',
      );

  $$CalibrationVersionsTableProcessedTableManager get calibrationVersionsRefs {
    final manager = $$CalibrationVersionsTableTableManager(
      $_db,
      $_db.calibrationVersions,
    ).filter((f) => f.tankId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _calibrationVersionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CurrentTankCalibrationsTable,
    List<CurrentTankCalibration>
  >
  _currentTankCalibrationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.currentTankCalibrations,
        aliasName: 'tanks__id__current_tank_calibrations__tank_id',
      );

  $$CurrentTankCalibrationsTableProcessedTableManager
  get currentTankCalibrationsRefs {
    final manager = $$CurrentTankCalibrationsTableTableManager(
      $_db,
      $_db.currentTankCalibrations,
    ).filter((f) => f.tankId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _currentTankCalibrationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DipReadingsTable, List<DipReading>>
  _dipReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dipReadings,
    aliasName: 'tanks__id__dip_readings__tank_id',
  );

  $$DipReadingsTableProcessedTableManager get dipReadingsRefs {
    final manager = $$DipReadingsTableTableManager(
      $_db,
      $_db.dipReadings,
    ).filter((f) => f.tankId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_dipReadingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TankAuditEventsTable, List<TankAuditEvent>>
  _tankAuditEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tankAuditEvents,
    aliasName: 'tanks__id__tank_audit_events__tank_id',
  );

  $$TankAuditEventsTableProcessedTableManager get tankAuditEventsRefs {
    final manager = $$TankAuditEventsTableTableManager(
      $_db,
      $_db.tankAuditEvents,
    ).filter((f) => f.tankId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _tankAuditEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TanksTableFilterComposer extends Composer<_$AppDatabase, $TanksTable> {
  $$TanksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tankNumber => $composableBuilder(
    column: $table.tankNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productCategory => $composableBuilder(
    column: $table.productCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capacityMilliLitres => $composableBuilder(
    column: $table.capacityMilliLitres,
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

  $$OutletsTableFilterComposer get outletId {
    final $$OutletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableFilterComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$AccountsTableFilterComposer get createdByAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdByAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> calibrationVersionsRefs(
    Expression<bool> Function($$CalibrationVersionsTableFilterComposer f) f,
  ) {
    final $$CalibrationVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.calibrationVersions,
      getReferencedColumn: (t) => t.tankId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalibrationVersionsTableFilterComposer(
            $db: $db,
            $table: $db.calibrationVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> currentTankCalibrationsRefs(
    Expression<bool> Function($$CurrentTankCalibrationsTableFilterComposer f) f,
  ) {
    final $$CurrentTankCalibrationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.currentTankCalibrations,
          getReferencedColumn: (t) => t.tankId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CurrentTankCalibrationsTableFilterComposer(
                $db: $db,
                $table: $db.currentTankCalibrations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> dipReadingsRefs(
    Expression<bool> Function($$DipReadingsTableFilterComposer f) f,
  ) {
    final $$DipReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dipReadings,
      getReferencedColumn: (t) => t.tankId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DipReadingsTableFilterComposer(
            $db: $db,
            $table: $db.dipReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tankAuditEventsRefs(
    Expression<bool> Function($$TankAuditEventsTableFilterComposer f) f,
  ) {
    final $$TankAuditEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tankAuditEvents,
      getReferencedColumn: (t) => t.tankId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TankAuditEventsTableFilterComposer(
            $db: $db,
            $table: $db.tankAuditEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TanksTableOrderingComposer
    extends Composer<_$AppDatabase, $TanksTable> {
  $$TanksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tankNumber => $composableBuilder(
    column: $table.tankNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productCategory => $composableBuilder(
    column: $table.productCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get capacityMilliLitres => $composableBuilder(
    column: $table.capacityMilliLitres,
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

  $$OutletsTableOrderingComposer get outletId {
    final $$OutletsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableOrderingComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$AccountsTableOrderingComposer get createdByAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdByAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TanksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TanksTable> {
  $$TanksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get tankNumber => $composableBuilder(
    column: $table.tankNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get productCategory => $composableBuilder(
    column: $table.productCategory,
    builder: (column) => column,
  );

  GeneratedColumn<int> get capacityMilliLitres => $composableBuilder(
    column: $table.capacityMilliLitres,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$OutletsTableAnnotationComposer get outletId {
    final $$OutletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableAnnotationComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$AccountsTableAnnotationComposer get createdByAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdByAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> calibrationVersionsRefs<T extends Object>(
    Expression<T> Function($$CalibrationVersionsTableAnnotationComposer a) f,
  ) {
    final $$CalibrationVersionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.calibrationVersions,
          getReferencedColumn: (t) => t.tankId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CalibrationVersionsTableAnnotationComposer(
                $db: $db,
                $table: $db.calibrationVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> currentTankCalibrationsRefs<T extends Object>(
    Expression<T> Function($$CurrentTankCalibrationsTableAnnotationComposer a)
    f,
  ) {
    final $$CurrentTankCalibrationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.currentTankCalibrations,
          getReferencedColumn: (t) => t.tankId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CurrentTankCalibrationsTableAnnotationComposer(
                $db: $db,
                $table: $db.currentTankCalibrations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> dipReadingsRefs<T extends Object>(
    Expression<T> Function($$DipReadingsTableAnnotationComposer a) f,
  ) {
    final $$DipReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dipReadings,
      getReferencedColumn: (t) => t.tankId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DipReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.dipReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tankAuditEventsRefs<T extends Object>(
    Expression<T> Function($$TankAuditEventsTableAnnotationComposer a) f,
  ) {
    final $$TankAuditEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tankAuditEvents,
      getReferencedColumn: (t) => t.tankId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TankAuditEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.tankAuditEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TanksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TanksTable,
          Tank,
          $$TanksTableFilterComposer,
          $$TanksTableOrderingComposer,
          $$TanksTableAnnotationComposer,
          $$TanksTableCreateCompanionBuilder,
          $$TanksTableUpdateCompanionBuilder,
          (Tank, $$TanksTableReferences),
          Tank,
          PrefetchHooks Function({
            bool outletId,
            bool productId,
            bool createdByAccountId,
            bool calibrationVersionsRefs,
            bool currentTankCalibrationsRefs,
            bool dipReadingsRefs,
            bool tankAuditEventsRefs,
          })
        > {
  $$TanksTableTableManager(_$AppDatabase db, $TanksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TanksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TanksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TanksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<int> tankNumber = const Value.absent(),
                Value<String> productId = const Value.absent(),
                Value<String> productCategory = const Value.absent(),
                Value<int> capacityMilliLitres = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> createdByAccountId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TanksCompanion(
                id: id,
                outletId: outletId,
                tankNumber: tankNumber,
                productId: productId,
                productCategory: productCategory,
                capacityMilliLitres: capacityMilliLitres,
                isActive: isActive,
                createdByAccountId: createdByAccountId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required int tankNumber,
                required String productId,
                required String productCategory,
                required int capacityMilliLitres,
                Value<bool> isActive = const Value.absent(),
                required String createdByAccountId,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => TanksCompanion.insert(
                id: id,
                outletId: outletId,
                tankNumber: tankNumber,
                productId: productId,
                productCategory: productCategory,
                capacityMilliLitres: capacityMilliLitres,
                isActive: isActive,
                createdByAccountId: createdByAccountId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TanksTable, Tank>(table),
                  $$TanksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                outletId = false,
                productId = false,
                createdByAccountId = false,
                calibrationVersionsRefs = false,
                currentTankCalibrationsRefs = false,
                dipReadingsRefs = false,
                tankAuditEventsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (calibrationVersionsRefs) db.calibrationVersions,
                    if (currentTankCalibrationsRefs) db.currentTankCalibrations,
                    if (dipReadingsRefs) db.dipReadings,
                    if (tankAuditEventsRefs) db.tankAuditEvents,
                  ],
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
                        if (outletId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.outletId,
                            referencedTable: $$TanksTableReferences
                                ._outletIdTable(db),
                            referencedColumn: $$TanksTableReferences
                                ._outletIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$TanksTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$TanksTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (createdByAccountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.createdByAccountId,
                            referencedTable: $$TanksTableReferences
                                ._createdByAccountIdTable(db),
                            referencedColumn: $$TanksTableReferences
                                ._createdByAccountIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (calibrationVersionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Tank,
                          $TanksTable,
                          CalibrationVersion,
                          $CalibrationVersionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TanksTableReferences
                              ._calibrationVersionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TanksTableReferences(
                                db,
                                table,
                                p0,
                              ).calibrationVersionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tank_id',
                          typedResults: items,
                        ),
                      if (currentTankCalibrationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Tank,
                          $TanksTable,
                          CurrentTankCalibration,
                          $CurrentTankCalibrationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TanksTableReferences
                              ._currentTankCalibrationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TanksTableReferences(
                                db,
                                table,
                                p0,
                              ).currentTankCalibrationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tank_id',
                          typedResults: items,
                        ),
                      if (dipReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Tank,
                          $TanksTable,
                          DipReading,
                          $DipReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TanksTableReferences
                              ._dipReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TanksTableReferences(
                                db,
                                table,
                                p0,
                              ).dipReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tank_id',
                          typedResults: items,
                        ),
                      if (tankAuditEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          Tank,
                          $TanksTable,
                          TankAuditEvent,
                          $TankAuditEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TanksTableReferences
                              ._tankAuditEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TanksTableReferences(
                                db,
                                table,
                                p0,
                              ).tankAuditEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tank_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TanksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TanksTable,
      Tank,
      $$TanksTableFilterComposer,
      $$TanksTableOrderingComposer,
      $$TanksTableAnnotationComposer,
      $$TanksTableCreateCompanionBuilder,
      $$TanksTableUpdateCompanionBuilder,
      (Tank, $$TanksTableReferences),
      Tank,
      PrefetchHooks Function({
        bool outletId,
        bool productId,
        bool createdByAccountId,
        bool calibrationVersionsRefs,
        bool currentTankCalibrationsRefs,
        bool dipReadingsRefs,
        bool tankAuditEventsRefs,
      })
    >;
typedef $$CalibrationVersionsTableCreateCompanionBuilder =
    CalibrationVersionsCompanion Function({
      required String id,
      required String tankId,
      required int versionNumber,
      required int minimumWholeMillimetre,
      required int maximumWholeMillimetre,
      required int perMillimetreMilliLitres,
      required String createdByAccountId,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$CalibrationVersionsTableUpdateCompanionBuilder =
    CalibrationVersionsCompanion Function({
      Value<String> id,
      Value<String> tankId,
      Value<int> versionNumber,
      Value<int> minimumWholeMillimetre,
      Value<int> maximumWholeMillimetre,
      Value<int> perMillimetreMilliLitres,
      Value<String> createdByAccountId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$CalibrationVersionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CalibrationVersionsTable,
          CalibrationVersion
        > {
  $$CalibrationVersionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TanksTable _tankIdTable(_$AppDatabase db) =>
      db.tanks.createAlias('calibration_versions__tank_id__tanks__id');

  $$TanksTableProcessedTableManager get tankId {
    final $_column = $_itemColumn<String>('tank_id')!;

    final manager = $$TanksTableTableManager(
      $_db,
      $_db.tanks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tankIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _createdByAccountIdTable(_$AppDatabase db) => db
      .accounts
      .createAlias('calibration_versions__created_by_account_id__accounts__id');

  $$AccountsTableProcessedTableManager get createdByAccountId {
    final $_column = $_itemColumn<String>('created_by_account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_createdByAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CalibrationPointsTable, List<CalibrationPoint>>
  _calibrationPointsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.calibrationPoints,
    aliasName:
        'calibration_versions__id__calibration_points__calibration_version_id',
  );

  $$CalibrationPointsTableProcessedTableManager get calibrationPointsRefs {
    final manager =
        $$CalibrationPointsTableTableManager(
          $_db,
          $_db.calibrationPoints,
        ).filter(
          (f) =>
              f.calibrationVersionId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _calibrationPointsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CalibrationVersionsTableFilterComposer
    extends Composer<_$AppDatabase, $CalibrationVersionsTable> {
  $$CalibrationVersionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minimumWholeMillimetre => $composableBuilder(
    column: $table.minimumWholeMillimetre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maximumWholeMillimetre => $composableBuilder(
    column: $table.maximumWholeMillimetre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get perMillimetreMilliLitres => $composableBuilder(
    column: $table.perMillimetreMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TanksTableFilterComposer get tankId {
    final $$TanksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableFilterComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get createdByAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdByAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> calibrationPointsRefs(
    Expression<bool> Function($$CalibrationPointsTableFilterComposer f) f,
  ) {
    final $$CalibrationPointsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.calibrationPoints,
      getReferencedColumn: (t) => t.calibrationVersionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalibrationPointsTableFilterComposer(
            $db: $db,
            $table: $db.calibrationPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CalibrationVersionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CalibrationVersionsTable> {
  $$CalibrationVersionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minimumWholeMillimetre => $composableBuilder(
    column: $table.minimumWholeMillimetre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maximumWholeMillimetre => $composableBuilder(
    column: $table.maximumWholeMillimetre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get perMillimetreMilliLitres => $composableBuilder(
    column: $table.perMillimetreMilliLitres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TanksTableOrderingComposer get tankId {
    final $$TanksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableOrderingComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get createdByAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdByAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationVersionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CalibrationVersionsTable> {
  $$CalibrationVersionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minimumWholeMillimetre => $composableBuilder(
    column: $table.minimumWholeMillimetre,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maximumWholeMillimetre => $composableBuilder(
    column: $table.maximumWholeMillimetre,
    builder: (column) => column,
  );

  GeneratedColumn<int> get perMillimetreMilliLitres => $composableBuilder(
    column: $table.perMillimetreMilliLitres,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$TanksTableAnnotationComposer get tankId {
    final $$TanksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableAnnotationComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get createdByAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdByAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> calibrationPointsRefs<T extends Object>(
    Expression<T> Function($$CalibrationPointsTableAnnotationComposer a) f,
  ) {
    final $$CalibrationPointsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.calibrationPoints,
          getReferencedColumn: (t) => t.calibrationVersionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CalibrationPointsTableAnnotationComposer(
                $db: $db,
                $table: $db.calibrationPoints,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CalibrationVersionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CalibrationVersionsTable,
          CalibrationVersion,
          $$CalibrationVersionsTableFilterComposer,
          $$CalibrationVersionsTableOrderingComposer,
          $$CalibrationVersionsTableAnnotationComposer,
          $$CalibrationVersionsTableCreateCompanionBuilder,
          $$CalibrationVersionsTableUpdateCompanionBuilder,
          (CalibrationVersion, $$CalibrationVersionsTableReferences),
          CalibrationVersion,
          PrefetchHooks Function({
            bool tankId,
            bool createdByAccountId,
            bool calibrationPointsRefs,
          })
        > {
  $$CalibrationVersionsTableTableManager(
    _$AppDatabase db,
    $CalibrationVersionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalibrationVersionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CalibrationVersionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CalibrationVersionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tankId = const Value.absent(),
                Value<int> versionNumber = const Value.absent(),
                Value<int> minimumWholeMillimetre = const Value.absent(),
                Value<int> maximumWholeMillimetre = const Value.absent(),
                Value<int> perMillimetreMilliLitres = const Value.absent(),
                Value<String> createdByAccountId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CalibrationVersionsCompanion(
                id: id,
                tankId: tankId,
                versionNumber: versionNumber,
                minimumWholeMillimetre: minimumWholeMillimetre,
                maximumWholeMillimetre: maximumWholeMillimetre,
                perMillimetreMilliLitres: perMillimetreMilliLitres,
                createdByAccountId: createdByAccountId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tankId,
                required int versionNumber,
                required int minimumWholeMillimetre,
                required int maximumWholeMillimetre,
                required int perMillimetreMilliLitres,
                required String createdByAccountId,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CalibrationVersionsCompanion.insert(
                id: id,
                tankId: tankId,
                versionNumber: versionNumber,
                minimumWholeMillimetre: minimumWholeMillimetre,
                maximumWholeMillimetre: maximumWholeMillimetre,
                perMillimetreMilliLitres: perMillimetreMilliLitres,
                createdByAccountId: createdByAccountId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CalibrationVersionsTable, CalibrationVersion>(
                    table,
                  ),
                  $$CalibrationVersionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                tankId = false,
                createdByAccountId = false,
                calibrationPointsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (calibrationPointsRefs) db.calibrationPoints,
                  ],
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
                        if (tankId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.tankId,
                            referencedTable:
                                $$CalibrationVersionsTableReferences
                                    ._tankIdTable(db),
                            referencedColumn:
                                $$CalibrationVersionsTableReferences
                                    ._tankIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (createdByAccountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.createdByAccountId,
                            referencedTable:
                                $$CalibrationVersionsTableReferences
                                    ._createdByAccountIdTable(db),
                            referencedColumn:
                                $$CalibrationVersionsTableReferences
                                    ._createdByAccountIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (calibrationPointsRefs)
                        await $_getPrefetchedDataByColumns<
                          CalibrationVersion,
                          $CalibrationVersionsTable,
                          CalibrationPoint,
                          $CalibrationPointsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CalibrationVersionsTableReferences
                              ._calibrationPointsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CalibrationVersionsTableReferences(
                                db,
                                table,
                                p0,
                              ).calibrationPointsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'calibration_version_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CalibrationVersionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CalibrationVersionsTable,
      CalibrationVersion,
      $$CalibrationVersionsTableFilterComposer,
      $$CalibrationVersionsTableOrderingComposer,
      $$CalibrationVersionsTableAnnotationComposer,
      $$CalibrationVersionsTableCreateCompanionBuilder,
      $$CalibrationVersionsTableUpdateCompanionBuilder,
      (CalibrationVersion, $$CalibrationVersionsTableReferences),
      CalibrationVersion,
      PrefetchHooks Function({
        bool tankId,
        bool createdByAccountId,
        bool calibrationPointsRefs,
      })
    >;
typedef $$CalibrationPointsTableCreateCompanionBuilder =
    CalibrationPointsCompanion Function({
      required String calibrationVersionId,
      required int wholeMillimetre,
      required int chartValueMilliLitres,
      Value<int> rowid,
    });
typedef $$CalibrationPointsTableUpdateCompanionBuilder =
    CalibrationPointsCompanion Function({
      Value<String> calibrationVersionId,
      Value<int> wholeMillimetre,
      Value<int> chartValueMilliLitres,
      Value<int> rowid,
    });

final class $$CalibrationPointsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CalibrationPointsTable,
          CalibrationPoint
        > {
  $$CalibrationPointsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CalibrationVersionsTable _calibrationVersionIdTable(
    _$AppDatabase db,
  ) => db.calibrationVersions.createAlias(
    'calibration_points__calibration_version_id__calibration_versions__id',
  );

  $$CalibrationVersionsTableProcessedTableManager get calibrationVersionId {
    final $_column = $_itemColumn<String>('calibration_version_id')!;

    final manager = $$CalibrationVersionsTableTableManager(
      $_db,
      $_db.calibrationVersions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _calibrationVersionIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CalibrationPointsTableFilterComposer
    extends Composer<_$AppDatabase, $CalibrationPointsTable> {
  $$CalibrationPointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get wholeMillimetre => $composableBuilder(
    column: $table.wholeMillimetre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chartValueMilliLitres => $composableBuilder(
    column: $table.chartValueMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  $$CalibrationVersionsTableFilterComposer get calibrationVersionId {
    final $$CalibrationVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.calibrationVersionId,
      referencedTable: $db.calibrationVersions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalibrationVersionsTableFilterComposer(
            $db: $db,
            $table: $db.calibrationVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationPointsTableOrderingComposer
    extends Composer<_$AppDatabase, $CalibrationPointsTable> {
  $$CalibrationPointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get wholeMillimetre => $composableBuilder(
    column: $table.wholeMillimetre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chartValueMilliLitres => $composableBuilder(
    column: $table.chartValueMilliLitres,
    builder: (column) => ColumnOrderings(column),
  );

  $$CalibrationVersionsTableOrderingComposer get calibrationVersionId {
    final $$CalibrationVersionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.calibrationVersionId,
          referencedTable: $db.calibrationVersions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CalibrationVersionsTableOrderingComposer(
                $db: $db,
                $table: $db.calibrationVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$CalibrationPointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CalibrationPointsTable> {
  $$CalibrationPointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get wholeMillimetre => $composableBuilder(
    column: $table.wholeMillimetre,
    builder: (column) => column,
  );

  GeneratedColumn<int> get chartValueMilliLitres => $composableBuilder(
    column: $table.chartValueMilliLitres,
    builder: (column) => column,
  );

  $$CalibrationVersionsTableAnnotationComposer get calibrationVersionId {
    final $$CalibrationVersionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.calibrationVersionId,
          referencedTable: $db.calibrationVersions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CalibrationVersionsTableAnnotationComposer(
                $db: $db,
                $table: $db.calibrationVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$CalibrationPointsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CalibrationPointsTable,
          CalibrationPoint,
          $$CalibrationPointsTableFilterComposer,
          $$CalibrationPointsTableOrderingComposer,
          $$CalibrationPointsTableAnnotationComposer,
          $$CalibrationPointsTableCreateCompanionBuilder,
          $$CalibrationPointsTableUpdateCompanionBuilder,
          (CalibrationPoint, $$CalibrationPointsTableReferences),
          CalibrationPoint,
          PrefetchHooks Function({bool calibrationVersionId})
        > {
  $$CalibrationPointsTableTableManager(
    _$AppDatabase db,
    $CalibrationPointsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalibrationPointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CalibrationPointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CalibrationPointsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> calibrationVersionId = const Value.absent(),
                Value<int> wholeMillimetre = const Value.absent(),
                Value<int> chartValueMilliLitres = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CalibrationPointsCompanion(
                calibrationVersionId: calibrationVersionId,
                wholeMillimetre: wholeMillimetre,
                chartValueMilliLitres: chartValueMilliLitres,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String calibrationVersionId,
                required int wholeMillimetre,
                required int chartValueMilliLitres,
                Value<int> rowid = const Value.absent(),
              }) => CalibrationPointsCompanion.insert(
                calibrationVersionId: calibrationVersionId,
                wholeMillimetre: wholeMillimetre,
                chartValueMilliLitres: chartValueMilliLitres,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CalibrationPointsTable, CalibrationPoint>(table),
                  $$CalibrationPointsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({calibrationVersionId = false}) {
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
                    if (calibrationVersionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.calibrationVersionId,
                        referencedTable: $$CalibrationPointsTableReferences
                            ._calibrationVersionIdTable(db),
                        referencedColumn: $$CalibrationPointsTableReferences
                            ._calibrationVersionIdTable(db)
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

typedef $$CalibrationPointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CalibrationPointsTable,
      CalibrationPoint,
      $$CalibrationPointsTableFilterComposer,
      $$CalibrationPointsTableOrderingComposer,
      $$CalibrationPointsTableAnnotationComposer,
      $$CalibrationPointsTableCreateCompanionBuilder,
      $$CalibrationPointsTableUpdateCompanionBuilder,
      (CalibrationPoint, $$CalibrationPointsTableReferences),
      CalibrationPoint,
      PrefetchHooks Function({bool calibrationVersionId})
    >;
typedef $$CurrentTankCalibrationsTableCreateCompanionBuilder =
    CurrentTankCalibrationsCompanion Function({
      required String tankId,
      required String calibrationVersionId,
      required String publishedByAccountId,
      required DateTime publishedAt,
      Value<int> rowid,
    });
typedef $$CurrentTankCalibrationsTableUpdateCompanionBuilder =
    CurrentTankCalibrationsCompanion Function({
      Value<String> tankId,
      Value<String> calibrationVersionId,
      Value<String> publishedByAccountId,
      Value<DateTime> publishedAt,
      Value<int> rowid,
    });

final class $$CurrentTankCalibrationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CurrentTankCalibrationsTable,
          CurrentTankCalibration
        > {
  $$CurrentTankCalibrationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TanksTable _tankIdTable(_$AppDatabase db) =>
      db.tanks.createAlias('current_tank_calibrations__tank_id__tanks__id');

  $$TanksTableProcessedTableManager get tankId {
    final $_column = $_itemColumn<String>('tank_id')!;

    final manager = $$TanksTableTableManager(
      $_db,
      $_db.tanks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tankIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _publishedByAccountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias(
        'current_tank_calibrations__published_by_account_id__accounts__id',
      );

  $$AccountsTableProcessedTableManager get publishedByAccountId {
    final $_column = $_itemColumn<String>('published_by_account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _publishedByAccountIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CurrentTankCalibrationsTableFilterComposer
    extends Composer<_$AppDatabase, $CurrentTankCalibrationsTable> {
  $$CurrentTankCalibrationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TanksTableFilterComposer get tankId {
    final $$TanksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableFilterComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get publishedByAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.publishedByAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CurrentTankCalibrationsTableOrderingComposer
    extends Composer<_$AppDatabase, $CurrentTankCalibrationsTable> {
  $$CurrentTankCalibrationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TanksTableOrderingComposer get tankId {
    final $$TanksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableOrderingComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get publishedByAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.publishedByAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CurrentTankCalibrationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CurrentTankCalibrationsTable> {
  $$CurrentTankCalibrationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => column,
  );

  $$TanksTableAnnotationComposer get tankId {
    final $$TanksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableAnnotationComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get publishedByAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.publishedByAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CurrentTankCalibrationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CurrentTankCalibrationsTable,
          CurrentTankCalibration,
          $$CurrentTankCalibrationsTableFilterComposer,
          $$CurrentTankCalibrationsTableOrderingComposer,
          $$CurrentTankCalibrationsTableAnnotationComposer,
          $$CurrentTankCalibrationsTableCreateCompanionBuilder,
          $$CurrentTankCalibrationsTableUpdateCompanionBuilder,
          (CurrentTankCalibration, $$CurrentTankCalibrationsTableReferences),
          CurrentTankCalibration,
          PrefetchHooks Function({bool tankId, bool publishedByAccountId})
        > {
  $$CurrentTankCalibrationsTableTableManager(
    _$AppDatabase db,
    $CurrentTankCalibrationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CurrentTankCalibrationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CurrentTankCalibrationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CurrentTankCalibrationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> tankId = const Value.absent(),
                Value<String> calibrationVersionId = const Value.absent(),
                Value<String> publishedByAccountId = const Value.absent(),
                Value<DateTime> publishedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CurrentTankCalibrationsCompanion(
                tankId: tankId,
                calibrationVersionId: calibrationVersionId,
                publishedByAccountId: publishedByAccountId,
                publishedAt: publishedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String tankId,
                required String calibrationVersionId,
                required String publishedByAccountId,
                required DateTime publishedAt,
                Value<int> rowid = const Value.absent(),
              }) => CurrentTankCalibrationsCompanion.insert(
                tankId: tankId,
                calibrationVersionId: calibrationVersionId,
                publishedByAccountId: publishedByAccountId,
                publishedAt: publishedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CurrentTankCalibrationsTable,
                    CurrentTankCalibration
                  >(table),
                  $$CurrentTankCalibrationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({tankId = false, publishedByAccountId = false}) {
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
                        if (tankId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.tankId,
                            referencedTable:
                                $$CurrentTankCalibrationsTableReferences
                                    ._tankIdTable(db),
                            referencedColumn:
                                $$CurrentTankCalibrationsTableReferences
                                    ._tankIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (publishedByAccountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.publishedByAccountId,
                            referencedTable:
                                $$CurrentTankCalibrationsTableReferences
                                    ._publishedByAccountIdTable(db),
                            referencedColumn:
                                $$CurrentTankCalibrationsTableReferences
                                    ._publishedByAccountIdTable(db)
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

typedef $$CurrentTankCalibrationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CurrentTankCalibrationsTable,
      CurrentTankCalibration,
      $$CurrentTankCalibrationsTableFilterComposer,
      $$CurrentTankCalibrationsTableOrderingComposer,
      $$CurrentTankCalibrationsTableAnnotationComposer,
      $$CurrentTankCalibrationsTableCreateCompanionBuilder,
      $$CurrentTankCalibrationsTableUpdateCompanionBuilder,
      (CurrentTankCalibration, $$CurrentTankCalibrationsTableReferences),
      CurrentTankCalibration,
      PrefetchHooks Function({bool tankId, bool publishedByAccountId})
    >;
typedef $$DipReadingsTableCreateCompanionBuilder =
    DipReadingsCompanion Function({
      required String id,
      required String tankId,
      required int measurementTenthsMillimetre,
      required int calculatedMilliLitres,
      required int capacityAtReadingMilliLitres,
      required String calibrationVersionId,
      required int chartValueAtReadingMilliLitres,
      required int perMillimetreAtReadingMilliLitres,
      required int decimalDigitAtReading,
      required String actorAccountId,
      required DateTime recordedAt,
      Value<int> rowid,
    });
typedef $$DipReadingsTableUpdateCompanionBuilder =
    DipReadingsCompanion Function({
      Value<String> id,
      Value<String> tankId,
      Value<int> measurementTenthsMillimetre,
      Value<int> calculatedMilliLitres,
      Value<int> capacityAtReadingMilliLitres,
      Value<String> calibrationVersionId,
      Value<int> chartValueAtReadingMilliLitres,
      Value<int> perMillimetreAtReadingMilliLitres,
      Value<int> decimalDigitAtReading,
      Value<String> actorAccountId,
      Value<DateTime> recordedAt,
      Value<int> rowid,
    });

final class $$DipReadingsTableReferences
    extends BaseReferences<_$AppDatabase, $DipReadingsTable, DipReading> {
  $$DipReadingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TanksTable _tankIdTable(_$AppDatabase db) =>
      db.tanks.createAlias('dip_readings__tank_id__tanks__id');

  $$TanksTableProcessedTableManager get tankId {
    final $_column = $_itemColumn<String>('tank_id')!;

    final manager = $$TanksTableTableManager(
      $_db,
      $_db.tanks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tankIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _actorAccountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('dip_readings__actor_account_id__accounts__id');

  $$AccountsTableProcessedTableManager get actorAccountId {
    final $_column = $_itemColumn<String>('actor_account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actorAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DipReadingsTableFilterComposer
    extends Composer<_$AppDatabase, $DipReadingsTable> {
  $$DipReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get measurementTenthsMillimetre => $composableBuilder(
    column: $table.measurementTenthsMillimetre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get calculatedMilliLitres => $composableBuilder(
    column: $table.calculatedMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capacityAtReadingMilliLitres => $composableBuilder(
    column: $table.capacityAtReadingMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chartValueAtReadingMilliLitres => $composableBuilder(
    column: $table.chartValueAtReadingMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get perMillimetreAtReadingMilliLitres =>
      $composableBuilder(
        column: $table.perMillimetreAtReadingMilliLitres,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get decimalDigitAtReading => $composableBuilder(
    column: $table.decimalDigitAtReading,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TanksTableFilterComposer get tankId {
    final $$TanksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableFilterComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get actorAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DipReadingsTableOrderingComposer
    extends Composer<_$AppDatabase, $DipReadingsTable> {
  $$DipReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get measurementTenthsMillimetre => $composableBuilder(
    column: $table.measurementTenthsMillimetre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get calculatedMilliLitres => $composableBuilder(
    column: $table.calculatedMilliLitres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get capacityAtReadingMilliLitres => $composableBuilder(
    column: $table.capacityAtReadingMilliLitres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chartValueAtReadingMilliLitres => $composableBuilder(
    column: $table.chartValueAtReadingMilliLitres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get perMillimetreAtReadingMilliLitres =>
      $composableBuilder(
        column: $table.perMillimetreAtReadingMilliLitres,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get decimalDigitAtReading => $composableBuilder(
    column: $table.decimalDigitAtReading,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TanksTableOrderingComposer get tankId {
    final $$TanksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableOrderingComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get actorAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DipReadingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DipReadingsTable> {
  $$DipReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get measurementTenthsMillimetre => $composableBuilder(
    column: $table.measurementTenthsMillimetre,
    builder: (column) => column,
  );

  GeneratedColumn<int> get calculatedMilliLitres => $composableBuilder(
    column: $table.calculatedMilliLitres,
    builder: (column) => column,
  );

  GeneratedColumn<int> get capacityAtReadingMilliLitres => $composableBuilder(
    column: $table.capacityAtReadingMilliLitres,
    builder: (column) => column,
  );

  GeneratedColumn<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get chartValueAtReadingMilliLitres => $composableBuilder(
    column: $table.chartValueAtReadingMilliLitres,
    builder: (column) => column,
  );

  GeneratedColumn<int> get perMillimetreAtReadingMilliLitres =>
      $composableBuilder(
        column: $table.perMillimetreAtReadingMilliLitres,
        builder: (column) => column,
      );

  GeneratedColumn<int> get decimalDigitAtReading => $composableBuilder(
    column: $table.decimalDigitAtReading,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  $$TanksTableAnnotationComposer get tankId {
    final $$TanksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableAnnotationComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get actorAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DipReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DipReadingsTable,
          DipReading,
          $$DipReadingsTableFilterComposer,
          $$DipReadingsTableOrderingComposer,
          $$DipReadingsTableAnnotationComposer,
          $$DipReadingsTableCreateCompanionBuilder,
          $$DipReadingsTableUpdateCompanionBuilder,
          (DipReading, $$DipReadingsTableReferences),
          DipReading,
          PrefetchHooks Function({bool tankId, bool actorAccountId})
        > {
  $$DipReadingsTableTableManager(_$AppDatabase db, $DipReadingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DipReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DipReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DipReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tankId = const Value.absent(),
                Value<int> measurementTenthsMillimetre = const Value.absent(),
                Value<int> calculatedMilliLitres = const Value.absent(),
                Value<int> capacityAtReadingMilliLitres = const Value.absent(),
                Value<String> calibrationVersionId = const Value.absent(),
                Value<int> chartValueAtReadingMilliLitres =
                    const Value.absent(),
                Value<int> perMillimetreAtReadingMilliLitres =
                    const Value.absent(),
                Value<int> decimalDigitAtReading = const Value.absent(),
                Value<String> actorAccountId = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DipReadingsCompanion(
                id: id,
                tankId: tankId,
                measurementTenthsMillimetre: measurementTenthsMillimetre,
                calculatedMilliLitres: calculatedMilliLitres,
                capacityAtReadingMilliLitres: capacityAtReadingMilliLitres,
                calibrationVersionId: calibrationVersionId,
                chartValueAtReadingMilliLitres: chartValueAtReadingMilliLitres,
                perMillimetreAtReadingMilliLitres:
                    perMillimetreAtReadingMilliLitres,
                decimalDigitAtReading: decimalDigitAtReading,
                actorAccountId: actorAccountId,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tankId,
                required int measurementTenthsMillimetre,
                required int calculatedMilliLitres,
                required int capacityAtReadingMilliLitres,
                required String calibrationVersionId,
                required int chartValueAtReadingMilliLitres,
                required int perMillimetreAtReadingMilliLitres,
                required int decimalDigitAtReading,
                required String actorAccountId,
                required DateTime recordedAt,
                Value<int> rowid = const Value.absent(),
              }) => DipReadingsCompanion.insert(
                id: id,
                tankId: tankId,
                measurementTenthsMillimetre: measurementTenthsMillimetre,
                calculatedMilliLitres: calculatedMilliLitres,
                capacityAtReadingMilliLitres: capacityAtReadingMilliLitres,
                calibrationVersionId: calibrationVersionId,
                chartValueAtReadingMilliLitres: chartValueAtReadingMilliLitres,
                perMillimetreAtReadingMilliLitres:
                    perMillimetreAtReadingMilliLitres,
                decimalDigitAtReading: decimalDigitAtReading,
                actorAccountId: actorAccountId,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DipReadingsTable, DipReading>(table),
                  $$DipReadingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tankId = false, actorAccountId = false}) {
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
                    if (tankId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tankId,
                        referencedTable: $$DipReadingsTableReferences
                            ._tankIdTable(db),
                        referencedColumn: $$DipReadingsTableReferences
                            ._tankIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (actorAccountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.actorAccountId,
                        referencedTable: $$DipReadingsTableReferences
                            ._actorAccountIdTable(db),
                        referencedColumn: $$DipReadingsTableReferences
                            ._actorAccountIdTable(db)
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

typedef $$DipReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DipReadingsTable,
      DipReading,
      $$DipReadingsTableFilterComposer,
      $$DipReadingsTableOrderingComposer,
      $$DipReadingsTableAnnotationComposer,
      $$DipReadingsTableCreateCompanionBuilder,
      $$DipReadingsTableUpdateCompanionBuilder,
      (DipReading, $$DipReadingsTableReferences),
      DipReading,
      PrefetchHooks Function({bool tankId, bool actorAccountId})
    >;
typedef $$DipReadingCorrectionsTableCreateCompanionBuilder =
    DipReadingCorrectionsCompanion Function({
      required String id,
      required String dipReadingId,
      required String tankId,
      required int revisionNumber,
      required int previousMeasurementTenthsMillimetre,
      required int previousCalculatedMilliLitres,
      required int replacementMeasurementTenthsMillimetre,
      required int replacementCalculatedMilliLitres,
      required int capacityAtCorrectionMilliLitres,
      required int chartValueAtCorrectionMilliLitres,
      required int perMillimetreAtCorrectionMilliLitres,
      required int decimalDigitAtCorrection,
      required String calibrationVersionId,
      required String actorAccountId,
      required DateTime correctedAt,
      required String reason,
      Value<int> rowid,
    });
typedef $$DipReadingCorrectionsTableUpdateCompanionBuilder =
    DipReadingCorrectionsCompanion Function({
      Value<String> id,
      Value<String> dipReadingId,
      Value<String> tankId,
      Value<int> revisionNumber,
      Value<int> previousMeasurementTenthsMillimetre,
      Value<int> previousCalculatedMilliLitres,
      Value<int> replacementMeasurementTenthsMillimetre,
      Value<int> replacementCalculatedMilliLitres,
      Value<int> capacityAtCorrectionMilliLitres,
      Value<int> chartValueAtCorrectionMilliLitres,
      Value<int> perMillimetreAtCorrectionMilliLitres,
      Value<int> decimalDigitAtCorrection,
      Value<String> calibrationVersionId,
      Value<String> actorAccountId,
      Value<DateTime> correctedAt,
      Value<String> reason,
      Value<int> rowid,
    });

final class $$DipReadingCorrectionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DipReadingCorrectionsTable,
          DipReadingCorrection
        > {
  $$DipReadingCorrectionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _actorAccountIdTable(_$AppDatabase db) => db.accounts
      .createAlias('dip_reading_corrections__actor_account_id__accounts__id');

  $$AccountsTableProcessedTableManager get actorAccountId {
    final $_column = $_itemColumn<String>('actor_account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actorAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DipReadingCorrectionsTableFilterComposer
    extends Composer<_$AppDatabase, $DipReadingCorrectionsTable> {
  $$DipReadingCorrectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dipReadingId => $composableBuilder(
    column: $table.dipReadingId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankId => $composableBuilder(
    column: $table.tankId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revisionNumber => $composableBuilder(
    column: $table.revisionNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get previousMeasurementTenthsMillimetre =>
      $composableBuilder(
        column: $table.previousMeasurementTenthsMillimetre,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get previousCalculatedMilliLitres => $composableBuilder(
    column: $table.previousCalculatedMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get replacementMeasurementTenthsMillimetre =>
      $composableBuilder(
        column: $table.replacementMeasurementTenthsMillimetre,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get replacementCalculatedMilliLitres => $composableBuilder(
    column: $table.replacementCalculatedMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capacityAtCorrectionMilliLitres => $composableBuilder(
    column: $table.capacityAtCorrectionMilliLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chartValueAtCorrectionMilliLitres =>
      $composableBuilder(
        column: $table.chartValueAtCorrectionMilliLitres,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get perMillimetreAtCorrectionMilliLitres =>
      $composableBuilder(
        column: $table.perMillimetreAtCorrectionMilliLitres,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get decimalDigitAtCorrection => $composableBuilder(
    column: $table.decimalDigitAtCorrection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get correctedAt => $composableBuilder(
    column: $table.correctedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get actorAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DipReadingCorrectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $DipReadingCorrectionsTable> {
  $$DipReadingCorrectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dipReadingId => $composableBuilder(
    column: $table.dipReadingId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankId => $composableBuilder(
    column: $table.tankId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revisionNumber => $composableBuilder(
    column: $table.revisionNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get previousMeasurementTenthsMillimetre =>
      $composableBuilder(
        column: $table.previousMeasurementTenthsMillimetre,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get previousCalculatedMilliLitres => $composableBuilder(
    column: $table.previousCalculatedMilliLitres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get replacementMeasurementTenthsMillimetre =>
      $composableBuilder(
        column: $table.replacementMeasurementTenthsMillimetre,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get replacementCalculatedMilliLitres =>
      $composableBuilder(
        column: $table.replacementCalculatedMilliLitres,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get capacityAtCorrectionMilliLitres =>
      $composableBuilder(
        column: $table.capacityAtCorrectionMilliLitres,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get chartValueAtCorrectionMilliLitres =>
      $composableBuilder(
        column: $table.chartValueAtCorrectionMilliLitres,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get perMillimetreAtCorrectionMilliLitres =>
      $composableBuilder(
        column: $table.perMillimetreAtCorrectionMilliLitres,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get decimalDigitAtCorrection => $composableBuilder(
    column: $table.decimalDigitAtCorrection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get correctedAt => $composableBuilder(
    column: $table.correctedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get actorAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DipReadingCorrectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DipReadingCorrectionsTable> {
  $$DipReadingCorrectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dipReadingId => $composableBuilder(
    column: $table.dipReadingId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tankId =>
      $composableBuilder(column: $table.tankId, builder: (column) => column);

  GeneratedColumn<int> get revisionNumber => $composableBuilder(
    column: $table.revisionNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get previousMeasurementTenthsMillimetre =>
      $composableBuilder(
        column: $table.previousMeasurementTenthsMillimetre,
        builder: (column) => column,
      );

  GeneratedColumn<int> get previousCalculatedMilliLitres => $composableBuilder(
    column: $table.previousCalculatedMilliLitres,
    builder: (column) => column,
  );

  GeneratedColumn<int> get replacementMeasurementTenthsMillimetre =>
      $composableBuilder(
        column: $table.replacementMeasurementTenthsMillimetre,
        builder: (column) => column,
      );

  GeneratedColumn<int> get replacementCalculatedMilliLitres =>
      $composableBuilder(
        column: $table.replacementCalculatedMilliLitres,
        builder: (column) => column,
      );

  GeneratedColumn<int> get capacityAtCorrectionMilliLitres =>
      $composableBuilder(
        column: $table.capacityAtCorrectionMilliLitres,
        builder: (column) => column,
      );

  GeneratedColumn<int> get chartValueAtCorrectionMilliLitres =>
      $composableBuilder(
        column: $table.chartValueAtCorrectionMilliLitres,
        builder: (column) => column,
      );

  GeneratedColumn<int> get perMillimetreAtCorrectionMilliLitres =>
      $composableBuilder(
        column: $table.perMillimetreAtCorrectionMilliLitres,
        builder: (column) => column,
      );

  GeneratedColumn<int> get decimalDigitAtCorrection => $composableBuilder(
    column: $table.decimalDigitAtCorrection,
    builder: (column) => column,
  );

  GeneratedColumn<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get correctedAt => $composableBuilder(
    column: $table.correctedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  $$AccountsTableAnnotationComposer get actorAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DipReadingCorrectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DipReadingCorrectionsTable,
          DipReadingCorrection,
          $$DipReadingCorrectionsTableFilterComposer,
          $$DipReadingCorrectionsTableOrderingComposer,
          $$DipReadingCorrectionsTableAnnotationComposer,
          $$DipReadingCorrectionsTableCreateCompanionBuilder,
          $$DipReadingCorrectionsTableUpdateCompanionBuilder,
          (DipReadingCorrection, $$DipReadingCorrectionsTableReferences),
          DipReadingCorrection,
          PrefetchHooks Function({bool actorAccountId})
        > {
  $$DipReadingCorrectionsTableTableManager(
    _$AppDatabase db,
    $DipReadingCorrectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DipReadingCorrectionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DipReadingCorrectionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DipReadingCorrectionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> dipReadingId = const Value.absent(),
                Value<String> tankId = const Value.absent(),
                Value<int> revisionNumber = const Value.absent(),
                Value<int> previousMeasurementTenthsMillimetre =
                    const Value.absent(),
                Value<int> previousCalculatedMilliLitres = const Value.absent(),
                Value<int> replacementMeasurementTenthsMillimetre =
                    const Value.absent(),
                Value<int> replacementCalculatedMilliLitres =
                    const Value.absent(),
                Value<int> capacityAtCorrectionMilliLitres =
                    const Value.absent(),
                Value<int> chartValueAtCorrectionMilliLitres =
                    const Value.absent(),
                Value<int> perMillimetreAtCorrectionMilliLitres =
                    const Value.absent(),
                Value<int> decimalDigitAtCorrection = const Value.absent(),
                Value<String> calibrationVersionId = const Value.absent(),
                Value<String> actorAccountId = const Value.absent(),
                Value<DateTime> correctedAt = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DipReadingCorrectionsCompanion(
                id: id,
                dipReadingId: dipReadingId,
                tankId: tankId,
                revisionNumber: revisionNumber,
                previousMeasurementTenthsMillimetre:
                    previousMeasurementTenthsMillimetre,
                previousCalculatedMilliLitres: previousCalculatedMilliLitres,
                replacementMeasurementTenthsMillimetre:
                    replacementMeasurementTenthsMillimetre,
                replacementCalculatedMilliLitres:
                    replacementCalculatedMilliLitres,
                capacityAtCorrectionMilliLitres:
                    capacityAtCorrectionMilliLitres,
                chartValueAtCorrectionMilliLitres:
                    chartValueAtCorrectionMilliLitres,
                perMillimetreAtCorrectionMilliLitres:
                    perMillimetreAtCorrectionMilliLitres,
                decimalDigitAtCorrection: decimalDigitAtCorrection,
                calibrationVersionId: calibrationVersionId,
                actorAccountId: actorAccountId,
                correctedAt: correctedAt,
                reason: reason,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String dipReadingId,
                required String tankId,
                required int revisionNumber,
                required int previousMeasurementTenthsMillimetre,
                required int previousCalculatedMilliLitres,
                required int replacementMeasurementTenthsMillimetre,
                required int replacementCalculatedMilliLitres,
                required int capacityAtCorrectionMilliLitres,
                required int chartValueAtCorrectionMilliLitres,
                required int perMillimetreAtCorrectionMilliLitres,
                required int decimalDigitAtCorrection,
                required String calibrationVersionId,
                required String actorAccountId,
                required DateTime correctedAt,
                required String reason,
                Value<int> rowid = const Value.absent(),
              }) => DipReadingCorrectionsCompanion.insert(
                id: id,
                dipReadingId: dipReadingId,
                tankId: tankId,
                revisionNumber: revisionNumber,
                previousMeasurementTenthsMillimetre:
                    previousMeasurementTenthsMillimetre,
                previousCalculatedMilliLitres: previousCalculatedMilliLitres,
                replacementMeasurementTenthsMillimetre:
                    replacementMeasurementTenthsMillimetre,
                replacementCalculatedMilliLitres:
                    replacementCalculatedMilliLitres,
                capacityAtCorrectionMilliLitres:
                    capacityAtCorrectionMilliLitres,
                chartValueAtCorrectionMilliLitres:
                    chartValueAtCorrectionMilliLitres,
                perMillimetreAtCorrectionMilliLitres:
                    perMillimetreAtCorrectionMilliLitres,
                decimalDigitAtCorrection: decimalDigitAtCorrection,
                calibrationVersionId: calibrationVersionId,
                actorAccountId: actorAccountId,
                correctedAt: correctedAt,
                reason: reason,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $DipReadingCorrectionsTable,
                    DipReadingCorrection
                  >(table),
                  $$DipReadingCorrectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({actorAccountId = false}) {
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
                    if (actorAccountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.actorAccountId,
                        referencedTable: $$DipReadingCorrectionsTableReferences
                            ._actorAccountIdTable(db),
                        referencedColumn: $$DipReadingCorrectionsTableReferences
                            ._actorAccountIdTable(db)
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

typedef $$DipReadingCorrectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DipReadingCorrectionsTable,
      DipReadingCorrection,
      $$DipReadingCorrectionsTableFilterComposer,
      $$DipReadingCorrectionsTableOrderingComposer,
      $$DipReadingCorrectionsTableAnnotationComposer,
      $$DipReadingCorrectionsTableCreateCompanionBuilder,
      $$DipReadingCorrectionsTableUpdateCompanionBuilder,
      (DipReadingCorrection, $$DipReadingCorrectionsTableReferences),
      DipReadingCorrection,
      PrefetchHooks Function({bool actorAccountId})
    >;
typedef $$TankAuditEventsTableCreateCompanionBuilder =
    TankAuditEventsCompanion Function({
      required String id,
      required String tankId,
      required String actorAccountId,
      required String eventType,
      Value<String?> details,
      required DateTime occurredAt,
      Value<int> rowid,
    });
typedef $$TankAuditEventsTableUpdateCompanionBuilder =
    TankAuditEventsCompanion Function({
      Value<String> id,
      Value<String> tankId,
      Value<String> actorAccountId,
      Value<String> eventType,
      Value<String?> details,
      Value<DateTime> occurredAt,
      Value<int> rowid,
    });

final class $$TankAuditEventsTableReferences
    extends
        BaseReferences<_$AppDatabase, $TankAuditEventsTable, TankAuditEvent> {
  $$TankAuditEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TanksTable _tankIdTable(_$AppDatabase db) =>
      db.tanks.createAlias('tank_audit_events__tank_id__tanks__id');

  $$TanksTableProcessedTableManager get tankId {
    final $_column = $_itemColumn<String>('tank_id')!;

    final manager = $$TanksTableTableManager(
      $_db,
      $_db.tanks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tankIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _actorAccountIdTable(_$AppDatabase db) => db.accounts
      .createAlias('tank_audit_events__actor_account_id__accounts__id');

  $$AccountsTableProcessedTableManager get actorAccountId {
    final $_column = $_itemColumn<String>('actor_account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actorAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TankAuditEventsTableFilterComposer
    extends Composer<_$AppDatabase, $TankAuditEventsTable> {
  $$TankAuditEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TanksTableFilterComposer get tankId {
    final $$TanksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableFilterComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get actorAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TankAuditEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $TankAuditEventsTable> {
  $$TankAuditEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TanksTableOrderingComposer get tankId {
    final $$TanksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableOrderingComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get actorAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TankAuditEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TankAuditEventsTable> {
  $$TankAuditEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  $$TanksTableAnnotationComposer get tankId {
    final $$TanksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tankId,
      referencedTable: $db.tanks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TanksTableAnnotationComposer(
            $db: $db,
            $table: $db.tanks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get actorAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TankAuditEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TankAuditEventsTable,
          TankAuditEvent,
          $$TankAuditEventsTableFilterComposer,
          $$TankAuditEventsTableOrderingComposer,
          $$TankAuditEventsTableAnnotationComposer,
          $$TankAuditEventsTableCreateCompanionBuilder,
          $$TankAuditEventsTableUpdateCompanionBuilder,
          (TankAuditEvent, $$TankAuditEventsTableReferences),
          TankAuditEvent,
          PrefetchHooks Function({bool tankId, bool actorAccountId})
        > {
  $$TankAuditEventsTableTableManager(
    _$AppDatabase db,
    $TankAuditEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TankAuditEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TankAuditEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TankAuditEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tankId = const Value.absent(),
                Value<String> actorAccountId = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<String?> details = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TankAuditEventsCompanion(
                id: id,
                tankId: tankId,
                actorAccountId: actorAccountId,
                eventType: eventType,
                details: details,
                occurredAt: occurredAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tankId,
                required String actorAccountId,
                required String eventType,
                Value<String?> details = const Value.absent(),
                required DateTime occurredAt,
                Value<int> rowid = const Value.absent(),
              }) => TankAuditEventsCompanion.insert(
                id: id,
                tankId: tankId,
                actorAccountId: actorAccountId,
                eventType: eventType,
                details: details,
                occurredAt: occurredAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TankAuditEventsTable, TankAuditEvent>(table),
                  $$TankAuditEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tankId = false, actorAccountId = false}) {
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
                    if (tankId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tankId,
                        referencedTable: $$TankAuditEventsTableReferences
                            ._tankIdTable(db),
                        referencedColumn: $$TankAuditEventsTableReferences
                            ._tankIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (actorAccountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.actorAccountId,
                        referencedTable: $$TankAuditEventsTableReferences
                            ._actorAccountIdTable(db),
                        referencedColumn: $$TankAuditEventsTableReferences
                            ._actorAccountIdTable(db)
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

typedef $$TankAuditEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TankAuditEventsTable,
      TankAuditEvent,
      $$TankAuditEventsTableFilterComposer,
      $$TankAuditEventsTableOrderingComposer,
      $$TankAuditEventsTableAnnotationComposer,
      $$TankAuditEventsTableCreateCompanionBuilder,
      $$TankAuditEventsTableUpdateCompanionBuilder,
      (TankAuditEvent, $$TankAuditEventsTableReferences),
      TankAuditEvent,
      PrefetchHooks Function({bool tankId, bool actorAccountId})
    >;
typedef $$NozzleProductMappingEventsTableCreateCompanionBuilder =
    NozzleProductMappingEventsCompanion Function({
      required String id,
      required String nozzleId,
      Value<String?> previousProductId,
      required String productId,
      Value<String?> actorAccountId,
      Value<String?> reason,
      Value<String?> actorRole,
      required String eventSource,
      required DateTime occurredAt,
      Value<int> rowid,
    });
typedef $$NozzleProductMappingEventsTableUpdateCompanionBuilder =
    NozzleProductMappingEventsCompanion Function({
      Value<String> id,
      Value<String> nozzleId,
      Value<String?> previousProductId,
      Value<String> productId,
      Value<String?> actorAccountId,
      Value<String?> reason,
      Value<String?> actorRole,
      Value<String> eventSource,
      Value<DateTime> occurredAt,
      Value<int> rowid,
    });

final class $$NozzleProductMappingEventsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $NozzleProductMappingEventsTable,
          NozzleProductMappingEvent
        > {
  $$NozzleProductMappingEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $NozzlesTable _nozzleIdTable(_$AppDatabase db) => db.nozzles
      .createAlias('nozzle_product_mapping_events__nozzle_id__nozzles__id');

  $$NozzlesTableProcessedTableManager get nozzleId {
    final $_column = $_itemColumn<String>('nozzle_id')!;

    final manager = $$NozzlesTableTableManager(
      $_db,
      $_db.nozzles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_nozzleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _previousProductIdTable(_$AppDatabase db) =>
      db.products.createAlias(
        'nozzle_product_mapping_events__previous_product_id__products__id',
      );

  $$ProductsTableProcessedTableManager? get previousProductId {
    final $_column = $_itemColumn<String>('previous_product_id');
    if ($_column == null) return null;
    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_previousProductIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) => db.products
      .createAlias('nozzle_product_mapping_events__product_id__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<String>('product_id')!;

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

  static $AccountsTable _actorAccountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias(
        'nozzle_product_mapping_events__actor_account_id__accounts__id',
      );

  $$AccountsTableProcessedTableManager? get actorAccountId {
    final $_column = $_itemColumn<String>('actor_account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actorAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$NozzleProductMappingEventsTableFilterComposer
    extends Composer<_$AppDatabase, $NozzleProductMappingEventsTable> {
  $$NozzleProductMappingEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventSource => $composableBuilder(
    column: $table.eventSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  $$NozzlesTableFilterComposer get nozzleId {
    final $$NozzlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nozzleId,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableFilterComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableFilterComposer get previousProductId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.previousProductId,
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

  $$AccountsTableFilterComposer get actorAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NozzleProductMappingEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $NozzleProductMappingEventsTable> {
  $$NozzleProductMappingEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventSource => $composableBuilder(
    column: $table.eventSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$NozzlesTableOrderingComposer get nozzleId {
    final $$NozzlesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nozzleId,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableOrderingComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableOrderingComposer get previousProductId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.previousProductId,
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

  $$AccountsTableOrderingComposer get actorAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NozzleProductMappingEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NozzleProductMappingEventsTable> {
  $$NozzleProductMappingEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get actorRole =>
      $composableBuilder(column: $table.actorRole, builder: (column) => column);

  GeneratedColumn<String> get eventSource => $composableBuilder(
    column: $table.eventSource,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  $$NozzlesTableAnnotationComposer get nozzleId {
    final $$NozzlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nozzleId,
      referencedTable: $db.nozzles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NozzlesTableAnnotationComposer(
            $db: $db,
            $table: $db.nozzles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableAnnotationComposer get previousProductId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.previousProductId,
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

  $$AccountsTableAnnotationComposer get actorAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NozzleProductMappingEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NozzleProductMappingEventsTable,
          NozzleProductMappingEvent,
          $$NozzleProductMappingEventsTableFilterComposer,
          $$NozzleProductMappingEventsTableOrderingComposer,
          $$NozzleProductMappingEventsTableAnnotationComposer,
          $$NozzleProductMappingEventsTableCreateCompanionBuilder,
          $$NozzleProductMappingEventsTableUpdateCompanionBuilder,
          (
            NozzleProductMappingEvent,
            $$NozzleProductMappingEventsTableReferences,
          ),
          NozzleProductMappingEvent,
          PrefetchHooks Function({
            bool nozzleId,
            bool previousProductId,
            bool productId,
            bool actorAccountId,
          })
        > {
  $$NozzleProductMappingEventsTableTableManager(
    _$AppDatabase db,
    $NozzleProductMappingEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NozzleProductMappingEventsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$NozzleProductMappingEventsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NozzleProductMappingEventsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nozzleId = const Value.absent(),
                Value<String?> previousProductId = const Value.absent(),
                Value<String> productId = const Value.absent(),
                Value<String?> actorAccountId = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> actorRole = const Value.absent(),
                Value<String> eventSource = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NozzleProductMappingEventsCompanion(
                id: id,
                nozzleId: nozzleId,
                previousProductId: previousProductId,
                productId: productId,
                actorAccountId: actorAccountId,
                reason: reason,
                actorRole: actorRole,
                eventSource: eventSource,
                occurredAt: occurredAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nozzleId,
                Value<String?> previousProductId = const Value.absent(),
                required String productId,
                Value<String?> actorAccountId = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> actorRole = const Value.absent(),
                required String eventSource,
                required DateTime occurredAt,
                Value<int> rowid = const Value.absent(),
              }) => NozzleProductMappingEventsCompanion.insert(
                id: id,
                nozzleId: nozzleId,
                previousProductId: previousProductId,
                productId: productId,
                actorAccountId: actorAccountId,
                reason: reason,
                actorRole: actorRole,
                eventSource: eventSource,
                occurredAt: occurredAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $NozzleProductMappingEventsTable,
                    NozzleProductMappingEvent
                  >(table),
                  $$NozzleProductMappingEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                nozzleId = false,
                previousProductId = false,
                productId = false,
                actorAccountId = false,
              }) {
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
                        if (nozzleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.nozzleId,
                            referencedTable:
                                $$NozzleProductMappingEventsTableReferences
                                    ._nozzleIdTable(db),
                            referencedColumn:
                                $$NozzleProductMappingEventsTableReferences
                                    ._nozzleIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (previousProductId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.previousProductId,
                            referencedTable:
                                $$NozzleProductMappingEventsTableReferences
                                    ._previousProductIdTable(db),
                            referencedColumn:
                                $$NozzleProductMappingEventsTableReferences
                                    ._previousProductIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable:
                                $$NozzleProductMappingEventsTableReferences
                                    ._productIdTable(db),
                            referencedColumn:
                                $$NozzleProductMappingEventsTableReferences
                                    ._productIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (actorAccountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.actorAccountId,
                            referencedTable:
                                $$NozzleProductMappingEventsTableReferences
                                    ._actorAccountIdTable(db),
                            referencedColumn:
                                $$NozzleProductMappingEventsTableReferences
                                    ._actorAccountIdTable(db)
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

typedef $$NozzleProductMappingEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NozzleProductMappingEventsTable,
      NozzleProductMappingEvent,
      $$NozzleProductMappingEventsTableFilterComposer,
      $$NozzleProductMappingEventsTableOrderingComposer,
      $$NozzleProductMappingEventsTableAnnotationComposer,
      $$NozzleProductMappingEventsTableCreateCompanionBuilder,
      $$NozzleProductMappingEventsTableUpdateCompanionBuilder,
      (NozzleProductMappingEvent, $$NozzleProductMappingEventsTableReferences),
      NozzleProductMappingEvent,
      PrefetchHooks Function({
        bool nozzleId,
        bool previousProductId,
        bool productId,
        bool actorAccountId,
      })
    >;
typedef $$CalibrationEditAuditEventsTableCreateCompanionBuilder =
    CalibrationEditAuditEventsCompanion Function({
      required String id,
      required String tankId,
      required String calibrationVersionId,
      required String fieldName,
      Value<int?> wholeMillimetre,
      required int previousValue,
      required int correctedValue,
      required String actorAccountId,
      required String actorRole,
      required DateTime occurredAt,
      Value<int> rowid,
    });
typedef $$CalibrationEditAuditEventsTableUpdateCompanionBuilder =
    CalibrationEditAuditEventsCompanion Function({
      Value<String> id,
      Value<String> tankId,
      Value<String> calibrationVersionId,
      Value<String> fieldName,
      Value<int?> wholeMillimetre,
      Value<int> previousValue,
      Value<int> correctedValue,
      Value<String> actorAccountId,
      Value<String> actorRole,
      Value<DateTime> occurredAt,
      Value<int> rowid,
    });

final class $$CalibrationEditAuditEventsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CalibrationEditAuditEventsTable,
          CalibrationEditAuditEvent
        > {
  $$CalibrationEditAuditEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _actorAccountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias(
        'calibration_edit_audit_events__actor_account_id__accounts__id',
      );

  $$AccountsTableProcessedTableManager get actorAccountId {
    final $_column = $_itemColumn<String>('actor_account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actorAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CalibrationEditAuditEventsTableFilterComposer
    extends Composer<_$AppDatabase, $CalibrationEditAuditEventsTable> {
  $$CalibrationEditAuditEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tankId => $composableBuilder(
    column: $table.tankId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldName => $composableBuilder(
    column: $table.fieldName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wholeMillimetre => $composableBuilder(
    column: $table.wholeMillimetre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get previousValue => $composableBuilder(
    column: $table.previousValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get correctedValue => $composableBuilder(
    column: $table.correctedValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get actorAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationEditAuditEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $CalibrationEditAuditEventsTable> {
  $$CalibrationEditAuditEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankId => $composableBuilder(
    column: $table.tankId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldName => $composableBuilder(
    column: $table.fieldName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wholeMillimetre => $composableBuilder(
    column: $table.wholeMillimetre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get previousValue => $composableBuilder(
    column: $table.previousValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctedValue => $composableBuilder(
    column: $table.correctedValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get actorAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationEditAuditEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CalibrationEditAuditEventsTable> {
  $$CalibrationEditAuditEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tankId =>
      $composableBuilder(column: $table.tankId, builder: (column) => column);

  GeneratedColumn<String> get calibrationVersionId => $composableBuilder(
    column: $table.calibrationVersionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fieldName =>
      $composableBuilder(column: $table.fieldName, builder: (column) => column);

  GeneratedColumn<int> get wholeMillimetre => $composableBuilder(
    column: $table.wholeMillimetre,
    builder: (column) => column,
  );

  GeneratedColumn<int> get previousValue => $composableBuilder(
    column: $table.previousValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get correctedValue => $composableBuilder(
    column: $table.correctedValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actorRole =>
      $composableBuilder(column: $table.actorRole, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  $$AccountsTableAnnotationComposer get actorAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationEditAuditEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CalibrationEditAuditEventsTable,
          CalibrationEditAuditEvent,
          $$CalibrationEditAuditEventsTableFilterComposer,
          $$CalibrationEditAuditEventsTableOrderingComposer,
          $$CalibrationEditAuditEventsTableAnnotationComposer,
          $$CalibrationEditAuditEventsTableCreateCompanionBuilder,
          $$CalibrationEditAuditEventsTableUpdateCompanionBuilder,
          (
            CalibrationEditAuditEvent,
            $$CalibrationEditAuditEventsTableReferences,
          ),
          CalibrationEditAuditEvent,
          PrefetchHooks Function({bool actorAccountId})
        > {
  $$CalibrationEditAuditEventsTableTableManager(
    _$AppDatabase db,
    $CalibrationEditAuditEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalibrationEditAuditEventsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CalibrationEditAuditEventsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CalibrationEditAuditEventsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tankId = const Value.absent(),
                Value<String> calibrationVersionId = const Value.absent(),
                Value<String> fieldName = const Value.absent(),
                Value<int?> wholeMillimetre = const Value.absent(),
                Value<int> previousValue = const Value.absent(),
                Value<int> correctedValue = const Value.absent(),
                Value<String> actorAccountId = const Value.absent(),
                Value<String> actorRole = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CalibrationEditAuditEventsCompanion(
                id: id,
                tankId: tankId,
                calibrationVersionId: calibrationVersionId,
                fieldName: fieldName,
                wholeMillimetre: wholeMillimetre,
                previousValue: previousValue,
                correctedValue: correctedValue,
                actorAccountId: actorAccountId,
                actorRole: actorRole,
                occurredAt: occurredAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tankId,
                required String calibrationVersionId,
                required String fieldName,
                Value<int?> wholeMillimetre = const Value.absent(),
                required int previousValue,
                required int correctedValue,
                required String actorAccountId,
                required String actorRole,
                required DateTime occurredAt,
                Value<int> rowid = const Value.absent(),
              }) => CalibrationEditAuditEventsCompanion.insert(
                id: id,
                tankId: tankId,
                calibrationVersionId: calibrationVersionId,
                fieldName: fieldName,
                wholeMillimetre: wholeMillimetre,
                previousValue: previousValue,
                correctedValue: correctedValue,
                actorAccountId: actorAccountId,
                actorRole: actorRole,
                occurredAt: occurredAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CalibrationEditAuditEventsTable,
                    CalibrationEditAuditEvent
                  >(table),
                  $$CalibrationEditAuditEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({actorAccountId = false}) {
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
                    if (actorAccountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.actorAccountId,
                        referencedTable:
                            $$CalibrationEditAuditEventsTableReferences
                                ._actorAccountIdTable(db),
                        referencedColumn:
                            $$CalibrationEditAuditEventsTableReferences
                                ._actorAccountIdTable(db)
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

typedef $$CalibrationEditAuditEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CalibrationEditAuditEventsTable,
      CalibrationEditAuditEvent,
      $$CalibrationEditAuditEventsTableFilterComposer,
      $$CalibrationEditAuditEventsTableOrderingComposer,
      $$CalibrationEditAuditEventsTableAnnotationComposer,
      $$CalibrationEditAuditEventsTableCreateCompanionBuilder,
      $$CalibrationEditAuditEventsTableUpdateCompanionBuilder,
      (CalibrationEditAuditEvent, $$CalibrationEditAuditEventsTableReferences),
      CalibrationEditAuditEvent,
      PrefetchHooks Function({bool actorAccountId})
    >;
typedef $$ShiftOperatorMappingEventsTableCreateCompanionBuilder =
    ShiftOperatorMappingEventsCompanion Function({
      required String id,
      required String shiftId,
      required String outletId,
      Value<String?> previousOperatorAccountId,
      required String operatorAccountId,
      required String actorAccountId,
      required String actorRole,
      required String reason,
      required DateTime occurredAt,
      Value<int> rowid,
    });
typedef $$ShiftOperatorMappingEventsTableUpdateCompanionBuilder =
    ShiftOperatorMappingEventsCompanion Function({
      Value<String> id,
      Value<String> shiftId,
      Value<String> outletId,
      Value<String?> previousOperatorAccountId,
      Value<String> operatorAccountId,
      Value<String> actorAccountId,
      Value<String> actorRole,
      Value<String> reason,
      Value<DateTime> occurredAt,
      Value<int> rowid,
    });

final class $$ShiftOperatorMappingEventsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ShiftOperatorMappingEventsTable,
          ShiftOperatorMappingEvent
        > {
  $$ShiftOperatorMappingEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ShiftsTable _shiftIdTable(_$AppDatabase db) => db.shifts.createAlias(
    'shift_operator_mapping_events__shift_id__shifts__id',
  );

  $$ShiftsTableProcessedTableManager get shiftId {
    final $_column = $_itemColumn<String>('shift_id')!;

    final manager = $$ShiftsTableTableManager(
      $_db,
      $_db.shifts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shiftIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OutletsTable _outletIdTable(_$AppDatabase db) => db.outlets
      .createAlias('shift_operator_mapping_events__outlet_id__outlets__id');

  $$OutletsTableProcessedTableManager get outletId {
    final $_column = $_itemColumn<String>('outlet_id')!;

    final manager = $$OutletsTableTableManager(
      $_db,
      $_db.outlets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_outletIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ShiftOperatorMappingEventsTableFilterComposer
    extends Composer<_$AppDatabase, $ShiftOperatorMappingEventsTable> {
  $$ShiftOperatorMappingEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previousOperatorAccountId => $composableBuilder(
    column: $table.previousOperatorAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operatorAccountId => $composableBuilder(
    column: $table.operatorAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorAccountId => $composableBuilder(
    column: $table.actorAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ShiftsTableFilterComposer get shiftId {
    final $$ShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableFilterComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OutletsTableFilterComposer get outletId {
    final $$OutletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableFilterComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShiftOperatorMappingEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShiftOperatorMappingEventsTable> {
  $$ShiftOperatorMappingEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previousOperatorAccountId => $composableBuilder(
    column: $table.previousOperatorAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operatorAccountId => $composableBuilder(
    column: $table.operatorAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorAccountId => $composableBuilder(
    column: $table.actorAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ShiftsTableOrderingComposer get shiftId {
    final $$ShiftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableOrderingComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OutletsTableOrderingComposer get outletId {
    final $$OutletsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableOrderingComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShiftOperatorMappingEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShiftOperatorMappingEventsTable> {
  $$ShiftOperatorMappingEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get previousOperatorAccountId => $composableBuilder(
    column: $table.previousOperatorAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operatorAccountId => $composableBuilder(
    column: $table.operatorAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actorAccountId => $composableBuilder(
    column: $table.actorAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actorRole =>
      $composableBuilder(column: $table.actorRole, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  $$ShiftsTableAnnotationComposer get shiftId {
    final $$ShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OutletsTableAnnotationComposer get outletId {
    final $$OutletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.outletId,
      referencedTable: $db.outlets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutletsTableAnnotationComposer(
            $db: $db,
            $table: $db.outlets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShiftOperatorMappingEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShiftOperatorMappingEventsTable,
          ShiftOperatorMappingEvent,
          $$ShiftOperatorMappingEventsTableFilterComposer,
          $$ShiftOperatorMappingEventsTableOrderingComposer,
          $$ShiftOperatorMappingEventsTableAnnotationComposer,
          $$ShiftOperatorMappingEventsTableCreateCompanionBuilder,
          $$ShiftOperatorMappingEventsTableUpdateCompanionBuilder,
          (
            ShiftOperatorMappingEvent,
            $$ShiftOperatorMappingEventsTableReferences,
          ),
          ShiftOperatorMappingEvent,
          PrefetchHooks Function({bool shiftId, bool outletId})
        > {
  $$ShiftOperatorMappingEventsTableTableManager(
    _$AppDatabase db,
    $ShiftOperatorMappingEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShiftOperatorMappingEventsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ShiftOperatorMappingEventsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ShiftOperatorMappingEventsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> shiftId = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String?> previousOperatorAccountId = const Value.absent(),
                Value<String> operatorAccountId = const Value.absent(),
                Value<String> actorAccountId = const Value.absent(),
                Value<String> actorRole = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShiftOperatorMappingEventsCompanion(
                id: id,
                shiftId: shiftId,
                outletId: outletId,
                previousOperatorAccountId: previousOperatorAccountId,
                operatorAccountId: operatorAccountId,
                actorAccountId: actorAccountId,
                actorRole: actorRole,
                reason: reason,
                occurredAt: occurredAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String shiftId,
                required String outletId,
                Value<String?> previousOperatorAccountId = const Value.absent(),
                required String operatorAccountId,
                required String actorAccountId,
                required String actorRole,
                required String reason,
                required DateTime occurredAt,
                Value<int> rowid = const Value.absent(),
              }) => ShiftOperatorMappingEventsCompanion.insert(
                id: id,
                shiftId: shiftId,
                outletId: outletId,
                previousOperatorAccountId: previousOperatorAccountId,
                operatorAccountId: operatorAccountId,
                actorAccountId: actorAccountId,
                actorRole: actorRole,
                reason: reason,
                occurredAt: occurredAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ShiftOperatorMappingEventsTable,
                    ShiftOperatorMappingEvent
                  >(table),
                  $$ShiftOperatorMappingEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({shiftId = false, outletId = false}) {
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
                    if (shiftId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.shiftId,
                        referencedTable:
                            $$ShiftOperatorMappingEventsTableReferences
                                ._shiftIdTable(db),
                        referencedColumn:
                            $$ShiftOperatorMappingEventsTableReferences
                                ._shiftIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (outletId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.outletId,
                        referencedTable:
                            $$ShiftOperatorMappingEventsTableReferences
                                ._outletIdTable(db),
                        referencedColumn:
                            $$ShiftOperatorMappingEventsTableReferences
                                ._outletIdTable(db)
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

typedef $$ShiftOperatorMappingEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShiftOperatorMappingEventsTable,
      ShiftOperatorMappingEvent,
      $$ShiftOperatorMappingEventsTableFilterComposer,
      $$ShiftOperatorMappingEventsTableOrderingComposer,
      $$ShiftOperatorMappingEventsTableAnnotationComposer,
      $$ShiftOperatorMappingEventsTableCreateCompanionBuilder,
      $$ShiftOperatorMappingEventsTableUpdateCompanionBuilder,
      (ShiftOperatorMappingEvent, $$ShiftOperatorMappingEventsTableReferences),
      ShiftOperatorMappingEvent,
      PrefetchHooks Function({bool shiftId, bool outletId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$OutletsTableTableManager get outlets =>
      $$OutletsTableTableManager(_db, _db.outlets);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$PumpsTableTableManager get pumps =>
      $$PumpsTableTableManager(_db, _db.pumps);
  $$PumpFacesTableTableManager get pumpFaces =>
      $$PumpFacesTableTableManager(_db, _db.pumpFaces);
  $$NozzlesTableTableManager get nozzles =>
      $$NozzlesTableTableManager(_db, _db.nozzles);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$ShiftsTableTableManager get shifts =>
      $$ShiftsTableTableManager(_db, _db.shifts);
  $$ShiftNozzleAssignmentsTableTableManager get shiftNozzleAssignments =>
      $$ShiftNozzleAssignmentsTableTableManager(
        _db,
        _db.shiftNozzleAssignments,
      );
  $$NozzleReadingsTableTableManager get nozzleReadings =>
      $$NozzleReadingsTableTableManager(_db, _db.nozzleReadings);
  $$AccountAuditEventsTableTableManager get accountAuditEvents =>
      $$AccountAuditEventsTableTableManager(_db, _db.accountAuditEvents);
  $$ProductPricesTableTableManager get productPrices =>
      $$ProductPricesTableTableManager(_db, _db.productPrices);
  $$TanksTableTableManager get tanks =>
      $$TanksTableTableManager(_db, _db.tanks);
  $$CalibrationVersionsTableTableManager get calibrationVersions =>
      $$CalibrationVersionsTableTableManager(_db, _db.calibrationVersions);
  $$CalibrationPointsTableTableManager get calibrationPoints =>
      $$CalibrationPointsTableTableManager(_db, _db.calibrationPoints);
  $$CurrentTankCalibrationsTableTableManager get currentTankCalibrations =>
      $$CurrentTankCalibrationsTableTableManager(
        _db,
        _db.currentTankCalibrations,
      );
  $$DipReadingsTableTableManager get dipReadings =>
      $$DipReadingsTableTableManager(_db, _db.dipReadings);
  $$DipReadingCorrectionsTableTableManager get dipReadingCorrections =>
      $$DipReadingCorrectionsTableTableManager(_db, _db.dipReadingCorrections);
  $$TankAuditEventsTableTableManager get tankAuditEvents =>
      $$TankAuditEventsTableTableManager(_db, _db.tankAuditEvents);
  $$NozzleProductMappingEventsTableTableManager
  get nozzleProductMappingEvents =>
      $$NozzleProductMappingEventsTableTableManager(
        _db,
        _db.nozzleProductMappingEvents,
      );
  $$CalibrationEditAuditEventsTableTableManager
  get calibrationEditAuditEvents =>
      $$CalibrationEditAuditEventsTableTableManager(
        _db,
        _db.calibrationEditAuditEvents,
      );
  $$ShiftOperatorMappingEventsTableTableManager
  get shiftOperatorMappingEvents =>
      $$ShiftOperatorMappingEventsTableTableManager(
        _db,
        _db.shiftOperatorMappingEvents,
      );
}
