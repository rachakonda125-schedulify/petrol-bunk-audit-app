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
          ..write('isVerified: $isVerified, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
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
  final String employeeName;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String status;
  final DateTime createdAt;
  const Shift({
    required this.id,
    required this.outletId,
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
    String? employeeName,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    String? status,
    DateTime? createdAt,
  }) => Shift(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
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
          other.employeeName == this.employeeName &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class ShiftsCompanion extends UpdateCompanion<Shift> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> employeeName;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ShiftsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $OutletsTable outlets = $OutletsTable(this);
  late final $PumpsTable pumps = $PumpsTable(this);
  late final $PumpFacesTable pumpFaces = $PumpFacesTable(this);
  late final $NozzlesTable nozzles = $NozzlesTable(this);
  late final $ShiftsTable shifts = $ShiftsTable(this);
  late final $ShiftNozzleAssignmentsTable shiftNozzleAssignments =
      $ShiftNozzleAssignmentsTable(this);
  late final $NozzleReadingsTable nozzleReadings = $NozzleReadingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    outlets,
    pumps,
    pumpFaces,
    nozzles,
    shifts,
    shiftNozzleAssignments,
    nozzleReadings,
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
            bool shiftsRefs,
            bool nozzleReadingsRefs,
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
                shiftsRefs = false,
                nozzleReadingsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (pumpsRefs) db.pumps,
                    if (nozzlesRefs) db.nozzles,
                    if (shiftsRefs) db.shifts,
                    if (nozzleReadingsRefs) db.nozzleReadings,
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
        bool shiftsRefs,
        bool nozzleReadingsRefs,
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
            bool shiftNozzleAssignmentsRefs,
            bool nozzleReadingsRefs,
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
                shiftNozzleAssignmentsRefs = false,
                nozzleReadingsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (shiftNozzleAssignmentsRefs) db.shiftNozzleAssignments,
                    if (nozzleReadingsRefs) db.nozzleReadings,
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
        bool shiftNozzleAssignmentsRefs,
        bool nozzleReadingsRefs,
      })
    >;
typedef $$ShiftsTableCreateCompanionBuilder = ShiftsCompanion Function({
  required String id,
  required String outletId,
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
                Value<String> employeeName = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShiftsCompanion(
                id: id,
                outletId: outletId,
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
                required String employeeName,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ShiftsCompanion.insert(
                id: id,
                outletId: outletId,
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
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (shiftNozzleAssignmentsRefs) db.shiftNozzleAssignments,
                    if (nozzleReadingsRefs) db.nozzleReadings,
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
          PrefetchHooks Function({bool outletId, bool nozzleId, bool shiftId})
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
              ({outletId = false, nozzleId = false, shiftId = false}) {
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
      PrefetchHooks Function({bool outletId, bool nozzleId, bool shiftId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$OutletsTableTableManager get outlets =>
      $$OutletsTableTableManager(_db, _db.outlets);
  $$PumpsTableTableManager get pumps =>
      $$PumpsTableTableManager(_db, _db.pumps);
  $$PumpFacesTableTableManager get pumpFaces =>
      $$PumpFacesTableTableManager(_db, _db.pumpFaces);
  $$NozzlesTableTableManager get nozzles =>
      $$NozzlesTableTableManager(_db, _db.nozzles);
  $$ShiftsTableTableManager get shifts =>
      $$ShiftsTableTableManager(_db, _db.shifts);
  $$ShiftNozzleAssignmentsTableTableManager get shiftNozzleAssignments =>
      $$ShiftNozzleAssignmentsTableTableManager(
        _db,
        _db.shiftNozzleAssignments,
      );
  $$NozzleReadingsTableTableManager get nozzleReadings =>
      $$NozzleReadingsTableTableManager(_db, _db.nozzleReadings);
}
