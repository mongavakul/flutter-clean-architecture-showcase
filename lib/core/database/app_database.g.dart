// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DriversTable extends Drivers with TableInfo<$DriversTable, Driver> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriversTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleModelMeta = const VerificationMeta(
    'vehicleModel',
  );
  @override
  late final GeneratedColumn<String> vehicleModel = GeneratedColumn<String>(
    'vehicle_model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehiclePlateMeta = const VerificationMeta(
    'vehiclePlate',
  );
  @override
  late final GeneratedColumn<String> vehiclePlate = GeneratedColumn<String>(
    'vehicle_plate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _licenseNumberMeta = const VerificationMeta(
    'licenseNumber',
  );
  @override
  late final GeneratedColumn<String> licenseNumber = GeneratedColumn<String>(
    'license_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isOnlineMeta = const VerificationMeta(
    'isOnline',
  );
  @override
  late final GeneratedColumn<bool> isOnline = GeneratedColumn<bool>(
    'is_online',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_online" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _rememberMeMeta = const VerificationMeta(
    'rememberMe',
  );
  @override
  late final GeneratedColumn<bool> rememberMe = GeneratedColumn<bool>(
    'remember_me',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remember_me" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isLoggedInMeta = const VerificationMeta(
    'isLoggedIn',
  );
  @override
  late final GeneratedColumn<bool> isLoggedIn = GeneratedColumn<bool>(
    'is_logged_in',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_logged_in" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _baseTotalDeliveriesMeta =
      const VerificationMeta('baseTotalDeliveries');
  @override
  late final GeneratedColumn<int> baseTotalDeliveries = GeneratedColumn<int>(
    'base_total_deliveries',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(142),
  );
  static const VerificationMeta _baseCompletedDeliveriesMeta =
      const VerificationMeta('baseCompletedDeliveries');
  @override
  late final GeneratedColumn<int> baseCompletedDeliveries =
      GeneratedColumn<int>(
        'base_completed_deliveries',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(136),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    email,
    phone,
    vehicleModel,
    vehiclePlate,
    licenseNumber,
    isOnline,
    rememberMe,
    isLoggedIn,
    baseTotalDeliveries,
    baseCompletedDeliveries,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drivers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Driver> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('vehicle_model')) {
      context.handle(
        _vehicleModelMeta,
        vehicleModel.isAcceptableOrUnknown(
          data['vehicle_model']!,
          _vehicleModelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_vehicleModelMeta);
    }
    if (data.containsKey('vehicle_plate')) {
      context.handle(
        _vehiclePlateMeta,
        vehiclePlate.isAcceptableOrUnknown(
          data['vehicle_plate']!,
          _vehiclePlateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_vehiclePlateMeta);
    }
    if (data.containsKey('license_number')) {
      context.handle(
        _licenseNumberMeta,
        licenseNumber.isAcceptableOrUnknown(
          data['license_number']!,
          _licenseNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_licenseNumberMeta);
    }
    if (data.containsKey('is_online')) {
      context.handle(
        _isOnlineMeta,
        isOnline.isAcceptableOrUnknown(data['is_online']!, _isOnlineMeta),
      );
    }
    if (data.containsKey('remember_me')) {
      context.handle(
        _rememberMeMeta,
        rememberMe.isAcceptableOrUnknown(data['remember_me']!, _rememberMeMeta),
      );
    }
    if (data.containsKey('is_logged_in')) {
      context.handle(
        _isLoggedInMeta,
        isLoggedIn.isAcceptableOrUnknown(
          data['is_logged_in']!,
          _isLoggedInMeta,
        ),
      );
    }
    if (data.containsKey('base_total_deliveries')) {
      context.handle(
        _baseTotalDeliveriesMeta,
        baseTotalDeliveries.isAcceptableOrUnknown(
          data['base_total_deliveries']!,
          _baseTotalDeliveriesMeta,
        ),
      );
    }
    if (data.containsKey('base_completed_deliveries')) {
      context.handle(
        _baseCompletedDeliveriesMeta,
        baseCompletedDeliveries.isAcceptableOrUnknown(
          data['base_completed_deliveries']!,
          _baseCompletedDeliveriesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Driver map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Driver(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      vehicleModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_model'],
      )!,
      vehiclePlate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_plate'],
      )!,
      licenseNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_number'],
      )!,
      isOnline: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_online'],
      )!,
      rememberMe: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remember_me'],
      )!,
      isLoggedIn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_logged_in'],
      )!,
      baseTotalDeliveries: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_total_deliveries'],
      )!,
      baseCompletedDeliveries: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_completed_deliveries'],
      )!,
    );
  }

  @override
  $DriversTable createAlias(String alias) {
    return $DriversTable(attachedDatabase, alias);
  }
}

class Driver extends DataClass implements Insertable<Driver> {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String vehicleModel;
  final String vehiclePlate;
  final String licenseNumber;
  final bool isOnline;
  final bool rememberMe;
  final bool isLoggedIn;
  final int baseTotalDeliveries;
  final int baseCompletedDeliveries;
  const Driver({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.vehicleModel,
    required this.vehiclePlate,
    required this.licenseNumber,
    required this.isOnline,
    required this.rememberMe,
    required this.isLoggedIn,
    required this.baseTotalDeliveries,
    required this.baseCompletedDeliveries,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['email'] = Variable<String>(email);
    map['phone'] = Variable<String>(phone);
    map['vehicle_model'] = Variable<String>(vehicleModel);
    map['vehicle_plate'] = Variable<String>(vehiclePlate);
    map['license_number'] = Variable<String>(licenseNumber);
    map['is_online'] = Variable<bool>(isOnline);
    map['remember_me'] = Variable<bool>(rememberMe);
    map['is_logged_in'] = Variable<bool>(isLoggedIn);
    map['base_total_deliveries'] = Variable<int>(baseTotalDeliveries);
    map['base_completed_deliveries'] = Variable<int>(baseCompletedDeliveries);
    return map;
  }

  DriversCompanion toCompanion(bool nullToAbsent) {
    return DriversCompanion(
      id: Value(id),
      name: Value(name),
      email: Value(email),
      phone: Value(phone),
      vehicleModel: Value(vehicleModel),
      vehiclePlate: Value(vehiclePlate),
      licenseNumber: Value(licenseNumber),
      isOnline: Value(isOnline),
      rememberMe: Value(rememberMe),
      isLoggedIn: Value(isLoggedIn),
      baseTotalDeliveries: Value(baseTotalDeliveries),
      baseCompletedDeliveries: Value(baseCompletedDeliveries),
    );
  }

  factory Driver.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Driver(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      email: serializer.fromJson<String>(json['email']),
      phone: serializer.fromJson<String>(json['phone']),
      vehicleModel: serializer.fromJson<String>(json['vehicleModel']),
      vehiclePlate: serializer.fromJson<String>(json['vehiclePlate']),
      licenseNumber: serializer.fromJson<String>(json['licenseNumber']),
      isOnline: serializer.fromJson<bool>(json['isOnline']),
      rememberMe: serializer.fromJson<bool>(json['rememberMe']),
      isLoggedIn: serializer.fromJson<bool>(json['isLoggedIn']),
      baseTotalDeliveries: serializer.fromJson<int>(
        json['baseTotalDeliveries'],
      ),
      baseCompletedDeliveries: serializer.fromJson<int>(
        json['baseCompletedDeliveries'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'email': serializer.toJson<String>(email),
      'phone': serializer.toJson<String>(phone),
      'vehicleModel': serializer.toJson<String>(vehicleModel),
      'vehiclePlate': serializer.toJson<String>(vehiclePlate),
      'licenseNumber': serializer.toJson<String>(licenseNumber),
      'isOnline': serializer.toJson<bool>(isOnline),
      'rememberMe': serializer.toJson<bool>(rememberMe),
      'isLoggedIn': serializer.toJson<bool>(isLoggedIn),
      'baseTotalDeliveries': serializer.toJson<int>(baseTotalDeliveries),
      'baseCompletedDeliveries': serializer.toJson<int>(
        baseCompletedDeliveries,
      ),
    };
  }

  Driver copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? vehicleModel,
    String? vehiclePlate,
    String? licenseNumber,
    bool? isOnline,
    bool? rememberMe,
    bool? isLoggedIn,
    int? baseTotalDeliveries,
    int? baseCompletedDeliveries,
  }) => Driver(
    id: id ?? this.id,
    name: name ?? this.name,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    vehicleModel: vehicleModel ?? this.vehicleModel,
    vehiclePlate: vehiclePlate ?? this.vehiclePlate,
    licenseNumber: licenseNumber ?? this.licenseNumber,
    isOnline: isOnline ?? this.isOnline,
    rememberMe: rememberMe ?? this.rememberMe,
    isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    baseTotalDeliveries: baseTotalDeliveries ?? this.baseTotalDeliveries,
    baseCompletedDeliveries:
        baseCompletedDeliveries ?? this.baseCompletedDeliveries,
  );
  Driver copyWithCompanion(DriversCompanion data) {
    return Driver(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      vehicleModel: data.vehicleModel.present
          ? data.vehicleModel.value
          : this.vehicleModel,
      vehiclePlate: data.vehiclePlate.present
          ? data.vehiclePlate.value
          : this.vehiclePlate,
      licenseNumber: data.licenseNumber.present
          ? data.licenseNumber.value
          : this.licenseNumber,
      isOnline: data.isOnline.present ? data.isOnline.value : this.isOnline,
      rememberMe: data.rememberMe.present
          ? data.rememberMe.value
          : this.rememberMe,
      isLoggedIn: data.isLoggedIn.present
          ? data.isLoggedIn.value
          : this.isLoggedIn,
      baseTotalDeliveries: data.baseTotalDeliveries.present
          ? data.baseTotalDeliveries.value
          : this.baseTotalDeliveries,
      baseCompletedDeliveries: data.baseCompletedDeliveries.present
          ? data.baseCompletedDeliveries.value
          : this.baseCompletedDeliveries,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Driver(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('vehicleModel: $vehicleModel, ')
          ..write('vehiclePlate: $vehiclePlate, ')
          ..write('licenseNumber: $licenseNumber, ')
          ..write('isOnline: $isOnline, ')
          ..write('rememberMe: $rememberMe, ')
          ..write('isLoggedIn: $isLoggedIn, ')
          ..write('baseTotalDeliveries: $baseTotalDeliveries, ')
          ..write('baseCompletedDeliveries: $baseCompletedDeliveries')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    email,
    phone,
    vehicleModel,
    vehiclePlate,
    licenseNumber,
    isOnline,
    rememberMe,
    isLoggedIn,
    baseTotalDeliveries,
    baseCompletedDeliveries,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Driver &&
          other.id == this.id &&
          other.name == this.name &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.vehicleModel == this.vehicleModel &&
          other.vehiclePlate == this.vehiclePlate &&
          other.licenseNumber == this.licenseNumber &&
          other.isOnline == this.isOnline &&
          other.rememberMe == this.rememberMe &&
          other.isLoggedIn == this.isLoggedIn &&
          other.baseTotalDeliveries == this.baseTotalDeliveries &&
          other.baseCompletedDeliveries == this.baseCompletedDeliveries);
}

class DriversCompanion extends UpdateCompanion<Driver> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> email;
  final Value<String> phone;
  final Value<String> vehicleModel;
  final Value<String> vehiclePlate;
  final Value<String> licenseNumber;
  final Value<bool> isOnline;
  final Value<bool> rememberMe;
  final Value<bool> isLoggedIn;
  final Value<int> baseTotalDeliveries;
  final Value<int> baseCompletedDeliveries;
  final Value<int> rowid;
  const DriversCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.vehicleModel = const Value.absent(),
    this.vehiclePlate = const Value.absent(),
    this.licenseNumber = const Value.absent(),
    this.isOnline = const Value.absent(),
    this.rememberMe = const Value.absent(),
    this.isLoggedIn = const Value.absent(),
    this.baseTotalDeliveries = const Value.absent(),
    this.baseCompletedDeliveries = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DriversCompanion.insert({
    required String id,
    required String name,
    required String email,
    required String phone,
    required String vehicleModel,
    required String vehiclePlate,
    required String licenseNumber,
    this.isOnline = const Value.absent(),
    this.rememberMe = const Value.absent(),
    this.isLoggedIn = const Value.absent(),
    this.baseTotalDeliveries = const Value.absent(),
    this.baseCompletedDeliveries = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       email = Value(email),
       phone = Value(phone),
       vehicleModel = Value(vehicleModel),
       vehiclePlate = Value(vehiclePlate),
       licenseNumber = Value(licenseNumber);
  static Insertable<Driver> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<String>? vehicleModel,
    Expression<String>? vehiclePlate,
    Expression<String>? licenseNumber,
    Expression<bool>? isOnline,
    Expression<bool>? rememberMe,
    Expression<bool>? isLoggedIn,
    Expression<int>? baseTotalDeliveries,
    Expression<int>? baseCompletedDeliveries,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (vehicleModel != null) 'vehicle_model': vehicleModel,
      if (vehiclePlate != null) 'vehicle_plate': vehiclePlate,
      if (licenseNumber != null) 'license_number': licenseNumber,
      if (isOnline != null) 'is_online': isOnline,
      if (rememberMe != null) 'remember_me': rememberMe,
      if (isLoggedIn != null) 'is_logged_in': isLoggedIn,
      if (baseTotalDeliveries != null)
        'base_total_deliveries': baseTotalDeliveries,
      if (baseCompletedDeliveries != null)
        'base_completed_deliveries': baseCompletedDeliveries,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DriversCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? email,
    Value<String>? phone,
    Value<String>? vehicleModel,
    Value<String>? vehiclePlate,
    Value<String>? licenseNumber,
    Value<bool>? isOnline,
    Value<bool>? rememberMe,
    Value<bool>? isLoggedIn,
    Value<int>? baseTotalDeliveries,
    Value<int>? baseCompletedDeliveries,
    Value<int>? rowid,
  }) {
    return DriversCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      vehicleModel: vehicleModel ?? this.vehicleModel,
      vehiclePlate: vehiclePlate ?? this.vehiclePlate,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      isOnline: isOnline ?? this.isOnline,
      rememberMe: rememberMe ?? this.rememberMe,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      baseTotalDeliveries: baseTotalDeliveries ?? this.baseTotalDeliveries,
      baseCompletedDeliveries:
          baseCompletedDeliveries ?? this.baseCompletedDeliveries,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (vehicleModel.present) {
      map['vehicle_model'] = Variable<String>(vehicleModel.value);
    }
    if (vehiclePlate.present) {
      map['vehicle_plate'] = Variable<String>(vehiclePlate.value);
    }
    if (licenseNumber.present) {
      map['license_number'] = Variable<String>(licenseNumber.value);
    }
    if (isOnline.present) {
      map['is_online'] = Variable<bool>(isOnline.value);
    }
    if (rememberMe.present) {
      map['remember_me'] = Variable<bool>(rememberMe.value);
    }
    if (isLoggedIn.present) {
      map['is_logged_in'] = Variable<bool>(isLoggedIn.value);
    }
    if (baseTotalDeliveries.present) {
      map['base_total_deliveries'] = Variable<int>(baseTotalDeliveries.value);
    }
    if (baseCompletedDeliveries.present) {
      map['base_completed_deliveries'] = Variable<int>(
        baseCompletedDeliveries.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriversCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('vehicleModel: $vehicleModel, ')
          ..write('vehiclePlate: $vehiclePlate, ')
          ..write('licenseNumber: $licenseNumber, ')
          ..write('isOnline: $isOnline, ')
          ..write('rememberMe: $rememberMe, ')
          ..write('isLoggedIn: $isLoggedIn, ')
          ..write('baseTotalDeliveries: $baseTotalDeliveries, ')
          ..write('baseCompletedDeliveries: $baseCompletedDeliveries, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShipmentsTable extends Shipments
    with TableInfo<$ShipmentsTable, Shipment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShipmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceNumberMeta = const VerificationMeta(
    'referenceNumber',
  );
  @override
  late final GeneratedColumn<String> referenceNumber = GeneratedColumn<String>(
    'reference_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerPhoneMeta = const VerificationMeta(
    'customerPhone',
  );
  @override
  late final GeneratedColumn<String> customerPhone = GeneratedColumn<String>(
    'customer_phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerEmailMeta = const VerificationMeta(
    'customerEmail',
  );
  @override
  late final GeneratedColumn<String> customerEmail = GeneratedColumn<String>(
    'customer_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pickupHubNameMeta = const VerificationMeta(
    'pickupHubName',
  );
  @override
  late final GeneratedColumn<String> pickupHubName = GeneratedColumn<String>(
    'pickup_hub_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pickupAddressMeta = const VerificationMeta(
    'pickupAddress',
  );
  @override
  late final GeneratedColumn<String> pickupAddress = GeneratedColumn<String>(
    'pickup_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pickupLatMeta = const VerificationMeta(
    'pickupLat',
  );
  @override
  late final GeneratedColumn<double> pickupLat = GeneratedColumn<double>(
    'pickup_lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pickupLngMeta = const VerificationMeta(
    'pickupLng',
  );
  @override
  late final GeneratedColumn<double> pickupLng = GeneratedColumn<double>(
    'pickup_lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryAddressMeta = const VerificationMeta(
    'deliveryAddress',
  );
  @override
  late final GeneratedColumn<String> deliveryAddress = GeneratedColumn<String>(
    'delivery_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryLatMeta = const VerificationMeta(
    'deliveryLat',
  );
  @override
  late final GeneratedColumn<double> deliveryLat = GeneratedColumn<double>(
    'delivery_lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryLngMeta = const VerificationMeta(
    'deliveryLng',
  );
  @override
  late final GeneratedColumn<double> deliveryLng = GeneratedColumn<double>(
    'delivery_lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packageDescriptionMeta =
      const VerificationMeta('packageDescription');
  @override
  late final GeneratedColumn<String> packageDescription =
      GeneratedColumn<String>(
        'package_description',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _packageWeightKgMeta = const VerificationMeta(
    'packageWeightKg',
  );
  @override
  late final GeneratedColumn<double> packageWeightKg = GeneratedColumn<double>(
    'package_weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packageCountMeta = const VerificationMeta(
    'packageCount',
  );
  @override
  late final GeneratedColumn<int> packageCount = GeneratedColumn<int>(
    'package_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryInstructionsMeta =
      const VerificationMeta('deliveryInstructions');
  @override
  late final GeneratedColumn<String> deliveryInstructions =
      GeneratedColumn<String>(
        'delivery_instructions',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedDeliveryAtMeta =
      const VerificationMeta('expectedDeliveryAt');
  @override
  late final GeneratedColumn<DateTime> expectedDeliveryAt =
      GeneratedColumn<DateTime>(
        'expected_delivery_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _estimatedDurationMinutesMeta =
      const VerificationMeta('estimatedDurationMinutes');
  @override
  late final GeneratedColumn<int> estimatedDurationMinutes =
      GeneratedColumn<int>(
        'estimated_duration_minutes',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _distanceKmMeta = const VerificationMeta(
    'distanceKm',
  );
  @override
  late final GeneratedColumn<double> distanceKm = GeneratedColumn<double>(
    'distance_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _failureReasonMeta = const VerificationMeta(
    'failureReason',
  );
  @override
  late final GeneratedColumn<String> failureReason = GeneratedColumn<String>(
    'failure_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    referenceNumber,
    customerId,
    customerName,
    customerPhone,
    customerEmail,
    pickupHubName,
    pickupAddress,
    pickupLat,
    pickupLng,
    deliveryAddress,
    deliveryLat,
    deliveryLng,
    packageDescription,
    packageWeightKg,
    packageCount,
    deliveryInstructions,
    priority,
    status,
    expectedDeliveryAt,
    estimatedDurationMinutes,
    distanceKm,
    failureReason,
    updatedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shipments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Shipment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('reference_number')) {
      context.handle(
        _referenceNumberMeta,
        referenceNumber.isAcceptableOrUnknown(
          data['reference_number']!,
          _referenceNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_referenceNumberMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerNameMeta);
    }
    if (data.containsKey('customer_phone')) {
      context.handle(
        _customerPhoneMeta,
        customerPhone.isAcceptableOrUnknown(
          data['customer_phone']!,
          _customerPhoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerPhoneMeta);
    }
    if (data.containsKey('customer_email')) {
      context.handle(
        _customerEmailMeta,
        customerEmail.isAcceptableOrUnknown(
          data['customer_email']!,
          _customerEmailMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerEmailMeta);
    }
    if (data.containsKey('pickup_hub_name')) {
      context.handle(
        _pickupHubNameMeta,
        pickupHubName.isAcceptableOrUnknown(
          data['pickup_hub_name']!,
          _pickupHubNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pickupHubNameMeta);
    }
    if (data.containsKey('pickup_address')) {
      context.handle(
        _pickupAddressMeta,
        pickupAddress.isAcceptableOrUnknown(
          data['pickup_address']!,
          _pickupAddressMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pickupAddressMeta);
    }
    if (data.containsKey('pickup_lat')) {
      context.handle(
        _pickupLatMeta,
        pickupLat.isAcceptableOrUnknown(data['pickup_lat']!, _pickupLatMeta),
      );
    } else if (isInserting) {
      context.missing(_pickupLatMeta);
    }
    if (data.containsKey('pickup_lng')) {
      context.handle(
        _pickupLngMeta,
        pickupLng.isAcceptableOrUnknown(data['pickup_lng']!, _pickupLngMeta),
      );
    } else if (isInserting) {
      context.missing(_pickupLngMeta);
    }
    if (data.containsKey('delivery_address')) {
      context.handle(
        _deliveryAddressMeta,
        deliveryAddress.isAcceptableOrUnknown(
          data['delivery_address']!,
          _deliveryAddressMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deliveryAddressMeta);
    }
    if (data.containsKey('delivery_lat')) {
      context.handle(
        _deliveryLatMeta,
        deliveryLat.isAcceptableOrUnknown(
          data['delivery_lat']!,
          _deliveryLatMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deliveryLatMeta);
    }
    if (data.containsKey('delivery_lng')) {
      context.handle(
        _deliveryLngMeta,
        deliveryLng.isAcceptableOrUnknown(
          data['delivery_lng']!,
          _deliveryLngMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deliveryLngMeta);
    }
    if (data.containsKey('package_description')) {
      context.handle(
        _packageDescriptionMeta,
        packageDescription.isAcceptableOrUnknown(
          data['package_description']!,
          _packageDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageDescriptionMeta);
    }
    if (data.containsKey('package_weight_kg')) {
      context.handle(
        _packageWeightKgMeta,
        packageWeightKg.isAcceptableOrUnknown(
          data['package_weight_kg']!,
          _packageWeightKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageWeightKgMeta);
    }
    if (data.containsKey('package_count')) {
      context.handle(
        _packageCountMeta,
        packageCount.isAcceptableOrUnknown(
          data['package_count']!,
          _packageCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageCountMeta);
    }
    if (data.containsKey('delivery_instructions')) {
      context.handle(
        _deliveryInstructionsMeta,
        deliveryInstructions.isAcceptableOrUnknown(
          data['delivery_instructions']!,
          _deliveryInstructionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deliveryInstructionsMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('expected_delivery_at')) {
      context.handle(
        _expectedDeliveryAtMeta,
        expectedDeliveryAt.isAcceptableOrUnknown(
          data['expected_delivery_at']!,
          _expectedDeliveryAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedDeliveryAtMeta);
    }
    if (data.containsKey('estimated_duration_minutes')) {
      context.handle(
        _estimatedDurationMinutesMeta,
        estimatedDurationMinutes.isAcceptableOrUnknown(
          data['estimated_duration_minutes']!,
          _estimatedDurationMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_estimatedDurationMinutesMeta);
    }
    if (data.containsKey('distance_km')) {
      context.handle(
        _distanceKmMeta,
        distanceKm.isAcceptableOrUnknown(data['distance_km']!, _distanceKmMeta),
      );
    } else if (isInserting) {
      context.missing(_distanceKmMeta);
    }
    if (data.containsKey('failure_reason')) {
      context.handle(
        _failureReasonMeta,
        failureReason.isAcceptableOrUnknown(
          data['failure_reason']!,
          _failureReasonMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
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
  Shipment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Shipment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      referenceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_number'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      )!,
      customerPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_phone'],
      )!,
      customerEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_email'],
      )!,
      pickupHubName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pickup_hub_name'],
      )!,
      pickupAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pickup_address'],
      )!,
      pickupLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pickup_lat'],
      )!,
      pickupLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pickup_lng'],
      )!,
      deliveryAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_address'],
      )!,
      deliveryLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}delivery_lat'],
      )!,
      deliveryLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}delivery_lng'],
      )!,
      packageDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_description'],
      )!,
      packageWeightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}package_weight_kg'],
      )!,
      packageCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}package_count'],
      )!,
      deliveryInstructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_instructions'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      expectedDeliveryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expected_delivery_at'],
      )!,
      estimatedDurationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_duration_minutes'],
      )!,
      distanceKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_km'],
      )!,
      failureReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}failure_reason'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ShipmentsTable createAlias(String alias) {
    return $ShipmentsTable(attachedDatabase, alias);
  }
}

class Shipment extends DataClass implements Insertable<Shipment> {
  final String id;
  final String referenceNumber;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String customerEmail;
  final String pickupHubName;
  final String pickupAddress;
  final double pickupLat;
  final double pickupLng;
  final String deliveryAddress;
  final double deliveryLat;
  final double deliveryLng;
  final String packageDescription;
  final double packageWeightKg;
  final int packageCount;
  final String deliveryInstructions;
  final String priority;
  final String status;
  final DateTime expectedDeliveryAt;
  final int estimatedDurationMinutes;
  final double distanceKm;
  final String? failureReason;
  final DateTime updatedAt;
  final DateTime createdAt;
  const Shipment({
    required this.id,
    required this.referenceNumber,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerEmail,
    required this.pickupHubName,
    required this.pickupAddress,
    required this.pickupLat,
    required this.pickupLng,
    required this.deliveryAddress,
    required this.deliveryLat,
    required this.deliveryLng,
    required this.packageDescription,
    required this.packageWeightKg,
    required this.packageCount,
    required this.deliveryInstructions,
    required this.priority,
    required this.status,
    required this.expectedDeliveryAt,
    required this.estimatedDurationMinutes,
    required this.distanceKm,
    this.failureReason,
    required this.updatedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['reference_number'] = Variable<String>(referenceNumber);
    map['customer_id'] = Variable<String>(customerId);
    map['customer_name'] = Variable<String>(customerName);
    map['customer_phone'] = Variable<String>(customerPhone);
    map['customer_email'] = Variable<String>(customerEmail);
    map['pickup_hub_name'] = Variable<String>(pickupHubName);
    map['pickup_address'] = Variable<String>(pickupAddress);
    map['pickup_lat'] = Variable<double>(pickupLat);
    map['pickup_lng'] = Variable<double>(pickupLng);
    map['delivery_address'] = Variable<String>(deliveryAddress);
    map['delivery_lat'] = Variable<double>(deliveryLat);
    map['delivery_lng'] = Variable<double>(deliveryLng);
    map['package_description'] = Variable<String>(packageDescription);
    map['package_weight_kg'] = Variable<double>(packageWeightKg);
    map['package_count'] = Variable<int>(packageCount);
    map['delivery_instructions'] = Variable<String>(deliveryInstructions);
    map['priority'] = Variable<String>(priority);
    map['status'] = Variable<String>(status);
    map['expected_delivery_at'] = Variable<DateTime>(expectedDeliveryAt);
    map['estimated_duration_minutes'] = Variable<int>(estimatedDurationMinutes);
    map['distance_km'] = Variable<double>(distanceKm);
    if (!nullToAbsent || failureReason != null) {
      map['failure_reason'] = Variable<String>(failureReason);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ShipmentsCompanion toCompanion(bool nullToAbsent) {
    return ShipmentsCompanion(
      id: Value(id),
      referenceNumber: Value(referenceNumber),
      customerId: Value(customerId),
      customerName: Value(customerName),
      customerPhone: Value(customerPhone),
      customerEmail: Value(customerEmail),
      pickupHubName: Value(pickupHubName),
      pickupAddress: Value(pickupAddress),
      pickupLat: Value(pickupLat),
      pickupLng: Value(pickupLng),
      deliveryAddress: Value(deliveryAddress),
      deliveryLat: Value(deliveryLat),
      deliveryLng: Value(deliveryLng),
      packageDescription: Value(packageDescription),
      packageWeightKg: Value(packageWeightKg),
      packageCount: Value(packageCount),
      deliveryInstructions: Value(deliveryInstructions),
      priority: Value(priority),
      status: Value(status),
      expectedDeliveryAt: Value(expectedDeliveryAt),
      estimatedDurationMinutes: Value(estimatedDurationMinutes),
      distanceKm: Value(distanceKm),
      failureReason: failureReason == null && nullToAbsent
          ? const Value.absent()
          : Value(failureReason),
      updatedAt: Value(updatedAt),
      createdAt: Value(createdAt),
    );
  }

  factory Shipment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Shipment(
      id: serializer.fromJson<String>(json['id']),
      referenceNumber: serializer.fromJson<String>(json['referenceNumber']),
      customerId: serializer.fromJson<String>(json['customerId']),
      customerName: serializer.fromJson<String>(json['customerName']),
      customerPhone: serializer.fromJson<String>(json['customerPhone']),
      customerEmail: serializer.fromJson<String>(json['customerEmail']),
      pickupHubName: serializer.fromJson<String>(json['pickupHubName']),
      pickupAddress: serializer.fromJson<String>(json['pickupAddress']),
      pickupLat: serializer.fromJson<double>(json['pickupLat']),
      pickupLng: serializer.fromJson<double>(json['pickupLng']),
      deliveryAddress: serializer.fromJson<String>(json['deliveryAddress']),
      deliveryLat: serializer.fromJson<double>(json['deliveryLat']),
      deliveryLng: serializer.fromJson<double>(json['deliveryLng']),
      packageDescription: serializer.fromJson<String>(
        json['packageDescription'],
      ),
      packageWeightKg: serializer.fromJson<double>(json['packageWeightKg']),
      packageCount: serializer.fromJson<int>(json['packageCount']),
      deliveryInstructions: serializer.fromJson<String>(
        json['deliveryInstructions'],
      ),
      priority: serializer.fromJson<String>(json['priority']),
      status: serializer.fromJson<String>(json['status']),
      expectedDeliveryAt: serializer.fromJson<DateTime>(
        json['expectedDeliveryAt'],
      ),
      estimatedDurationMinutes: serializer.fromJson<int>(
        json['estimatedDurationMinutes'],
      ),
      distanceKm: serializer.fromJson<double>(json['distanceKm']),
      failureReason: serializer.fromJson<String?>(json['failureReason']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'referenceNumber': serializer.toJson<String>(referenceNumber),
      'customerId': serializer.toJson<String>(customerId),
      'customerName': serializer.toJson<String>(customerName),
      'customerPhone': serializer.toJson<String>(customerPhone),
      'customerEmail': serializer.toJson<String>(customerEmail),
      'pickupHubName': serializer.toJson<String>(pickupHubName),
      'pickupAddress': serializer.toJson<String>(pickupAddress),
      'pickupLat': serializer.toJson<double>(pickupLat),
      'pickupLng': serializer.toJson<double>(pickupLng),
      'deliveryAddress': serializer.toJson<String>(deliveryAddress),
      'deliveryLat': serializer.toJson<double>(deliveryLat),
      'deliveryLng': serializer.toJson<double>(deliveryLng),
      'packageDescription': serializer.toJson<String>(packageDescription),
      'packageWeightKg': serializer.toJson<double>(packageWeightKg),
      'packageCount': serializer.toJson<int>(packageCount),
      'deliveryInstructions': serializer.toJson<String>(deliveryInstructions),
      'priority': serializer.toJson<String>(priority),
      'status': serializer.toJson<String>(status),
      'expectedDeliveryAt': serializer.toJson<DateTime>(expectedDeliveryAt),
      'estimatedDurationMinutes': serializer.toJson<int>(
        estimatedDurationMinutes,
      ),
      'distanceKm': serializer.toJson<double>(distanceKm),
      'failureReason': serializer.toJson<String?>(failureReason),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Shipment copyWith({
    String? id,
    String? referenceNumber,
    String? customerId,
    String? customerName,
    String? customerPhone,
    String? customerEmail,
    String? pickupHubName,
    String? pickupAddress,
    double? pickupLat,
    double? pickupLng,
    String? deliveryAddress,
    double? deliveryLat,
    double? deliveryLng,
    String? packageDescription,
    double? packageWeightKg,
    int? packageCount,
    String? deliveryInstructions,
    String? priority,
    String? status,
    DateTime? expectedDeliveryAt,
    int? estimatedDurationMinutes,
    double? distanceKm,
    Value<String?> failureReason = const Value.absent(),
    DateTime? updatedAt,
    DateTime? createdAt,
  }) => Shipment(
    id: id ?? this.id,
    referenceNumber: referenceNumber ?? this.referenceNumber,
    customerId: customerId ?? this.customerId,
    customerName: customerName ?? this.customerName,
    customerPhone: customerPhone ?? this.customerPhone,
    customerEmail: customerEmail ?? this.customerEmail,
    pickupHubName: pickupHubName ?? this.pickupHubName,
    pickupAddress: pickupAddress ?? this.pickupAddress,
    pickupLat: pickupLat ?? this.pickupLat,
    pickupLng: pickupLng ?? this.pickupLng,
    deliveryAddress: deliveryAddress ?? this.deliveryAddress,
    deliveryLat: deliveryLat ?? this.deliveryLat,
    deliveryLng: deliveryLng ?? this.deliveryLng,
    packageDescription: packageDescription ?? this.packageDescription,
    packageWeightKg: packageWeightKg ?? this.packageWeightKg,
    packageCount: packageCount ?? this.packageCount,
    deliveryInstructions: deliveryInstructions ?? this.deliveryInstructions,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    expectedDeliveryAt: expectedDeliveryAt ?? this.expectedDeliveryAt,
    estimatedDurationMinutes:
        estimatedDurationMinutes ?? this.estimatedDurationMinutes,
    distanceKm: distanceKm ?? this.distanceKm,
    failureReason: failureReason.present
        ? failureReason.value
        : this.failureReason,
    updatedAt: updatedAt ?? this.updatedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  Shipment copyWithCompanion(ShipmentsCompanion data) {
    return Shipment(
      id: data.id.present ? data.id.value : this.id,
      referenceNumber: data.referenceNumber.present
          ? data.referenceNumber.value
          : this.referenceNumber,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      customerPhone: data.customerPhone.present
          ? data.customerPhone.value
          : this.customerPhone,
      customerEmail: data.customerEmail.present
          ? data.customerEmail.value
          : this.customerEmail,
      pickupHubName: data.pickupHubName.present
          ? data.pickupHubName.value
          : this.pickupHubName,
      pickupAddress: data.pickupAddress.present
          ? data.pickupAddress.value
          : this.pickupAddress,
      pickupLat: data.pickupLat.present ? data.pickupLat.value : this.pickupLat,
      pickupLng: data.pickupLng.present ? data.pickupLng.value : this.pickupLng,
      deliveryAddress: data.deliveryAddress.present
          ? data.deliveryAddress.value
          : this.deliveryAddress,
      deliveryLat: data.deliveryLat.present
          ? data.deliveryLat.value
          : this.deliveryLat,
      deliveryLng: data.deliveryLng.present
          ? data.deliveryLng.value
          : this.deliveryLng,
      packageDescription: data.packageDescription.present
          ? data.packageDescription.value
          : this.packageDescription,
      packageWeightKg: data.packageWeightKg.present
          ? data.packageWeightKg.value
          : this.packageWeightKg,
      packageCount: data.packageCount.present
          ? data.packageCount.value
          : this.packageCount,
      deliveryInstructions: data.deliveryInstructions.present
          ? data.deliveryInstructions.value
          : this.deliveryInstructions,
      priority: data.priority.present ? data.priority.value : this.priority,
      status: data.status.present ? data.status.value : this.status,
      expectedDeliveryAt: data.expectedDeliveryAt.present
          ? data.expectedDeliveryAt.value
          : this.expectedDeliveryAt,
      estimatedDurationMinutes: data.estimatedDurationMinutes.present
          ? data.estimatedDurationMinutes.value
          : this.estimatedDurationMinutes,
      distanceKm: data.distanceKm.present
          ? data.distanceKm.value
          : this.distanceKm,
      failureReason: data.failureReason.present
          ? data.failureReason.value
          : this.failureReason,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Shipment(')
          ..write('id: $id, ')
          ..write('referenceNumber: $referenceNumber, ')
          ..write('customerId: $customerId, ')
          ..write('customerName: $customerName, ')
          ..write('customerPhone: $customerPhone, ')
          ..write('customerEmail: $customerEmail, ')
          ..write('pickupHubName: $pickupHubName, ')
          ..write('pickupAddress: $pickupAddress, ')
          ..write('pickupLat: $pickupLat, ')
          ..write('pickupLng: $pickupLng, ')
          ..write('deliveryAddress: $deliveryAddress, ')
          ..write('deliveryLat: $deliveryLat, ')
          ..write('deliveryLng: $deliveryLng, ')
          ..write('packageDescription: $packageDescription, ')
          ..write('packageWeightKg: $packageWeightKg, ')
          ..write('packageCount: $packageCount, ')
          ..write('deliveryInstructions: $deliveryInstructions, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('expectedDeliveryAt: $expectedDeliveryAt, ')
          ..write('estimatedDurationMinutes: $estimatedDurationMinutes, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('failureReason: $failureReason, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    referenceNumber,
    customerId,
    customerName,
    customerPhone,
    customerEmail,
    pickupHubName,
    pickupAddress,
    pickupLat,
    pickupLng,
    deliveryAddress,
    deliveryLat,
    deliveryLng,
    packageDescription,
    packageWeightKg,
    packageCount,
    deliveryInstructions,
    priority,
    status,
    expectedDeliveryAt,
    estimatedDurationMinutes,
    distanceKm,
    failureReason,
    updatedAt,
    createdAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Shipment &&
          other.id == this.id &&
          other.referenceNumber == this.referenceNumber &&
          other.customerId == this.customerId &&
          other.customerName == this.customerName &&
          other.customerPhone == this.customerPhone &&
          other.customerEmail == this.customerEmail &&
          other.pickupHubName == this.pickupHubName &&
          other.pickupAddress == this.pickupAddress &&
          other.pickupLat == this.pickupLat &&
          other.pickupLng == this.pickupLng &&
          other.deliveryAddress == this.deliveryAddress &&
          other.deliveryLat == this.deliveryLat &&
          other.deliveryLng == this.deliveryLng &&
          other.packageDescription == this.packageDescription &&
          other.packageWeightKg == this.packageWeightKg &&
          other.packageCount == this.packageCount &&
          other.deliveryInstructions == this.deliveryInstructions &&
          other.priority == this.priority &&
          other.status == this.status &&
          other.expectedDeliveryAt == this.expectedDeliveryAt &&
          other.estimatedDurationMinutes == this.estimatedDurationMinutes &&
          other.distanceKm == this.distanceKm &&
          other.failureReason == this.failureReason &&
          other.updatedAt == this.updatedAt &&
          other.createdAt == this.createdAt);
}

class ShipmentsCompanion extends UpdateCompanion<Shipment> {
  final Value<String> id;
  final Value<String> referenceNumber;
  final Value<String> customerId;
  final Value<String> customerName;
  final Value<String> customerPhone;
  final Value<String> customerEmail;
  final Value<String> pickupHubName;
  final Value<String> pickupAddress;
  final Value<double> pickupLat;
  final Value<double> pickupLng;
  final Value<String> deliveryAddress;
  final Value<double> deliveryLat;
  final Value<double> deliveryLng;
  final Value<String> packageDescription;
  final Value<double> packageWeightKg;
  final Value<int> packageCount;
  final Value<String> deliveryInstructions;
  final Value<String> priority;
  final Value<String> status;
  final Value<DateTime> expectedDeliveryAt;
  final Value<int> estimatedDurationMinutes;
  final Value<double> distanceKm;
  final Value<String?> failureReason;
  final Value<DateTime> updatedAt;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ShipmentsCompanion({
    this.id = const Value.absent(),
    this.referenceNumber = const Value.absent(),
    this.customerId = const Value.absent(),
    this.customerName = const Value.absent(),
    this.customerPhone = const Value.absent(),
    this.customerEmail = const Value.absent(),
    this.pickupHubName = const Value.absent(),
    this.pickupAddress = const Value.absent(),
    this.pickupLat = const Value.absent(),
    this.pickupLng = const Value.absent(),
    this.deliveryAddress = const Value.absent(),
    this.deliveryLat = const Value.absent(),
    this.deliveryLng = const Value.absent(),
    this.packageDescription = const Value.absent(),
    this.packageWeightKg = const Value.absent(),
    this.packageCount = const Value.absent(),
    this.deliveryInstructions = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.expectedDeliveryAt = const Value.absent(),
    this.estimatedDurationMinutes = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.failureReason = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShipmentsCompanion.insert({
    required String id,
    required String referenceNumber,
    required String customerId,
    required String customerName,
    required String customerPhone,
    required String customerEmail,
    required String pickupHubName,
    required String pickupAddress,
    required double pickupLat,
    required double pickupLng,
    required String deliveryAddress,
    required double deliveryLat,
    required double deliveryLng,
    required String packageDescription,
    required double packageWeightKg,
    required int packageCount,
    required String deliveryInstructions,
    required String priority,
    required String status,
    required DateTime expectedDeliveryAt,
    required int estimatedDurationMinutes,
    required double distanceKm,
    this.failureReason = const Value.absent(),
    required DateTime updatedAt,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       referenceNumber = Value(referenceNumber),
       customerId = Value(customerId),
       customerName = Value(customerName),
       customerPhone = Value(customerPhone),
       customerEmail = Value(customerEmail),
       pickupHubName = Value(pickupHubName),
       pickupAddress = Value(pickupAddress),
       pickupLat = Value(pickupLat),
       pickupLng = Value(pickupLng),
       deliveryAddress = Value(deliveryAddress),
       deliveryLat = Value(deliveryLat),
       deliveryLng = Value(deliveryLng),
       packageDescription = Value(packageDescription),
       packageWeightKg = Value(packageWeightKg),
       packageCount = Value(packageCount),
       deliveryInstructions = Value(deliveryInstructions),
       priority = Value(priority),
       status = Value(status),
       expectedDeliveryAt = Value(expectedDeliveryAt),
       estimatedDurationMinutes = Value(estimatedDurationMinutes),
       distanceKm = Value(distanceKm),
       updatedAt = Value(updatedAt),
       createdAt = Value(createdAt);
  static Insertable<Shipment> custom({
    Expression<String>? id,
    Expression<String>? referenceNumber,
    Expression<String>? customerId,
    Expression<String>? customerName,
    Expression<String>? customerPhone,
    Expression<String>? customerEmail,
    Expression<String>? pickupHubName,
    Expression<String>? pickupAddress,
    Expression<double>? pickupLat,
    Expression<double>? pickupLng,
    Expression<String>? deliveryAddress,
    Expression<double>? deliveryLat,
    Expression<double>? deliveryLng,
    Expression<String>? packageDescription,
    Expression<double>? packageWeightKg,
    Expression<int>? packageCount,
    Expression<String>? deliveryInstructions,
    Expression<String>? priority,
    Expression<String>? status,
    Expression<DateTime>? expectedDeliveryAt,
    Expression<int>? estimatedDurationMinutes,
    Expression<double>? distanceKm,
    Expression<String>? failureReason,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (referenceNumber != null) 'reference_number': referenceNumber,
      if (customerId != null) 'customer_id': customerId,
      if (customerName != null) 'customer_name': customerName,
      if (customerPhone != null) 'customer_phone': customerPhone,
      if (customerEmail != null) 'customer_email': customerEmail,
      if (pickupHubName != null) 'pickup_hub_name': pickupHubName,
      if (pickupAddress != null) 'pickup_address': pickupAddress,
      if (pickupLat != null) 'pickup_lat': pickupLat,
      if (pickupLng != null) 'pickup_lng': pickupLng,
      if (deliveryAddress != null) 'delivery_address': deliveryAddress,
      if (deliveryLat != null) 'delivery_lat': deliveryLat,
      if (deliveryLng != null) 'delivery_lng': deliveryLng,
      if (packageDescription != null) 'package_description': packageDescription,
      if (packageWeightKg != null) 'package_weight_kg': packageWeightKg,
      if (packageCount != null) 'package_count': packageCount,
      if (deliveryInstructions != null)
        'delivery_instructions': deliveryInstructions,
      if (priority != null) 'priority': priority,
      if (status != null) 'status': status,
      if (expectedDeliveryAt != null)
        'expected_delivery_at': expectedDeliveryAt,
      if (estimatedDurationMinutes != null)
        'estimated_duration_minutes': estimatedDurationMinutes,
      if (distanceKm != null) 'distance_km': distanceKm,
      if (failureReason != null) 'failure_reason': failureReason,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShipmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? referenceNumber,
    Value<String>? customerId,
    Value<String>? customerName,
    Value<String>? customerPhone,
    Value<String>? customerEmail,
    Value<String>? pickupHubName,
    Value<String>? pickupAddress,
    Value<double>? pickupLat,
    Value<double>? pickupLng,
    Value<String>? deliveryAddress,
    Value<double>? deliveryLat,
    Value<double>? deliveryLng,
    Value<String>? packageDescription,
    Value<double>? packageWeightKg,
    Value<int>? packageCount,
    Value<String>? deliveryInstructions,
    Value<String>? priority,
    Value<String>? status,
    Value<DateTime>? expectedDeliveryAt,
    Value<int>? estimatedDurationMinutes,
    Value<double>? distanceKm,
    Value<String?>? failureReason,
    Value<DateTime>? updatedAt,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ShipmentsCompanion(
      id: id ?? this.id,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      customerEmail: customerEmail ?? this.customerEmail,
      pickupHubName: pickupHubName ?? this.pickupHubName,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      deliveryLat: deliveryLat ?? this.deliveryLat,
      deliveryLng: deliveryLng ?? this.deliveryLng,
      packageDescription: packageDescription ?? this.packageDescription,
      packageWeightKg: packageWeightKg ?? this.packageWeightKg,
      packageCount: packageCount ?? this.packageCount,
      deliveryInstructions: deliveryInstructions ?? this.deliveryInstructions,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      expectedDeliveryAt: expectedDeliveryAt ?? this.expectedDeliveryAt,
      estimatedDurationMinutes:
          estimatedDurationMinutes ?? this.estimatedDurationMinutes,
      distanceKm: distanceKm ?? this.distanceKm,
      failureReason: failureReason ?? this.failureReason,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (referenceNumber.present) {
      map['reference_number'] = Variable<String>(referenceNumber.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (customerPhone.present) {
      map['customer_phone'] = Variable<String>(customerPhone.value);
    }
    if (customerEmail.present) {
      map['customer_email'] = Variable<String>(customerEmail.value);
    }
    if (pickupHubName.present) {
      map['pickup_hub_name'] = Variable<String>(pickupHubName.value);
    }
    if (pickupAddress.present) {
      map['pickup_address'] = Variable<String>(pickupAddress.value);
    }
    if (pickupLat.present) {
      map['pickup_lat'] = Variable<double>(pickupLat.value);
    }
    if (pickupLng.present) {
      map['pickup_lng'] = Variable<double>(pickupLng.value);
    }
    if (deliveryAddress.present) {
      map['delivery_address'] = Variable<String>(deliveryAddress.value);
    }
    if (deliveryLat.present) {
      map['delivery_lat'] = Variable<double>(deliveryLat.value);
    }
    if (deliveryLng.present) {
      map['delivery_lng'] = Variable<double>(deliveryLng.value);
    }
    if (packageDescription.present) {
      map['package_description'] = Variable<String>(packageDescription.value);
    }
    if (packageWeightKg.present) {
      map['package_weight_kg'] = Variable<double>(packageWeightKg.value);
    }
    if (packageCount.present) {
      map['package_count'] = Variable<int>(packageCount.value);
    }
    if (deliveryInstructions.present) {
      map['delivery_instructions'] = Variable<String>(
        deliveryInstructions.value,
      );
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (expectedDeliveryAt.present) {
      map['expected_delivery_at'] = Variable<DateTime>(
        expectedDeliveryAt.value,
      );
    }
    if (estimatedDurationMinutes.present) {
      map['estimated_duration_minutes'] = Variable<int>(
        estimatedDurationMinutes.value,
      );
    }
    if (distanceKm.present) {
      map['distance_km'] = Variable<double>(distanceKm.value);
    }
    if (failureReason.present) {
      map['failure_reason'] = Variable<String>(failureReason.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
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
    return (StringBuffer('ShipmentsCompanion(')
          ..write('id: $id, ')
          ..write('referenceNumber: $referenceNumber, ')
          ..write('customerId: $customerId, ')
          ..write('customerName: $customerName, ')
          ..write('customerPhone: $customerPhone, ')
          ..write('customerEmail: $customerEmail, ')
          ..write('pickupHubName: $pickupHubName, ')
          ..write('pickupAddress: $pickupAddress, ')
          ..write('pickupLat: $pickupLat, ')
          ..write('pickupLng: $pickupLng, ')
          ..write('deliveryAddress: $deliveryAddress, ')
          ..write('deliveryLat: $deliveryLat, ')
          ..write('deliveryLng: $deliveryLng, ')
          ..write('packageDescription: $packageDescription, ')
          ..write('packageWeightKg: $packageWeightKg, ')
          ..write('packageCount: $packageCount, ')
          ..write('deliveryInstructions: $deliveryInstructions, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('expectedDeliveryAt: $expectedDeliveryAt, ')
          ..write('estimatedDurationMinutes: $estimatedDurationMinutes, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('failureReason: $failureReason, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShipmentEventsTable extends ShipmentEvents
    with TableInfo<$ShipmentEventsTable, ShipmentEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShipmentEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shipmentIdMeta = const VerificationMeta(
    'shipmentId',
  );
  @override
  late final GeneratedColumn<String> shipmentId = GeneratedColumn<String>(
    'shipment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    shipmentId,
    status,
    title,
    description,
    timestamp,
    latitude,
    longitude,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shipment_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShipmentEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('shipment_id')) {
      context.handle(
        _shipmentIdMeta,
        shipmentId.isAcceptableOrUnknown(data['shipment_id']!, _shipmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_shipmentIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShipmentEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShipmentEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      shipmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shipment_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
    );
  }

  @override
  $ShipmentEventsTable createAlias(String alias) {
    return $ShipmentEventsTable(attachedDatabase, alias);
  }
}

class ShipmentEvent extends DataClass implements Insertable<ShipmentEvent> {
  final String id;
  final String shipmentId;
  final String status;
  final String title;
  final String description;
  final DateTime timestamp;
  final double? latitude;
  final double? longitude;
  const ShipmentEvent({
    required this.id,
    required this.shipmentId,
    required this.status,
    required this.title,
    required this.description,
    required this.timestamp,
    this.latitude,
    this.longitude,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['shipment_id'] = Variable<String>(shipmentId);
    map['status'] = Variable<String>(status);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['timestamp'] = Variable<DateTime>(timestamp);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    return map;
  }

  ShipmentEventsCompanion toCompanion(bool nullToAbsent) {
    return ShipmentEventsCompanion(
      id: Value(id),
      shipmentId: Value(shipmentId),
      status: Value(status),
      title: Value(title),
      description: Value(description),
      timestamp: Value(timestamp),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
    );
  }

  factory ShipmentEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShipmentEvent(
      id: serializer.fromJson<String>(json['id']),
      shipmentId: serializer.fromJson<String>(json['shipmentId']),
      status: serializer.fromJson<String>(json['status']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'shipmentId': serializer.toJson<String>(shipmentId),
      'status': serializer.toJson<String>(status),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
    };
  }

  ShipmentEvent copyWith({
    String? id,
    String? shipmentId,
    String? status,
    String? title,
    String? description,
    DateTime? timestamp,
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
  }) => ShipmentEvent(
    id: id ?? this.id,
    shipmentId: shipmentId ?? this.shipmentId,
    status: status ?? this.status,
    title: title ?? this.title,
    description: description ?? this.description,
    timestamp: timestamp ?? this.timestamp,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
  );
  ShipmentEvent copyWithCompanion(ShipmentEventsCompanion data) {
    return ShipmentEvent(
      id: data.id.present ? data.id.value : this.id,
      shipmentId: data.shipmentId.present
          ? data.shipmentId.value
          : this.shipmentId,
      status: data.status.present ? data.status.value : this.status,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShipmentEvent(')
          ..write('id: $id, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('status: $status, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('timestamp: $timestamp, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    shipmentId,
    status,
    title,
    description,
    timestamp,
    latitude,
    longitude,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShipmentEvent &&
          other.id == this.id &&
          other.shipmentId == this.shipmentId &&
          other.status == this.status &&
          other.title == this.title &&
          other.description == this.description &&
          other.timestamp == this.timestamp &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude);
}

class ShipmentEventsCompanion extends UpdateCompanion<ShipmentEvent> {
  final Value<String> id;
  final Value<String> shipmentId;
  final Value<String> status;
  final Value<String> title;
  final Value<String> description;
  final Value<DateTime> timestamp;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<int> rowid;
  const ShipmentEventsCompanion({
    this.id = const Value.absent(),
    this.shipmentId = const Value.absent(),
    this.status = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShipmentEventsCompanion.insert({
    required String id,
    required String shipmentId,
    required String status,
    required String title,
    required String description,
    required DateTime timestamp,
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       shipmentId = Value(shipmentId),
       status = Value(status),
       title = Value(title),
       description = Value(description),
       timestamp = Value(timestamp);
  static Insertable<ShipmentEvent> custom({
    Expression<String>? id,
    Expression<String>? shipmentId,
    Expression<String>? status,
    Expression<String>? title,
    Expression<String>? description,
    Expression<DateTime>? timestamp,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shipmentId != null) 'shipment_id': shipmentId,
      if (status != null) 'status': status,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (timestamp != null) 'timestamp': timestamp,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShipmentEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? shipmentId,
    Value<String>? status,
    Value<String>? title,
    Value<String>? description,
    Value<DateTime>? timestamp,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<int>? rowid,
  }) {
    return ShipmentEventsCompanion(
      id: id ?? this.id,
      shipmentId: shipmentId ?? this.shipmentId,
      status: status ?? this.status,
      title: title ?? this.title,
      description: description ?? this.description,
      timestamp: timestamp ?? this.timestamp,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (shipmentId.present) {
      map['shipment_id'] = Variable<String>(shipmentId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShipmentEventsCompanion(')
          ..write('id: $id, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('status: $status, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('timestamp: $timestamp, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProofOfDeliveriesTable extends ProofOfDeliveries
    with TableInfo<$ProofOfDeliveriesTable, ProofOfDelivery> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProofOfDeliveriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shipmentIdMeta = const VerificationMeta(
    'shipmentId',
  );
  @override
  late final GeneratedColumn<String> shipmentId = GeneratedColumn<String>(
    'shipment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receiverNameMeta = const VerificationMeta(
    'receiverName',
  );
  @override
  late final GeneratedColumn<String> receiverName = GeneratedColumn<String>(
    'receiver_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _signaturePointsJsonMeta =
      const VerificationMeta('signaturePointsJson');
  @override
  late final GeneratedColumn<String> signaturePointsJson =
      GeneratedColumn<String>(
        'signature_points_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _capturedAtMeta = const VerificationMeta(
    'capturedAt',
  );
  @override
  late final GeneratedColumn<DateTime> capturedAt = GeneratedColumn<DateTime>(
    'captured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    shipmentId,
    customerName,
    receiverName,
    notes,
    signaturePointsJson,
    photoPath,
    capturedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'proof_of_deliveries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProofOfDelivery> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('shipment_id')) {
      context.handle(
        _shipmentIdMeta,
        shipmentId.isAcceptableOrUnknown(data['shipment_id']!, _shipmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_shipmentIdMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerNameMeta);
    }
    if (data.containsKey('receiver_name')) {
      context.handle(
        _receiverNameMeta,
        receiverName.isAcceptableOrUnknown(
          data['receiver_name']!,
          _receiverNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receiverNameMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    if (data.containsKey('signature_points_json')) {
      context.handle(
        _signaturePointsJsonMeta,
        signaturePointsJson.isAcceptableOrUnknown(
          data['signature_points_json']!,
          _signaturePointsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_signaturePointsJsonMeta);
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('captured_at')) {
      context.handle(
        _capturedAtMeta,
        capturedAt.isAcceptableOrUnknown(data['captured_at']!, _capturedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_capturedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProofOfDelivery map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProofOfDelivery(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      shipmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shipment_id'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      )!,
      receiverName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receiver_name'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      signaturePointsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature_points_json'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      capturedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}captured_at'],
      )!,
    );
  }

  @override
  $ProofOfDeliveriesTable createAlias(String alias) {
    return $ProofOfDeliveriesTable(attachedDatabase, alias);
  }
}

class ProofOfDelivery extends DataClass implements Insertable<ProofOfDelivery> {
  final String id;
  final String shipmentId;
  final String customerName;
  final String receiverName;
  final String notes;
  final String signaturePointsJson;
  final String? photoPath;
  final DateTime capturedAt;
  const ProofOfDelivery({
    required this.id,
    required this.shipmentId,
    required this.customerName,
    required this.receiverName,
    required this.notes,
    required this.signaturePointsJson,
    this.photoPath,
    required this.capturedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['shipment_id'] = Variable<String>(shipmentId);
    map['customer_name'] = Variable<String>(customerName);
    map['receiver_name'] = Variable<String>(receiverName);
    map['notes'] = Variable<String>(notes);
    map['signature_points_json'] = Variable<String>(signaturePointsJson);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['captured_at'] = Variable<DateTime>(capturedAt);
    return map;
  }

  ProofOfDeliveriesCompanion toCompanion(bool nullToAbsent) {
    return ProofOfDeliveriesCompanion(
      id: Value(id),
      shipmentId: Value(shipmentId),
      customerName: Value(customerName),
      receiverName: Value(receiverName),
      notes: Value(notes),
      signaturePointsJson: Value(signaturePointsJson),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      capturedAt: Value(capturedAt),
    );
  }

  factory ProofOfDelivery.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProofOfDelivery(
      id: serializer.fromJson<String>(json['id']),
      shipmentId: serializer.fromJson<String>(json['shipmentId']),
      customerName: serializer.fromJson<String>(json['customerName']),
      receiverName: serializer.fromJson<String>(json['receiverName']),
      notes: serializer.fromJson<String>(json['notes']),
      signaturePointsJson: serializer.fromJson<String>(
        json['signaturePointsJson'],
      ),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      capturedAt: serializer.fromJson<DateTime>(json['capturedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'shipmentId': serializer.toJson<String>(shipmentId),
      'customerName': serializer.toJson<String>(customerName),
      'receiverName': serializer.toJson<String>(receiverName),
      'notes': serializer.toJson<String>(notes),
      'signaturePointsJson': serializer.toJson<String>(signaturePointsJson),
      'photoPath': serializer.toJson<String?>(photoPath),
      'capturedAt': serializer.toJson<DateTime>(capturedAt),
    };
  }

  ProofOfDelivery copyWith({
    String? id,
    String? shipmentId,
    String? customerName,
    String? receiverName,
    String? notes,
    String? signaturePointsJson,
    Value<String?> photoPath = const Value.absent(),
    DateTime? capturedAt,
  }) => ProofOfDelivery(
    id: id ?? this.id,
    shipmentId: shipmentId ?? this.shipmentId,
    customerName: customerName ?? this.customerName,
    receiverName: receiverName ?? this.receiverName,
    notes: notes ?? this.notes,
    signaturePointsJson: signaturePointsJson ?? this.signaturePointsJson,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    capturedAt: capturedAt ?? this.capturedAt,
  );
  ProofOfDelivery copyWithCompanion(ProofOfDeliveriesCompanion data) {
    return ProofOfDelivery(
      id: data.id.present ? data.id.value : this.id,
      shipmentId: data.shipmentId.present
          ? data.shipmentId.value
          : this.shipmentId,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      receiverName: data.receiverName.present
          ? data.receiverName.value
          : this.receiverName,
      notes: data.notes.present ? data.notes.value : this.notes,
      signaturePointsJson: data.signaturePointsJson.present
          ? data.signaturePointsJson.value
          : this.signaturePointsJson,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      capturedAt: data.capturedAt.present
          ? data.capturedAt.value
          : this.capturedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProofOfDelivery(')
          ..write('id: $id, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('customerName: $customerName, ')
          ..write('receiverName: $receiverName, ')
          ..write('notes: $notes, ')
          ..write('signaturePointsJson: $signaturePointsJson, ')
          ..write('photoPath: $photoPath, ')
          ..write('capturedAt: $capturedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    shipmentId,
    customerName,
    receiverName,
    notes,
    signaturePointsJson,
    photoPath,
    capturedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProofOfDelivery &&
          other.id == this.id &&
          other.shipmentId == this.shipmentId &&
          other.customerName == this.customerName &&
          other.receiverName == this.receiverName &&
          other.notes == this.notes &&
          other.signaturePointsJson == this.signaturePointsJson &&
          other.photoPath == this.photoPath &&
          other.capturedAt == this.capturedAt);
}

class ProofOfDeliveriesCompanion extends UpdateCompanion<ProofOfDelivery> {
  final Value<String> id;
  final Value<String> shipmentId;
  final Value<String> customerName;
  final Value<String> receiverName;
  final Value<String> notes;
  final Value<String> signaturePointsJson;
  final Value<String?> photoPath;
  final Value<DateTime> capturedAt;
  final Value<int> rowid;
  const ProofOfDeliveriesCompanion({
    this.id = const Value.absent(),
    this.shipmentId = const Value.absent(),
    this.customerName = const Value.absent(),
    this.receiverName = const Value.absent(),
    this.notes = const Value.absent(),
    this.signaturePointsJson = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.capturedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProofOfDeliveriesCompanion.insert({
    required String id,
    required String shipmentId,
    required String customerName,
    required String receiverName,
    required String notes,
    required String signaturePointsJson,
    this.photoPath = const Value.absent(),
    required DateTime capturedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       shipmentId = Value(shipmentId),
       customerName = Value(customerName),
       receiverName = Value(receiverName),
       notes = Value(notes),
       signaturePointsJson = Value(signaturePointsJson),
       capturedAt = Value(capturedAt);
  static Insertable<ProofOfDelivery> custom({
    Expression<String>? id,
    Expression<String>? shipmentId,
    Expression<String>? customerName,
    Expression<String>? receiverName,
    Expression<String>? notes,
    Expression<String>? signaturePointsJson,
    Expression<String>? photoPath,
    Expression<DateTime>? capturedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shipmentId != null) 'shipment_id': shipmentId,
      if (customerName != null) 'customer_name': customerName,
      if (receiverName != null) 'receiver_name': receiverName,
      if (notes != null) 'notes': notes,
      if (signaturePointsJson != null)
        'signature_points_json': signaturePointsJson,
      if (photoPath != null) 'photo_path': photoPath,
      if (capturedAt != null) 'captured_at': capturedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProofOfDeliveriesCompanion copyWith({
    Value<String>? id,
    Value<String>? shipmentId,
    Value<String>? customerName,
    Value<String>? receiverName,
    Value<String>? notes,
    Value<String>? signaturePointsJson,
    Value<String?>? photoPath,
    Value<DateTime>? capturedAt,
    Value<int>? rowid,
  }) {
    return ProofOfDeliveriesCompanion(
      id: id ?? this.id,
      shipmentId: shipmentId ?? this.shipmentId,
      customerName: customerName ?? this.customerName,
      receiverName: receiverName ?? this.receiverName,
      notes: notes ?? this.notes,
      signaturePointsJson: signaturePointsJson ?? this.signaturePointsJson,
      photoPath: photoPath ?? this.photoPath,
      capturedAt: capturedAt ?? this.capturedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (shipmentId.present) {
      map['shipment_id'] = Variable<String>(shipmentId.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (receiverName.present) {
      map['receiver_name'] = Variable<String>(receiverName.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (signaturePointsJson.present) {
      map['signature_points_json'] = Variable<String>(
        signaturePointsJson.value,
      );
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<DateTime>(capturedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProofOfDeliveriesCompanion(')
          ..write('id: $id, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('customerName: $customerName, ')
          ..write('receiverName: $receiverName, ')
          ..write('notes: $notes, ')
          ..write('signaturePointsJson: $signaturePointsJson, ')
          ..write('photoPath: $photoPath, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DriversTable drivers = $DriversTable(this);
  late final $ShipmentsTable shipments = $ShipmentsTable(this);
  late final $ShipmentEventsTable shipmentEvents = $ShipmentEventsTable(this);
  late final $ProofOfDeliveriesTable proofOfDeliveries =
      $ProofOfDeliveriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    drivers,
    shipments,
    shipmentEvents,
    proofOfDeliveries,
  ];
}

typedef $$DriversTableCreateCompanionBuilder = DriversCompanion Function({
  required String id,
  required String name,
  required String email,
  required String phone,
  required String vehicleModel,
  required String vehiclePlate,
  required String licenseNumber,
  Value<bool> isOnline,
  Value<bool> rememberMe,
  Value<bool> isLoggedIn,
  Value<int> baseTotalDeliveries,
  Value<int> baseCompletedDeliveries,
  Value<int> rowid,
});
typedef $$DriversTableUpdateCompanionBuilder = DriversCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> email,
  Value<String> phone,
  Value<String> vehicleModel,
  Value<String> vehiclePlate,
  Value<String> licenseNumber,
  Value<bool> isOnline,
  Value<bool> rememberMe,
  Value<bool> isLoggedIn,
  Value<int> baseTotalDeliveries,
  Value<int> baseCompletedDeliveries,
  Value<int> rowid,
});

class $$DriversTableFilterComposer
    extends Composer<_$AppDatabase, $DriversTable> {
  $$DriversTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vehicleModel => $composableBuilder(
    column: $table.vehicleModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vehiclePlate => $composableBuilder(
    column: $table.vehiclePlate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseNumber => $composableBuilder(
    column: $table.licenseNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOnline => $composableBuilder(
    column: $table.isOnline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get rememberMe => $composableBuilder(
    column: $table.rememberMe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLoggedIn => $composableBuilder(
    column: $table.isLoggedIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseTotalDeliveries => $composableBuilder(
    column: $table.baseTotalDeliveries,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseCompletedDeliveries => $composableBuilder(
    column: $table.baseCompletedDeliveries,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DriversTableOrderingComposer
    extends Composer<_$AppDatabase, $DriversTable> {
  $$DriversTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vehicleModel => $composableBuilder(
    column: $table.vehicleModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vehiclePlate => $composableBuilder(
    column: $table.vehiclePlate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseNumber => $composableBuilder(
    column: $table.licenseNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOnline => $composableBuilder(
    column: $table.isOnline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get rememberMe => $composableBuilder(
    column: $table.rememberMe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLoggedIn => $composableBuilder(
    column: $table.isLoggedIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseTotalDeliveries => $composableBuilder(
    column: $table.baseTotalDeliveries,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseCompletedDeliveries => $composableBuilder(
    column: $table.baseCompletedDeliveries,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DriversTableAnnotationComposer
    extends Composer<_$AppDatabase, $DriversTable> {
  $$DriversTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get vehicleModel => $composableBuilder(
    column: $table.vehicleModel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vehiclePlate => $composableBuilder(
    column: $table.vehiclePlate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get licenseNumber => $composableBuilder(
    column: $table.licenseNumber,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isOnline =>
      $composableBuilder(column: $table.isOnline, builder: (column) => column);

  GeneratedColumn<bool> get rememberMe => $composableBuilder(
    column: $table.rememberMe,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isLoggedIn => $composableBuilder(
    column: $table.isLoggedIn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseTotalDeliveries => $composableBuilder(
    column: $table.baseTotalDeliveries,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseCompletedDeliveries => $composableBuilder(
    column: $table.baseCompletedDeliveries,
    builder: (column) => column,
  );
}

class $$DriversTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DriversTable,
          Driver,
          $$DriversTableFilterComposer,
          $$DriversTableOrderingComposer,
          $$DriversTableAnnotationComposer,
          $$DriversTableCreateCompanionBuilder,
          $$DriversTableUpdateCompanionBuilder,
          (Driver, BaseReferences<_$AppDatabase, $DriversTable, Driver>),
          Driver,
          PrefetchHooks Function()
        > {
  $$DriversTableTableManager(_$AppDatabase db, $DriversTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriversTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DriversTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriversTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> vehicleModel = const Value.absent(),
                Value<String> vehiclePlate = const Value.absent(),
                Value<String> licenseNumber = const Value.absent(),
                Value<bool> isOnline = const Value.absent(),
                Value<bool> rememberMe = const Value.absent(),
                Value<bool> isLoggedIn = const Value.absent(),
                Value<int> baseTotalDeliveries = const Value.absent(),
                Value<int> baseCompletedDeliveries = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DriversCompanion(
                id: id,
                name: name,
                email: email,
                phone: phone,
                vehicleModel: vehicleModel,
                vehiclePlate: vehiclePlate,
                licenseNumber: licenseNumber,
                isOnline: isOnline,
                rememberMe: rememberMe,
                isLoggedIn: isLoggedIn,
                baseTotalDeliveries: baseTotalDeliveries,
                baseCompletedDeliveries: baseCompletedDeliveries,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String email,
                required String phone,
                required String vehicleModel,
                required String vehiclePlate,
                required String licenseNumber,
                Value<bool> isOnline = const Value.absent(),
                Value<bool> rememberMe = const Value.absent(),
                Value<bool> isLoggedIn = const Value.absent(),
                Value<int> baseTotalDeliveries = const Value.absent(),
                Value<int> baseCompletedDeliveries = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DriversCompanion.insert(
                id: id,
                name: name,
                email: email,
                phone: phone,
                vehicleModel: vehicleModel,
                vehiclePlate: vehiclePlate,
                licenseNumber: licenseNumber,
                isOnline: isOnline,
                rememberMe: rememberMe,
                isLoggedIn: isLoggedIn,
                baseTotalDeliveries: baseTotalDeliveries,
                baseCompletedDeliveries: baseCompletedDeliveries,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DriversTable, Driver>(table),
                  BaseReferences<_$AppDatabase, $DriversTable, Driver>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DriversTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DriversTable,
      Driver,
      $$DriversTableFilterComposer,
      $$DriversTableOrderingComposer,
      $$DriversTableAnnotationComposer,
      $$DriversTableCreateCompanionBuilder,
      $$DriversTableUpdateCompanionBuilder,
      (Driver, BaseReferences<_$AppDatabase, $DriversTable, Driver>),
      Driver,
      PrefetchHooks Function()
    >;
typedef $$ShipmentsTableCreateCompanionBuilder = ShipmentsCompanion Function({
  required String id,
  required String referenceNumber,
  required String customerId,
  required String customerName,
  required String customerPhone,
  required String customerEmail,
  required String pickupHubName,
  required String pickupAddress,
  required double pickupLat,
  required double pickupLng,
  required String deliveryAddress,
  required double deliveryLat,
  required double deliveryLng,
  required String packageDescription,
  required double packageWeightKg,
  required int packageCount,
  required String deliveryInstructions,
  required String priority,
  required String status,
  required DateTime expectedDeliveryAt,
  required int estimatedDurationMinutes,
  required double distanceKm,
  Value<String?> failureReason,
  required DateTime updatedAt,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$ShipmentsTableUpdateCompanionBuilder = ShipmentsCompanion Function({
  Value<String> id,
  Value<String> referenceNumber,
  Value<String> customerId,
  Value<String> customerName,
  Value<String> customerPhone,
  Value<String> customerEmail,
  Value<String> pickupHubName,
  Value<String> pickupAddress,
  Value<double> pickupLat,
  Value<double> pickupLng,
  Value<String> deliveryAddress,
  Value<double> deliveryLat,
  Value<double> deliveryLng,
  Value<String> packageDescription,
  Value<double> packageWeightKg,
  Value<int> packageCount,
  Value<String> deliveryInstructions,
  Value<String> priority,
  Value<String> status,
  Value<DateTime> expectedDeliveryAt,
  Value<int> estimatedDurationMinutes,
  Value<double> distanceKm,
  Value<String?> failureReason,
  Value<DateTime> updatedAt,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$ShipmentsTableFilterComposer
    extends Composer<_$AppDatabase, $ShipmentsTable> {
  $$ShipmentsTableFilterComposer({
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

  ColumnFilters<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerPhone => $composableBuilder(
    column: $table.customerPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerEmail => $composableBuilder(
    column: $table.customerEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pickupHubName => $composableBuilder(
    column: $table.pickupHubName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pickupAddress => $composableBuilder(
    column: $table.pickupAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pickupLat => $composableBuilder(
    column: $table.pickupLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pickupLng => $composableBuilder(
    column: $table.pickupLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deliveryAddress => $composableBuilder(
    column: $table.deliveryAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deliveryLat => $composableBuilder(
    column: $table.deliveryLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deliveryLng => $composableBuilder(
    column: $table.deliveryLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageDescription => $composableBuilder(
    column: $table.packageDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get packageWeightKg => $composableBuilder(
    column: $table.packageWeightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get packageCount => $composableBuilder(
    column: $table.packageCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deliveryInstructions => $composableBuilder(
    column: $table.deliveryInstructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expectedDeliveryAt => $composableBuilder(
    column: $table.expectedDeliveryAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedDurationMinutes => $composableBuilder(
    column: $table.estimatedDurationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get failureReason => $composableBuilder(
    column: $table.failureReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShipmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShipmentsTable> {
  $$ShipmentsTableOrderingComposer({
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

  ColumnOrderings<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerPhone => $composableBuilder(
    column: $table.customerPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerEmail => $composableBuilder(
    column: $table.customerEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pickupHubName => $composableBuilder(
    column: $table.pickupHubName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pickupAddress => $composableBuilder(
    column: $table.pickupAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pickupLat => $composableBuilder(
    column: $table.pickupLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pickupLng => $composableBuilder(
    column: $table.pickupLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deliveryAddress => $composableBuilder(
    column: $table.deliveryAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deliveryLat => $composableBuilder(
    column: $table.deliveryLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deliveryLng => $composableBuilder(
    column: $table.deliveryLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageDescription => $composableBuilder(
    column: $table.packageDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get packageWeightKg => $composableBuilder(
    column: $table.packageWeightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get packageCount => $composableBuilder(
    column: $table.packageCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deliveryInstructions => $composableBuilder(
    column: $table.deliveryInstructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expectedDeliveryAt => $composableBuilder(
    column: $table.expectedDeliveryAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedDurationMinutes => $composableBuilder(
    column: $table.estimatedDurationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get failureReason => $composableBuilder(
    column: $table.failureReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShipmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShipmentsTable> {
  $$ShipmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerPhone => $composableBuilder(
    column: $table.customerPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerEmail => $composableBuilder(
    column: $table.customerEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pickupHubName => $composableBuilder(
    column: $table.pickupHubName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pickupAddress => $composableBuilder(
    column: $table.pickupAddress,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pickupLat =>
      $composableBuilder(column: $table.pickupLat, builder: (column) => column);

  GeneratedColumn<double> get pickupLng =>
      $composableBuilder(column: $table.pickupLng, builder: (column) => column);

  GeneratedColumn<String> get deliveryAddress => $composableBuilder(
    column: $table.deliveryAddress,
    builder: (column) => column,
  );

  GeneratedColumn<double> get deliveryLat => $composableBuilder(
    column: $table.deliveryLat,
    builder: (column) => column,
  );

  GeneratedColumn<double> get deliveryLng => $composableBuilder(
    column: $table.deliveryLng,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packageDescription => $composableBuilder(
    column: $table.packageDescription,
    builder: (column) => column,
  );

  GeneratedColumn<double> get packageWeightKg => $composableBuilder(
    column: $table.packageWeightKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get packageCount => $composableBuilder(
    column: $table.packageCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deliveryInstructions => $composableBuilder(
    column: $table.deliveryInstructions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get expectedDeliveryAt => $composableBuilder(
    column: $table.expectedDeliveryAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimatedDurationMinutes => $composableBuilder(
    column: $table.estimatedDurationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get failureReason => $composableBuilder(
    column: $table.failureReason,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ShipmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShipmentsTable,
          Shipment,
          $$ShipmentsTableFilterComposer,
          $$ShipmentsTableOrderingComposer,
          $$ShipmentsTableAnnotationComposer,
          $$ShipmentsTableCreateCompanionBuilder,
          $$ShipmentsTableUpdateCompanionBuilder,
          (Shipment, BaseReferences<_$AppDatabase, $ShipmentsTable, Shipment>),
          Shipment,
          PrefetchHooks Function()
        > {
  $$ShipmentsTableTableManager(_$AppDatabase db, $ShipmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShipmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShipmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShipmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> referenceNumber = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String> customerPhone = const Value.absent(),
                Value<String> customerEmail = const Value.absent(),
                Value<String> pickupHubName = const Value.absent(),
                Value<String> pickupAddress = const Value.absent(),
                Value<double> pickupLat = const Value.absent(),
                Value<double> pickupLng = const Value.absent(),
                Value<String> deliveryAddress = const Value.absent(),
                Value<double> deliveryLat = const Value.absent(),
                Value<double> deliveryLng = const Value.absent(),
                Value<String> packageDescription = const Value.absent(),
                Value<double> packageWeightKg = const Value.absent(),
                Value<int> packageCount = const Value.absent(),
                Value<String> deliveryInstructions = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> expectedDeliveryAt = const Value.absent(),
                Value<int> estimatedDurationMinutes = const Value.absent(),
                Value<double> distanceKm = const Value.absent(),
                Value<String?> failureReason = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShipmentsCompanion(
                id: id,
                referenceNumber: referenceNumber,
                customerId: customerId,
                customerName: customerName,
                customerPhone: customerPhone,
                customerEmail: customerEmail,
                pickupHubName: pickupHubName,
                pickupAddress: pickupAddress,
                pickupLat: pickupLat,
                pickupLng: pickupLng,
                deliveryAddress: deliveryAddress,
                deliveryLat: deliveryLat,
                deliveryLng: deliveryLng,
                packageDescription: packageDescription,
                packageWeightKg: packageWeightKg,
                packageCount: packageCount,
                deliveryInstructions: deliveryInstructions,
                priority: priority,
                status: status,
                expectedDeliveryAt: expectedDeliveryAt,
                estimatedDurationMinutes: estimatedDurationMinutes,
                distanceKm: distanceKm,
                failureReason: failureReason,
                updatedAt: updatedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String referenceNumber,
                required String customerId,
                required String customerName,
                required String customerPhone,
                required String customerEmail,
                required String pickupHubName,
                required String pickupAddress,
                required double pickupLat,
                required double pickupLng,
                required String deliveryAddress,
                required double deliveryLat,
                required double deliveryLng,
                required String packageDescription,
                required double packageWeightKg,
                required int packageCount,
                required String deliveryInstructions,
                required String priority,
                required String status,
                required DateTime expectedDeliveryAt,
                required int estimatedDurationMinutes,
                required double distanceKm,
                Value<String?> failureReason = const Value.absent(),
                required DateTime updatedAt,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ShipmentsCompanion.insert(
                id: id,
                referenceNumber: referenceNumber,
                customerId: customerId,
                customerName: customerName,
                customerPhone: customerPhone,
                customerEmail: customerEmail,
                pickupHubName: pickupHubName,
                pickupAddress: pickupAddress,
                pickupLat: pickupLat,
                pickupLng: pickupLng,
                deliveryAddress: deliveryAddress,
                deliveryLat: deliveryLat,
                deliveryLng: deliveryLng,
                packageDescription: packageDescription,
                packageWeightKg: packageWeightKg,
                packageCount: packageCount,
                deliveryInstructions: deliveryInstructions,
                priority: priority,
                status: status,
                expectedDeliveryAt: expectedDeliveryAt,
                estimatedDurationMinutes: estimatedDurationMinutes,
                distanceKm: distanceKm,
                failureReason: failureReason,
                updatedAt: updatedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShipmentsTable, Shipment>(table),
                  BaseReferences<_$AppDatabase, $ShipmentsTable, Shipment>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShipmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShipmentsTable,
      Shipment,
      $$ShipmentsTableFilterComposer,
      $$ShipmentsTableOrderingComposer,
      $$ShipmentsTableAnnotationComposer,
      $$ShipmentsTableCreateCompanionBuilder,
      $$ShipmentsTableUpdateCompanionBuilder,
      (Shipment, BaseReferences<_$AppDatabase, $ShipmentsTable, Shipment>),
      Shipment,
      PrefetchHooks Function()
    >;
typedef $$ShipmentEventsTableCreateCompanionBuilder =
    ShipmentEventsCompanion Function({
      required String id,
      required String shipmentId,
      required String status,
      required String title,
      required String description,
      required DateTime timestamp,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<int> rowid,
    });
typedef $$ShipmentEventsTableUpdateCompanionBuilder =
    ShipmentEventsCompanion Function({
      Value<String> id,
      Value<String> shipmentId,
      Value<String> status,
      Value<String> title,
      Value<String> description,
      Value<DateTime> timestamp,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<int> rowid,
    });

class $$ShipmentEventsTableFilterComposer
    extends Composer<_$AppDatabase, $ShipmentEventsTable> {
  $$ShipmentEventsTableFilterComposer({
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

  ColumnFilters<String> get shipmentId => $composableBuilder(
    column: $table.shipmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShipmentEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShipmentEventsTable> {
  $$ShipmentEventsTableOrderingComposer({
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

  ColumnOrderings<String> get shipmentId => $composableBuilder(
    column: $table.shipmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShipmentEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShipmentEventsTable> {
  $$ShipmentEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get shipmentId => $composableBuilder(
    column: $table.shipmentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);
}

class $$ShipmentEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShipmentEventsTable,
          ShipmentEvent,
          $$ShipmentEventsTableFilterComposer,
          $$ShipmentEventsTableOrderingComposer,
          $$ShipmentEventsTableAnnotationComposer,
          $$ShipmentEventsTableCreateCompanionBuilder,
          $$ShipmentEventsTableUpdateCompanionBuilder,
          (
            ShipmentEvent,
            BaseReferences<_$AppDatabase, $ShipmentEventsTable, ShipmentEvent>,
          ),
          ShipmentEvent,
          PrefetchHooks Function()
        > {
  $$ShipmentEventsTableTableManager(
    _$AppDatabase db,
    $ShipmentEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShipmentEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShipmentEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShipmentEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> shipmentId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShipmentEventsCompanion(
                id: id,
                shipmentId: shipmentId,
                status: status,
                title: title,
                description: description,
                timestamp: timestamp,
                latitude: latitude,
                longitude: longitude,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String shipmentId,
                required String status,
                required String title,
                required String description,
                required DateTime timestamp,
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShipmentEventsCompanion.insert(
                id: id,
                shipmentId: shipmentId,
                status: status,
                title: title,
                description: description,
                timestamp: timestamp,
                latitude: latitude,
                longitude: longitude,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShipmentEventsTable, ShipmentEvent>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ShipmentEventsTable,
                    ShipmentEvent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShipmentEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShipmentEventsTable,
      ShipmentEvent,
      $$ShipmentEventsTableFilterComposer,
      $$ShipmentEventsTableOrderingComposer,
      $$ShipmentEventsTableAnnotationComposer,
      $$ShipmentEventsTableCreateCompanionBuilder,
      $$ShipmentEventsTableUpdateCompanionBuilder,
      (
        ShipmentEvent,
        BaseReferences<_$AppDatabase, $ShipmentEventsTable, ShipmentEvent>,
      ),
      ShipmentEvent,
      PrefetchHooks Function()
    >;
typedef $$ProofOfDeliveriesTableCreateCompanionBuilder =
    ProofOfDeliveriesCompanion Function({
      required String id,
      required String shipmentId,
      required String customerName,
      required String receiverName,
      required String notes,
      required String signaturePointsJson,
      Value<String?> photoPath,
      required DateTime capturedAt,
      Value<int> rowid,
    });
typedef $$ProofOfDeliveriesTableUpdateCompanionBuilder =
    ProofOfDeliveriesCompanion Function({
      Value<String> id,
      Value<String> shipmentId,
      Value<String> customerName,
      Value<String> receiverName,
      Value<String> notes,
      Value<String> signaturePointsJson,
      Value<String?> photoPath,
      Value<DateTime> capturedAt,
      Value<int> rowid,
    });

class $$ProofOfDeliveriesTableFilterComposer
    extends Composer<_$AppDatabase, $ProofOfDeliveriesTable> {
  $$ProofOfDeliveriesTableFilterComposer({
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

  ColumnFilters<String> get shipmentId => $composableBuilder(
    column: $table.shipmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiverName => $composableBuilder(
    column: $table.receiverName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signaturePointsJson => $composableBuilder(
    column: $table.signaturePointsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProofOfDeliveriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProofOfDeliveriesTable> {
  $$ProofOfDeliveriesTableOrderingComposer({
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

  ColumnOrderings<String> get shipmentId => $composableBuilder(
    column: $table.shipmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiverName => $composableBuilder(
    column: $table.receiverName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signaturePointsJson => $composableBuilder(
    column: $table.signaturePointsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProofOfDeliveriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProofOfDeliveriesTable> {
  $$ProofOfDeliveriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get shipmentId => $composableBuilder(
    column: $table.shipmentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receiverName => $composableBuilder(
    column: $table.receiverName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get signaturePointsJson => $composableBuilder(
    column: $table.signaturePointsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => column,
  );
}

class $$ProofOfDeliveriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProofOfDeliveriesTable,
          ProofOfDelivery,
          $$ProofOfDeliveriesTableFilterComposer,
          $$ProofOfDeliveriesTableOrderingComposer,
          $$ProofOfDeliveriesTableAnnotationComposer,
          $$ProofOfDeliveriesTableCreateCompanionBuilder,
          $$ProofOfDeliveriesTableUpdateCompanionBuilder,
          (
            ProofOfDelivery,
            BaseReferences<
              _$AppDatabase,
              $ProofOfDeliveriesTable,
              ProofOfDelivery
            >,
          ),
          ProofOfDelivery,
          PrefetchHooks Function()
        > {
  $$ProofOfDeliveriesTableTableManager(
    _$AppDatabase db,
    $ProofOfDeliveriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProofOfDeliveriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProofOfDeliveriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProofOfDeliveriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> shipmentId = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String> receiverName = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> signaturePointsJson = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProofOfDeliveriesCompanion(
                id: id,
                shipmentId: shipmentId,
                customerName: customerName,
                receiverName: receiverName,
                notes: notes,
                signaturePointsJson: signaturePointsJson,
                photoPath: photoPath,
                capturedAt: capturedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String shipmentId,
                required String customerName,
                required String receiverName,
                required String notes,
                required String signaturePointsJson,
                Value<String?> photoPath = const Value.absent(),
                required DateTime capturedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProofOfDeliveriesCompanion.insert(
                id: id,
                shipmentId: shipmentId,
                customerName: customerName,
                receiverName: receiverName,
                notes: notes,
                signaturePointsJson: signaturePointsJson,
                photoPath: photoPath,
                capturedAt: capturedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProofOfDeliveriesTable, ProofOfDelivery>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProofOfDeliveriesTable,
                    ProofOfDelivery
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProofOfDeliveriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProofOfDeliveriesTable,
      ProofOfDelivery,
      $$ProofOfDeliveriesTableFilterComposer,
      $$ProofOfDeliveriesTableOrderingComposer,
      $$ProofOfDeliveriesTableAnnotationComposer,
      $$ProofOfDeliveriesTableCreateCompanionBuilder,
      $$ProofOfDeliveriesTableUpdateCompanionBuilder,
      (
        ProofOfDelivery,
        BaseReferences<_$AppDatabase, $ProofOfDeliveriesTable, ProofOfDelivery>,
      ),
      ProofOfDelivery,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DriversTableTableManager get drivers =>
      $$DriversTableTableManager(_db, _db.drivers);
  $$ShipmentsTableTableManager get shipments =>
      $$ShipmentsTableTableManager(_db, _db.shipments);
  $$ShipmentEventsTableTableManager get shipmentEvents =>
      $$ShipmentEventsTableTableManager(_db, _db.shipmentEvents);
  $$ProofOfDeliveriesTableTableManager get proofOfDeliveries =>
      $$ProofOfDeliveriesTableTableManager(_db, _db.proofOfDeliveries);
}
