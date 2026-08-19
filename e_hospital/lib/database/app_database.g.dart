// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fullNameMeta =
      const VerificationMeta('fullName');
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
      'full_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phoneNumberMeta =
      const VerificationMeta('phoneNumber');
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
      'phone_number', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
      'role', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _avatarUrlMeta =
      const VerificationMeta('avatarUrl');
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
      'avatar_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isVerifiedMeta =
      const VerificationMeta('isVerified');
  @override
  late final GeneratedColumn<bool> isVerified = GeneratedColumn<bool>(
      'is_verified', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_verified" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        fullName,
        email,
        phoneNumber,
        role,
        avatarUrl,
        isVerified,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(Insertable<User> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(_fullNameMeta,
          fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta));
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
          _phoneNumberMeta,
          phoneNumber.isAcceptableOrUnknown(
              data['phone_number']!, _phoneNumberMeta));
    } else if (isInserting) {
      context.missing(_phoneNumberMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
          _roleMeta, role.isAcceptableOrUnknown(data['role']!, _roleMeta));
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('avatar_url')) {
      context.handle(_avatarUrlMeta,
          avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta));
    }
    if (data.containsKey('is_verified')) {
      context.handle(
          _isVerifiedMeta,
          isVerified.isAcceptableOrUnknown(
              data['is_verified']!, _isVerifiedMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      fullName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}full_name'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email'])!,
      phoneNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone_number'])!,
      role: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}role'])!,
      avatarUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}avatar_url']),
      isVerified: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_verified'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final String id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String role;
  final String? avatarUrl;
  final bool isVerified;
  final DateTime createdAt;
  final DateTime updatedAt;
  const User(
      {required this.id,
      required this.fullName,
      required this.email,
      required this.phoneNumber,
      required this.role,
      this.avatarUrl,
      required this.isVerified,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['full_name'] = Variable<String>(fullName);
    map['email'] = Variable<String>(email);
    map['phone_number'] = Variable<String>(phoneNumber);
    map['role'] = Variable<String>(role);
    if (!nullToAbsent || avatarUrl != null) {
      map['avatar_url'] = Variable<String>(avatarUrl);
    }
    map['is_verified'] = Variable<bool>(isVerified);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      fullName: Value(fullName),
      email: Value(email),
      phoneNumber: Value(phoneNumber),
      role: Value(role),
      avatarUrl: avatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarUrl),
      isVerified: Value(isVerified),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory User.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<String>(json['id']),
      fullName: serializer.fromJson<String>(json['fullName']),
      email: serializer.fromJson<String>(json['email']),
      phoneNumber: serializer.fromJson<String>(json['phoneNumber']),
      role: serializer.fromJson<String>(json['role']),
      avatarUrl: serializer.fromJson<String?>(json['avatarUrl']),
      isVerified: serializer.fromJson<bool>(json['isVerified']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'fullName': serializer.toJson<String>(fullName),
      'email': serializer.toJson<String>(email),
      'phoneNumber': serializer.toJson<String>(phoneNumber),
      'role': serializer.toJson<String>(role),
      'avatarUrl': serializer.toJson<String?>(avatarUrl),
      'isVerified': serializer.toJson<bool>(isVerified),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  User copyWith(
          {String? id,
          String? fullName,
          String? email,
          String? phoneNumber,
          String? role,
          Value<String?> avatarUrl = const Value.absent(),
          bool? isVerified,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      User(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        email: email ?? this.email,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        role: role ?? this.role,
        avatarUrl: avatarUrl.present ? avatarUrl.value : this.avatarUrl,
        isVerified: isVerified ?? this.isVerified,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      email: data.email.present ? data.email.value : this.email,
      phoneNumber:
          data.phoneNumber.present ? data.phoneNumber.value : this.phoneNumber,
      role: data.role.present ? data.role.value : this.role,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      isVerified:
          data.isVerified.present ? data.isVerified.value : this.isVerified,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('email: $email, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('role: $role, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('isVerified: $isVerified, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, fullName, email, phoneNumber, role,
      avatarUrl, isVerified, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.email == this.email &&
          other.phoneNumber == this.phoneNumber &&
          other.role == this.role &&
          other.avatarUrl == this.avatarUrl &&
          other.isVerified == this.isVerified &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<String> id;
  final Value<String> fullName;
  final Value<String> email;
  final Value<String> phoneNumber;
  final Value<String> role;
  final Value<String?> avatarUrl;
  final Value<bool> isVerified;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.email = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.role = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    required String id,
    required String fullName,
    required String email,
    required String phoneNumber,
    required String role,
    this.avatarUrl = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        fullName = Value(fullName),
        email = Value(email),
        phoneNumber = Value(phoneNumber),
        role = Value(role);
  static Insertable<User> custom({
    Expression<String>? id,
    Expression<String>? fullName,
    Expression<String>? email,
    Expression<String>? phoneNumber,
    Expression<String>? role,
    Expression<String>? avatarUrl,
    Expression<bool>? isVerified,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (email != null) 'email': email,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (role != null) 'role': role,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (isVerified != null) 'is_verified': isVerified,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith(
      {Value<String>? id,
      Value<String>? fullName,
      Value<String>? email,
      Value<String>? phoneNumber,
      Value<String>? role,
      Value<String?>? avatarUrl,
      Value<bool>? isVerified,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return UsersCompanion(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (isVerified.present) {
      map['is_verified'] = Variable<bool>(isVerified.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('email: $email, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('role: $role, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('isVerified: $isVerified, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PatientProfilesTable extends PatientProfiles
    with TableInfo<$PatientProfilesTable, PatientProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PatientProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
      'age', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
      'gender', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bloodGroupMeta =
      const VerificationMeta('bloodGroup');
  @override
  late final GeneratedColumn<String> bloodGroup = GeneratedColumn<String>(
      'blood_group', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _emergencyContactMeta =
      const VerificationMeta('emergencyContact');
  @override
  late final GeneratedColumn<String> emergencyContact = GeneratedColumn<String>(
      'emergency_contact', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _medicalHistorySummaryMeta =
      const VerificationMeta('medicalHistorySummary');
  @override
  late final GeneratedColumn<String> medicalHistorySummary =
      GeneratedColumn<String>('medical_history_summary', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userId,
        age,
        gender,
        bloodGroup,
        address,
        emergencyContact,
        medicalHistorySummary
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'patient_profiles';
  @override
  VerificationContext validateIntegrity(Insertable<PatientProfile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('age')) {
      context.handle(
          _ageMeta, age.isAcceptableOrUnknown(data['age']!, _ageMeta));
    }
    if (data.containsKey('gender')) {
      context.handle(_genderMeta,
          gender.isAcceptableOrUnknown(data['gender']!, _genderMeta));
    }
    if (data.containsKey('blood_group')) {
      context.handle(
          _bloodGroupMeta,
          bloodGroup.isAcceptableOrUnknown(
              data['blood_group']!, _bloodGroupMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('emergency_contact')) {
      context.handle(
          _emergencyContactMeta,
          emergencyContact.isAcceptableOrUnknown(
              data['emergency_contact']!, _emergencyContactMeta));
    }
    if (data.containsKey('medical_history_summary')) {
      context.handle(
          _medicalHistorySummaryMeta,
          medicalHistorySummary.isAcceptableOrUnknown(
              data['medical_history_summary']!, _medicalHistorySummaryMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PatientProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PatientProfile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      age: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}age']),
      gender: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}gender']),
      bloodGroup: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}blood_group']),
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      emergencyContact: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}emergency_contact']),
      medicalHistorySummary: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}medical_history_summary']),
    );
  }

  @override
  $PatientProfilesTable createAlias(String alias) {
    return $PatientProfilesTable(attachedDatabase, alias);
  }
}

class PatientProfile extends DataClass implements Insertable<PatientProfile> {
  final String id;
  final String userId;
  final int? age;
  final String? gender;
  final String? bloodGroup;
  final String? address;
  final String? emergencyContact;
  final String? medicalHistorySummary;
  const PatientProfile(
      {required this.id,
      required this.userId,
      this.age,
      this.gender,
      this.bloodGroup,
      this.address,
      this.emergencyContact,
      this.medicalHistorySummary});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || age != null) {
      map['age'] = Variable<int>(age);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || bloodGroup != null) {
      map['blood_group'] = Variable<String>(bloodGroup);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || emergencyContact != null) {
      map['emergency_contact'] = Variable<String>(emergencyContact);
    }
    if (!nullToAbsent || medicalHistorySummary != null) {
      map['medical_history_summary'] = Variable<String>(medicalHistorySummary);
    }
    return map;
  }

  PatientProfilesCompanion toCompanion(bool nullToAbsent) {
    return PatientProfilesCompanion(
      id: Value(id),
      userId: Value(userId),
      age: age == null && nullToAbsent ? const Value.absent() : Value(age),
      gender:
          gender == null && nullToAbsent ? const Value.absent() : Value(gender),
      bloodGroup: bloodGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(bloodGroup),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      emergencyContact: emergencyContact == null && nullToAbsent
          ? const Value.absent()
          : Value(emergencyContact),
      medicalHistorySummary: medicalHistorySummary == null && nullToAbsent
          ? const Value.absent()
          : Value(medicalHistorySummary),
    );
  }

  factory PatientProfile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PatientProfile(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      age: serializer.fromJson<int?>(json['age']),
      gender: serializer.fromJson<String?>(json['gender']),
      bloodGroup: serializer.fromJson<String?>(json['bloodGroup']),
      address: serializer.fromJson<String?>(json['address']),
      emergencyContact: serializer.fromJson<String?>(json['emergencyContact']),
      medicalHistorySummary:
          serializer.fromJson<String?>(json['medicalHistorySummary']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'age': serializer.toJson<int?>(age),
      'gender': serializer.toJson<String?>(gender),
      'bloodGroup': serializer.toJson<String?>(bloodGroup),
      'address': serializer.toJson<String?>(address),
      'emergencyContact': serializer.toJson<String?>(emergencyContact),
      'medicalHistorySummary':
          serializer.toJson<String?>(medicalHistorySummary),
    };
  }

  PatientProfile copyWith(
          {String? id,
          String? userId,
          Value<int?> age = const Value.absent(),
          Value<String?> gender = const Value.absent(),
          Value<String?> bloodGroup = const Value.absent(),
          Value<String?> address = const Value.absent(),
          Value<String?> emergencyContact = const Value.absent(),
          Value<String?> medicalHistorySummary = const Value.absent()}) =>
      PatientProfile(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        age: age.present ? age.value : this.age,
        gender: gender.present ? gender.value : this.gender,
        bloodGroup: bloodGroup.present ? bloodGroup.value : this.bloodGroup,
        address: address.present ? address.value : this.address,
        emergencyContact: emergencyContact.present
            ? emergencyContact.value
            : this.emergencyContact,
        medicalHistorySummary: medicalHistorySummary.present
            ? medicalHistorySummary.value
            : this.medicalHistorySummary,
      );
  PatientProfile copyWithCompanion(PatientProfilesCompanion data) {
    return PatientProfile(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      age: data.age.present ? data.age.value : this.age,
      gender: data.gender.present ? data.gender.value : this.gender,
      bloodGroup:
          data.bloodGroup.present ? data.bloodGroup.value : this.bloodGroup,
      address: data.address.present ? data.address.value : this.address,
      emergencyContact: data.emergencyContact.present
          ? data.emergencyContact.value
          : this.emergencyContact,
      medicalHistorySummary: data.medicalHistorySummary.present
          ? data.medicalHistorySummary.value
          : this.medicalHistorySummary,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PatientProfile(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('age: $age, ')
          ..write('gender: $gender, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('address: $address, ')
          ..write('emergencyContact: $emergencyContact, ')
          ..write('medicalHistorySummary: $medicalHistorySummary')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, age, gender, bloodGroup, address,
      emergencyContact, medicalHistorySummary);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PatientProfile &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.age == this.age &&
          other.gender == this.gender &&
          other.bloodGroup == this.bloodGroup &&
          other.address == this.address &&
          other.emergencyContact == this.emergencyContact &&
          other.medicalHistorySummary == this.medicalHistorySummary);
}

class PatientProfilesCompanion extends UpdateCompanion<PatientProfile> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int?> age;
  final Value<String?> gender;
  final Value<String?> bloodGroup;
  final Value<String?> address;
  final Value<String?> emergencyContact;
  final Value<String?> medicalHistorySummary;
  final Value<int> rowid;
  const PatientProfilesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.age = const Value.absent(),
    this.gender = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.address = const Value.absent(),
    this.emergencyContact = const Value.absent(),
    this.medicalHistorySummary = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PatientProfilesCompanion.insert({
    required String id,
    required String userId,
    this.age = const Value.absent(),
    this.gender = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.address = const Value.absent(),
    this.emergencyContact = const Value.absent(),
    this.medicalHistorySummary = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId);
  static Insertable<PatientProfile> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? age,
    Expression<String>? gender,
    Expression<String>? bloodGroup,
    Expression<String>? address,
    Expression<String>? emergencyContact,
    Expression<String>? medicalHistorySummary,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (age != null) 'age': age,
      if (gender != null) 'gender': gender,
      if (bloodGroup != null) 'blood_group': bloodGroup,
      if (address != null) 'address': address,
      if (emergencyContact != null) 'emergency_contact': emergencyContact,
      if (medicalHistorySummary != null)
        'medical_history_summary': medicalHistorySummary,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PatientProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<int?>? age,
      Value<String?>? gender,
      Value<String?>? bloodGroup,
      Value<String?>? address,
      Value<String?>? emergencyContact,
      Value<String?>? medicalHistorySummary,
      Value<int>? rowid}) {
    return PatientProfilesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      address: address ?? this.address,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      medicalHistorySummary:
          medicalHistorySummary ?? this.medicalHistorySummary,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (bloodGroup.present) {
      map['blood_group'] = Variable<String>(bloodGroup.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (emergencyContact.present) {
      map['emergency_contact'] = Variable<String>(emergencyContact.value);
    }
    if (medicalHistorySummary.present) {
      map['medical_history_summary'] =
          Variable<String>(medicalHistorySummary.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PatientProfilesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('age: $age, ')
          ..write('gender: $gender, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('address: $address, ')
          ..write('emergencyContact: $emergencyContact, ')
          ..write('medicalHistorySummary: $medicalHistorySummary, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoctorProfilesTable extends DoctorProfiles
    with TableInfo<$DoctorProfilesTable, DoctorProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoctorProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _doctorTypeMeta =
      const VerificationMeta('doctorType');
  @override
  late final GeneratedColumn<String> doctorType = GeneratedColumn<String>(
      'doctor_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _qualificationMeta =
      const VerificationMeta('qualification');
  @override
  late final GeneratedColumn<String> qualification = GeneratedColumn<String>(
      'qualification', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _experienceYearsMeta =
      const VerificationMeta('experienceYears');
  @override
  late final GeneratedColumn<int> experienceYears = GeneratedColumn<int>(
      'experience_years', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _hospitalNameMeta =
      const VerificationMeta('hospitalName');
  @override
  late final GeneratedColumn<String> hospitalName = GeneratedColumn<String>(
      'hospital_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _consultationFeeMeta =
      const VerificationMeta('consultationFee');
  @override
  late final GeneratedColumn<double> consultationFee = GeneratedColumn<double>(
      'consultation_fee', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
      'rating', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(4.5));
  static const VerificationMeta _isApprovedMeta =
      const VerificationMeta('isApproved');
  @override
  late final GeneratedColumn<bool> isApproved = GeneratedColumn<bool>(
      'is_approved', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_approved" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _bioMeta = const VerificationMeta('bio');
  @override
  late final GeneratedColumn<String> bio = GeneratedColumn<String>(
      'bio', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userId,
        doctorType,
        qualification,
        experienceYears,
        hospitalName,
        consultationFee,
        rating,
        isApproved,
        bio
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'doctor_profiles';
  @override
  VerificationContext validateIntegrity(Insertable<DoctorProfile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('doctor_type')) {
      context.handle(
          _doctorTypeMeta,
          doctorType.isAcceptableOrUnknown(
              data['doctor_type']!, _doctorTypeMeta));
    } else if (isInserting) {
      context.missing(_doctorTypeMeta);
    }
    if (data.containsKey('qualification')) {
      context.handle(
          _qualificationMeta,
          qualification.isAcceptableOrUnknown(
              data['qualification']!, _qualificationMeta));
    } else if (isInserting) {
      context.missing(_qualificationMeta);
    }
    if (data.containsKey('experience_years')) {
      context.handle(
          _experienceYearsMeta,
          experienceYears.isAcceptableOrUnknown(
              data['experience_years']!, _experienceYearsMeta));
    } else if (isInserting) {
      context.missing(_experienceYearsMeta);
    }
    if (data.containsKey('hospital_name')) {
      context.handle(
          _hospitalNameMeta,
          hospitalName.isAcceptableOrUnknown(
              data['hospital_name']!, _hospitalNameMeta));
    } else if (isInserting) {
      context.missing(_hospitalNameMeta);
    }
    if (data.containsKey('consultation_fee')) {
      context.handle(
          _consultationFeeMeta,
          consultationFee.isAcceptableOrUnknown(
              data['consultation_fee']!, _consultationFeeMeta));
    } else if (isInserting) {
      context.missing(_consultationFeeMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(_ratingMeta,
          rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta));
    }
    if (data.containsKey('is_approved')) {
      context.handle(
          _isApprovedMeta,
          isApproved.isAcceptableOrUnknown(
              data['is_approved']!, _isApprovedMeta));
    }
    if (data.containsKey('bio')) {
      context.handle(
          _bioMeta, bio.isAcceptableOrUnknown(data['bio']!, _bioMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoctorProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoctorProfile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      doctorType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doctor_type'])!,
      qualification: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}qualification'])!,
      experienceYears: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}experience_years'])!,
      hospitalName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}hospital_name'])!,
      consultationFee: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}consultation_fee'])!,
      rating: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rating'])!,
      isApproved: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_approved'])!,
      bio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bio']),
    );
  }

  @override
  $DoctorProfilesTable createAlias(String alias) {
    return $DoctorProfilesTable(attachedDatabase, alias);
  }
}

class DoctorProfile extends DataClass implements Insertable<DoctorProfile> {
  final String id;
  final String userId;
  final String doctorType;
  final String qualification;
  final int experienceYears;
  final String hospitalName;
  final double consultationFee;
  final double rating;
  final bool isApproved;
  final String? bio;
  const DoctorProfile(
      {required this.id,
      required this.userId,
      required this.doctorType,
      required this.qualification,
      required this.experienceYears,
      required this.hospitalName,
      required this.consultationFee,
      required this.rating,
      required this.isApproved,
      this.bio});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['doctor_type'] = Variable<String>(doctorType);
    map['qualification'] = Variable<String>(qualification);
    map['experience_years'] = Variable<int>(experienceYears);
    map['hospital_name'] = Variable<String>(hospitalName);
    map['consultation_fee'] = Variable<double>(consultationFee);
    map['rating'] = Variable<double>(rating);
    map['is_approved'] = Variable<bool>(isApproved);
    if (!nullToAbsent || bio != null) {
      map['bio'] = Variable<String>(bio);
    }
    return map;
  }

  DoctorProfilesCompanion toCompanion(bool nullToAbsent) {
    return DoctorProfilesCompanion(
      id: Value(id),
      userId: Value(userId),
      doctorType: Value(doctorType),
      qualification: Value(qualification),
      experienceYears: Value(experienceYears),
      hospitalName: Value(hospitalName),
      consultationFee: Value(consultationFee),
      rating: Value(rating),
      isApproved: Value(isApproved),
      bio: bio == null && nullToAbsent ? const Value.absent() : Value(bio),
    );
  }

  factory DoctorProfile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoctorProfile(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      doctorType: serializer.fromJson<String>(json['doctorType']),
      qualification: serializer.fromJson<String>(json['qualification']),
      experienceYears: serializer.fromJson<int>(json['experienceYears']),
      hospitalName: serializer.fromJson<String>(json['hospitalName']),
      consultationFee: serializer.fromJson<double>(json['consultationFee']),
      rating: serializer.fromJson<double>(json['rating']),
      isApproved: serializer.fromJson<bool>(json['isApproved']),
      bio: serializer.fromJson<String?>(json['bio']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'doctorType': serializer.toJson<String>(doctorType),
      'qualification': serializer.toJson<String>(qualification),
      'experienceYears': serializer.toJson<int>(experienceYears),
      'hospitalName': serializer.toJson<String>(hospitalName),
      'consultationFee': serializer.toJson<double>(consultationFee),
      'rating': serializer.toJson<double>(rating),
      'isApproved': serializer.toJson<bool>(isApproved),
      'bio': serializer.toJson<String?>(bio),
    };
  }

  DoctorProfile copyWith(
          {String? id,
          String? userId,
          String? doctorType,
          String? qualification,
          int? experienceYears,
          String? hospitalName,
          double? consultationFee,
          double? rating,
          bool? isApproved,
          Value<String?> bio = const Value.absent()}) =>
      DoctorProfile(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        doctorType: doctorType ?? this.doctorType,
        qualification: qualification ?? this.qualification,
        experienceYears: experienceYears ?? this.experienceYears,
        hospitalName: hospitalName ?? this.hospitalName,
        consultationFee: consultationFee ?? this.consultationFee,
        rating: rating ?? this.rating,
        isApproved: isApproved ?? this.isApproved,
        bio: bio.present ? bio.value : this.bio,
      );
  DoctorProfile copyWithCompanion(DoctorProfilesCompanion data) {
    return DoctorProfile(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      doctorType:
          data.doctorType.present ? data.doctorType.value : this.doctorType,
      qualification: data.qualification.present
          ? data.qualification.value
          : this.qualification,
      experienceYears: data.experienceYears.present
          ? data.experienceYears.value
          : this.experienceYears,
      hospitalName: data.hospitalName.present
          ? data.hospitalName.value
          : this.hospitalName,
      consultationFee: data.consultationFee.present
          ? data.consultationFee.value
          : this.consultationFee,
      rating: data.rating.present ? data.rating.value : this.rating,
      isApproved:
          data.isApproved.present ? data.isApproved.value : this.isApproved,
      bio: data.bio.present ? data.bio.value : this.bio,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoctorProfile(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('doctorType: $doctorType, ')
          ..write('qualification: $qualification, ')
          ..write('experienceYears: $experienceYears, ')
          ..write('hospitalName: $hospitalName, ')
          ..write('consultationFee: $consultationFee, ')
          ..write('rating: $rating, ')
          ..write('isApproved: $isApproved, ')
          ..write('bio: $bio')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, doctorType, qualification,
      experienceYears, hospitalName, consultationFee, rating, isApproved, bio);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoctorProfile &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.doctorType == this.doctorType &&
          other.qualification == this.qualification &&
          other.experienceYears == this.experienceYears &&
          other.hospitalName == this.hospitalName &&
          other.consultationFee == this.consultationFee &&
          other.rating == this.rating &&
          other.isApproved == this.isApproved &&
          other.bio == this.bio);
}

class DoctorProfilesCompanion extends UpdateCompanion<DoctorProfile> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> doctorType;
  final Value<String> qualification;
  final Value<int> experienceYears;
  final Value<String> hospitalName;
  final Value<double> consultationFee;
  final Value<double> rating;
  final Value<bool> isApproved;
  final Value<String?> bio;
  final Value<int> rowid;
  const DoctorProfilesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.doctorType = const Value.absent(),
    this.qualification = const Value.absent(),
    this.experienceYears = const Value.absent(),
    this.hospitalName = const Value.absent(),
    this.consultationFee = const Value.absent(),
    this.rating = const Value.absent(),
    this.isApproved = const Value.absent(),
    this.bio = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoctorProfilesCompanion.insert({
    required String id,
    required String userId,
    required String doctorType,
    required String qualification,
    required int experienceYears,
    required String hospitalName,
    required double consultationFee,
    this.rating = const Value.absent(),
    this.isApproved = const Value.absent(),
    this.bio = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        doctorType = Value(doctorType),
        qualification = Value(qualification),
        experienceYears = Value(experienceYears),
        hospitalName = Value(hospitalName),
        consultationFee = Value(consultationFee);
  static Insertable<DoctorProfile> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? doctorType,
    Expression<String>? qualification,
    Expression<int>? experienceYears,
    Expression<String>? hospitalName,
    Expression<double>? consultationFee,
    Expression<double>? rating,
    Expression<bool>? isApproved,
    Expression<String>? bio,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (doctorType != null) 'doctor_type': doctorType,
      if (qualification != null) 'qualification': qualification,
      if (experienceYears != null) 'experience_years': experienceYears,
      if (hospitalName != null) 'hospital_name': hospitalName,
      if (consultationFee != null) 'consultation_fee': consultationFee,
      if (rating != null) 'rating': rating,
      if (isApproved != null) 'is_approved': isApproved,
      if (bio != null) 'bio': bio,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoctorProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String>? doctorType,
      Value<String>? qualification,
      Value<int>? experienceYears,
      Value<String>? hospitalName,
      Value<double>? consultationFee,
      Value<double>? rating,
      Value<bool>? isApproved,
      Value<String?>? bio,
      Value<int>? rowid}) {
    return DoctorProfilesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      doctorType: doctorType ?? this.doctorType,
      qualification: qualification ?? this.qualification,
      experienceYears: experienceYears ?? this.experienceYears,
      hospitalName: hospitalName ?? this.hospitalName,
      consultationFee: consultationFee ?? this.consultationFee,
      rating: rating ?? this.rating,
      isApproved: isApproved ?? this.isApproved,
      bio: bio ?? this.bio,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (doctorType.present) {
      map['doctor_type'] = Variable<String>(doctorType.value);
    }
    if (qualification.present) {
      map['qualification'] = Variable<String>(qualification.value);
    }
    if (experienceYears.present) {
      map['experience_years'] = Variable<int>(experienceYears.value);
    }
    if (hospitalName.present) {
      map['hospital_name'] = Variable<String>(hospitalName.value);
    }
    if (consultationFee.present) {
      map['consultation_fee'] = Variable<double>(consultationFee.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (isApproved.present) {
      map['is_approved'] = Variable<bool>(isApproved.value);
    }
    if (bio.present) {
      map['bio'] = Variable<String>(bio.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoctorProfilesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('doctorType: $doctorType, ')
          ..write('qualification: $qualification, ')
          ..write('experienceYears: $experienceYears, ')
          ..write('hospitalName: $hospitalName, ')
          ..write('consultationFee: $consultationFee, ')
          ..write('rating: $rating, ')
          ..write('isApproved: $isApproved, ')
          ..write('bio: $bio, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeliveryPartnerProfilesTable extends DeliveryPartnerProfiles
    with TableInfo<$DeliveryPartnerProfilesTable, DeliveryPartnerProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeliveryPartnerProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _vehicleTypeMeta =
      const VerificationMeta('vehicleType');
  @override
  late final GeneratedColumn<String> vehicleType = GeneratedColumn<String>(
      'vehicle_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _vehicleNumberMeta =
      const VerificationMeta('vehicleNumber');
  @override
  late final GeneratedColumn<String> vehicleNumber = GeneratedColumn<String>(
      'vehicle_number', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _licenseNumberMeta =
      const VerificationMeta('licenseNumber');
  @override
  late final GeneratedColumn<String> licenseNumber = GeneratedColumn<String>(
      'license_number', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _currentLatMeta =
      const VerificationMeta('currentLat');
  @override
  late final GeneratedColumn<double> currentLat = GeneratedColumn<double>(
      'current_lat', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _currentLngMeta =
      const VerificationMeta('currentLng');
  @override
  late final GeneratedColumn<double> currentLng = GeneratedColumn<double>(
      'current_lng', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userId,
        vehicleType,
        vehicleNumber,
        licenseNumber,
        isActive,
        currentLat,
        currentLng
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'delivery_partner_profiles';
  @override
  VerificationContext validateIntegrity(
      Insertable<DeliveryPartnerProfile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('vehicle_type')) {
      context.handle(
          _vehicleTypeMeta,
          vehicleType.isAcceptableOrUnknown(
              data['vehicle_type']!, _vehicleTypeMeta));
    } else if (isInserting) {
      context.missing(_vehicleTypeMeta);
    }
    if (data.containsKey('vehicle_number')) {
      context.handle(
          _vehicleNumberMeta,
          vehicleNumber.isAcceptableOrUnknown(
              data['vehicle_number']!, _vehicleNumberMeta));
    } else if (isInserting) {
      context.missing(_vehicleNumberMeta);
    }
    if (data.containsKey('license_number')) {
      context.handle(
          _licenseNumberMeta,
          licenseNumber.isAcceptableOrUnknown(
              data['license_number']!, _licenseNumberMeta));
    } else if (isInserting) {
      context.missing(_licenseNumberMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('current_lat')) {
      context.handle(
          _currentLatMeta,
          currentLat.isAcceptableOrUnknown(
              data['current_lat']!, _currentLatMeta));
    }
    if (data.containsKey('current_lng')) {
      context.handle(
          _currentLngMeta,
          currentLng.isAcceptableOrUnknown(
              data['current_lng']!, _currentLngMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeliveryPartnerProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeliveryPartnerProfile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      vehicleType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}vehicle_type'])!,
      vehicleNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}vehicle_number'])!,
      licenseNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}license_number'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      currentLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}current_lat']),
      currentLng: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}current_lng']),
    );
  }

  @override
  $DeliveryPartnerProfilesTable createAlias(String alias) {
    return $DeliveryPartnerProfilesTable(attachedDatabase, alias);
  }
}

class DeliveryPartnerProfile extends DataClass
    implements Insertable<DeliveryPartnerProfile> {
  final String id;
  final String userId;
  final String vehicleType;
  final String vehicleNumber;
  final String licenseNumber;
  final bool isActive;
  final double? currentLat;
  final double? currentLng;
  const DeliveryPartnerProfile(
      {required this.id,
      required this.userId,
      required this.vehicleType,
      required this.vehicleNumber,
      required this.licenseNumber,
      required this.isActive,
      this.currentLat,
      this.currentLng});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['vehicle_type'] = Variable<String>(vehicleType);
    map['vehicle_number'] = Variable<String>(vehicleNumber);
    map['license_number'] = Variable<String>(licenseNumber);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || currentLat != null) {
      map['current_lat'] = Variable<double>(currentLat);
    }
    if (!nullToAbsent || currentLng != null) {
      map['current_lng'] = Variable<double>(currentLng);
    }
    return map;
  }

  DeliveryPartnerProfilesCompanion toCompanion(bool nullToAbsent) {
    return DeliveryPartnerProfilesCompanion(
      id: Value(id),
      userId: Value(userId),
      vehicleType: Value(vehicleType),
      vehicleNumber: Value(vehicleNumber),
      licenseNumber: Value(licenseNumber),
      isActive: Value(isActive),
      currentLat: currentLat == null && nullToAbsent
          ? const Value.absent()
          : Value(currentLat),
      currentLng: currentLng == null && nullToAbsent
          ? const Value.absent()
          : Value(currentLng),
    );
  }

  factory DeliveryPartnerProfile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeliveryPartnerProfile(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      vehicleType: serializer.fromJson<String>(json['vehicleType']),
      vehicleNumber: serializer.fromJson<String>(json['vehicleNumber']),
      licenseNumber: serializer.fromJson<String>(json['licenseNumber']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      currentLat: serializer.fromJson<double?>(json['currentLat']),
      currentLng: serializer.fromJson<double?>(json['currentLng']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'vehicleType': serializer.toJson<String>(vehicleType),
      'vehicleNumber': serializer.toJson<String>(vehicleNumber),
      'licenseNumber': serializer.toJson<String>(licenseNumber),
      'isActive': serializer.toJson<bool>(isActive),
      'currentLat': serializer.toJson<double?>(currentLat),
      'currentLng': serializer.toJson<double?>(currentLng),
    };
  }

  DeliveryPartnerProfile copyWith(
          {String? id,
          String? userId,
          String? vehicleType,
          String? vehicleNumber,
          String? licenseNumber,
          bool? isActive,
          Value<double?> currentLat = const Value.absent(),
          Value<double?> currentLng = const Value.absent()}) =>
      DeliveryPartnerProfile(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        vehicleType: vehicleType ?? this.vehicleType,
        vehicleNumber: vehicleNumber ?? this.vehicleNumber,
        licenseNumber: licenseNumber ?? this.licenseNumber,
        isActive: isActive ?? this.isActive,
        currentLat: currentLat.present ? currentLat.value : this.currentLat,
        currentLng: currentLng.present ? currentLng.value : this.currentLng,
      );
  DeliveryPartnerProfile copyWithCompanion(
      DeliveryPartnerProfilesCompanion data) {
    return DeliveryPartnerProfile(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      vehicleType:
          data.vehicleType.present ? data.vehicleType.value : this.vehicleType,
      vehicleNumber: data.vehicleNumber.present
          ? data.vehicleNumber.value
          : this.vehicleNumber,
      licenseNumber: data.licenseNumber.present
          ? data.licenseNumber.value
          : this.licenseNumber,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      currentLat:
          data.currentLat.present ? data.currentLat.value : this.currentLat,
      currentLng:
          data.currentLng.present ? data.currentLng.value : this.currentLng,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryPartnerProfile(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('vehicleType: $vehicleType, ')
          ..write('vehicleNumber: $vehicleNumber, ')
          ..write('licenseNumber: $licenseNumber, ')
          ..write('isActive: $isActive, ')
          ..write('currentLat: $currentLat, ')
          ..write('currentLng: $currentLng')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, vehicleType, vehicleNumber,
      licenseNumber, isActive, currentLat, currentLng);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeliveryPartnerProfile &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.vehicleType == this.vehicleType &&
          other.vehicleNumber == this.vehicleNumber &&
          other.licenseNumber == this.licenseNumber &&
          other.isActive == this.isActive &&
          other.currentLat == this.currentLat &&
          other.currentLng == this.currentLng);
}

class DeliveryPartnerProfilesCompanion
    extends UpdateCompanion<DeliveryPartnerProfile> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> vehicleType;
  final Value<String> vehicleNumber;
  final Value<String> licenseNumber;
  final Value<bool> isActive;
  final Value<double?> currentLat;
  final Value<double?> currentLng;
  final Value<int> rowid;
  const DeliveryPartnerProfilesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.vehicleType = const Value.absent(),
    this.vehicleNumber = const Value.absent(),
    this.licenseNumber = const Value.absent(),
    this.isActive = const Value.absent(),
    this.currentLat = const Value.absent(),
    this.currentLng = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeliveryPartnerProfilesCompanion.insert({
    required String id,
    required String userId,
    required String vehicleType,
    required String vehicleNumber,
    required String licenseNumber,
    this.isActive = const Value.absent(),
    this.currentLat = const Value.absent(),
    this.currentLng = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        vehicleType = Value(vehicleType),
        vehicleNumber = Value(vehicleNumber),
        licenseNumber = Value(licenseNumber);
  static Insertable<DeliveryPartnerProfile> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? vehicleType,
    Expression<String>? vehicleNumber,
    Expression<String>? licenseNumber,
    Expression<bool>? isActive,
    Expression<double>? currentLat,
    Expression<double>? currentLng,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (vehicleType != null) 'vehicle_type': vehicleType,
      if (vehicleNumber != null) 'vehicle_number': vehicleNumber,
      if (licenseNumber != null) 'license_number': licenseNumber,
      if (isActive != null) 'is_active': isActive,
      if (currentLat != null) 'current_lat': currentLat,
      if (currentLng != null) 'current_lng': currentLng,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeliveryPartnerProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String>? vehicleType,
      Value<String>? vehicleNumber,
      Value<String>? licenseNumber,
      Value<bool>? isActive,
      Value<double?>? currentLat,
      Value<double?>? currentLng,
      Value<int>? rowid}) {
    return DeliveryPartnerProfilesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      isActive: isActive ?? this.isActive,
      currentLat: currentLat ?? this.currentLat,
      currentLng: currentLng ?? this.currentLng,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (vehicleType.present) {
      map['vehicle_type'] = Variable<String>(vehicleType.value);
    }
    if (vehicleNumber.present) {
      map['vehicle_number'] = Variable<String>(vehicleNumber.value);
    }
    if (licenseNumber.present) {
      map['license_number'] = Variable<String>(licenseNumber.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (currentLat.present) {
      map['current_lat'] = Variable<double>(currentLat.value);
    }
    if (currentLng.present) {
      map['current_lng'] = Variable<double>(currentLng.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryPartnerProfilesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('vehicleType: $vehicleType, ')
          ..write('vehicleNumber: $vehicleNumber, ')
          ..write('licenseNumber: $licenseNumber, ')
          ..write('isActive: $isActive, ')
          ..write('currentLat: $currentLat, ')
          ..write('currentLng: $currentLng, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoctorSchedulesTable extends DoctorSchedules
    with TableInfo<$DoctorSchedulesTable, DoctorSchedule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoctorSchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _doctorIdMeta =
      const VerificationMeta('doctorId');
  @override
  late final GeneratedColumn<String> doctorId = GeneratedColumn<String>(
      'doctor_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES doctor_profiles (id)'));
  static const VerificationMeta _dayOfWeekMeta =
      const VerificationMeta('dayOfWeek');
  @override
  late final GeneratedColumn<int> dayOfWeek = GeneratedColumn<int>(
      'day_of_week', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _startTimeMeta =
      const VerificationMeta('startTime');
  @override
  late final GeneratedColumn<String> startTime = GeneratedColumn<String>(
      'start_time', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _endTimeMeta =
      const VerificationMeta('endTime');
  @override
  late final GeneratedColumn<String> endTime = GeneratedColumn<String>(
      'end_time', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _slotDurationMinutesMeta =
      const VerificationMeta('slotDurationMinutes');
  @override
  late final GeneratedColumn<int> slotDurationMinutes = GeneratedColumn<int>(
      'slot_duration_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(30));
  @override
  List<GeneratedColumn> get $columns =>
      [id, doctorId, dayOfWeek, startTime, endTime, slotDurationMinutes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'doctor_schedules';
  @override
  VerificationContext validateIntegrity(Insertable<DoctorSchedule> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('doctor_id')) {
      context.handle(_doctorIdMeta,
          doctorId.isAcceptableOrUnknown(data['doctor_id']!, _doctorIdMeta));
    } else if (isInserting) {
      context.missing(_doctorIdMeta);
    }
    if (data.containsKey('day_of_week')) {
      context.handle(
          _dayOfWeekMeta,
          dayOfWeek.isAcceptableOrUnknown(
              data['day_of_week']!, _dayOfWeekMeta));
    } else if (isInserting) {
      context.missing(_dayOfWeekMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(_startTimeMeta,
          startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta));
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(_endTimeMeta,
          endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta));
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    if (data.containsKey('slot_duration_minutes')) {
      context.handle(
          _slotDurationMinutesMeta,
          slotDurationMinutes.isAcceptableOrUnknown(
              data['slot_duration_minutes']!, _slotDurationMinutesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoctorSchedule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoctorSchedule(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      doctorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doctor_id'])!,
      dayOfWeek: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}day_of_week'])!,
      startTime: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}start_time'])!,
      endTime: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}end_time'])!,
      slotDurationMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}slot_duration_minutes'])!,
    );
  }

  @override
  $DoctorSchedulesTable createAlias(String alias) {
    return $DoctorSchedulesTable(attachedDatabase, alias);
  }
}

class DoctorSchedule extends DataClass implements Insertable<DoctorSchedule> {
  final String id;
  final String doctorId;
  final int dayOfWeek;
  final String startTime;
  final String endTime;
  final int slotDurationMinutes;
  const DoctorSchedule(
      {required this.id,
      required this.doctorId,
      required this.dayOfWeek,
      required this.startTime,
      required this.endTime,
      required this.slotDurationMinutes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['doctor_id'] = Variable<String>(doctorId);
    map['day_of_week'] = Variable<int>(dayOfWeek);
    map['start_time'] = Variable<String>(startTime);
    map['end_time'] = Variable<String>(endTime);
    map['slot_duration_minutes'] = Variable<int>(slotDurationMinutes);
    return map;
  }

  DoctorSchedulesCompanion toCompanion(bool nullToAbsent) {
    return DoctorSchedulesCompanion(
      id: Value(id),
      doctorId: Value(doctorId),
      dayOfWeek: Value(dayOfWeek),
      startTime: Value(startTime),
      endTime: Value(endTime),
      slotDurationMinutes: Value(slotDurationMinutes),
    );
  }

  factory DoctorSchedule.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoctorSchedule(
      id: serializer.fromJson<String>(json['id']),
      doctorId: serializer.fromJson<String>(json['doctorId']),
      dayOfWeek: serializer.fromJson<int>(json['dayOfWeek']),
      startTime: serializer.fromJson<String>(json['startTime']),
      endTime: serializer.fromJson<String>(json['endTime']),
      slotDurationMinutes:
          serializer.fromJson<int>(json['slotDurationMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'doctorId': serializer.toJson<String>(doctorId),
      'dayOfWeek': serializer.toJson<int>(dayOfWeek),
      'startTime': serializer.toJson<String>(startTime),
      'endTime': serializer.toJson<String>(endTime),
      'slotDurationMinutes': serializer.toJson<int>(slotDurationMinutes),
    };
  }

  DoctorSchedule copyWith(
          {String? id,
          String? doctorId,
          int? dayOfWeek,
          String? startTime,
          String? endTime,
          int? slotDurationMinutes}) =>
      DoctorSchedule(
        id: id ?? this.id,
        doctorId: doctorId ?? this.doctorId,
        dayOfWeek: dayOfWeek ?? this.dayOfWeek,
        startTime: startTime ?? this.startTime,
        endTime: endTime ?? this.endTime,
        slotDurationMinutes: slotDurationMinutes ?? this.slotDurationMinutes,
      );
  DoctorSchedule copyWithCompanion(DoctorSchedulesCompanion data) {
    return DoctorSchedule(
      id: data.id.present ? data.id.value : this.id,
      doctorId: data.doctorId.present ? data.doctorId.value : this.doctorId,
      dayOfWeek: data.dayOfWeek.present ? data.dayOfWeek.value : this.dayOfWeek,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      slotDurationMinutes: data.slotDurationMinutes.present
          ? data.slotDurationMinutes.value
          : this.slotDurationMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoctorSchedule(')
          ..write('id: $id, ')
          ..write('doctorId: $doctorId, ')
          ..write('dayOfWeek: $dayOfWeek, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('slotDurationMinutes: $slotDurationMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, doctorId, dayOfWeek, startTime, endTime, slotDurationMinutes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoctorSchedule &&
          other.id == this.id &&
          other.doctorId == this.doctorId &&
          other.dayOfWeek == this.dayOfWeek &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.slotDurationMinutes == this.slotDurationMinutes);
}

class DoctorSchedulesCompanion extends UpdateCompanion<DoctorSchedule> {
  final Value<String> id;
  final Value<String> doctorId;
  final Value<int> dayOfWeek;
  final Value<String> startTime;
  final Value<String> endTime;
  final Value<int> slotDurationMinutes;
  final Value<int> rowid;
  const DoctorSchedulesCompanion({
    this.id = const Value.absent(),
    this.doctorId = const Value.absent(),
    this.dayOfWeek = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.slotDurationMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoctorSchedulesCompanion.insert({
    required String id,
    required String doctorId,
    required int dayOfWeek,
    required String startTime,
    required String endTime,
    this.slotDurationMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        doctorId = Value(doctorId),
        dayOfWeek = Value(dayOfWeek),
        startTime = Value(startTime),
        endTime = Value(endTime);
  static Insertable<DoctorSchedule> custom({
    Expression<String>? id,
    Expression<String>? doctorId,
    Expression<int>? dayOfWeek,
    Expression<String>? startTime,
    Expression<String>? endTime,
    Expression<int>? slotDurationMinutes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (doctorId != null) 'doctor_id': doctorId,
      if (dayOfWeek != null) 'day_of_week': dayOfWeek,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (slotDurationMinutes != null)
        'slot_duration_minutes': slotDurationMinutes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoctorSchedulesCompanion copyWith(
      {Value<String>? id,
      Value<String>? doctorId,
      Value<int>? dayOfWeek,
      Value<String>? startTime,
      Value<String>? endTime,
      Value<int>? slotDurationMinutes,
      Value<int>? rowid}) {
    return DoctorSchedulesCompanion(
      id: id ?? this.id,
      doctorId: doctorId ?? this.doctorId,
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      slotDurationMinutes: slotDurationMinutes ?? this.slotDurationMinutes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (doctorId.present) {
      map['doctor_id'] = Variable<String>(doctorId.value);
    }
    if (dayOfWeek.present) {
      map['day_of_week'] = Variable<int>(dayOfWeek.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<String>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<String>(endTime.value);
    }
    if (slotDurationMinutes.present) {
      map['slot_duration_minutes'] = Variable<int>(slotDurationMinutes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoctorSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('doctorId: $doctorId, ')
          ..write('dayOfWeek: $dayOfWeek, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('slotDurationMinutes: $slotDurationMinutes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoctorBlockedDatesTable extends DoctorBlockedDates
    with TableInfo<$DoctorBlockedDatesTable, DoctorBlockedDate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoctorBlockedDatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _doctorIdMeta =
      const VerificationMeta('doctorId');
  @override
  late final GeneratedColumn<String> doctorId = GeneratedColumn<String>(
      'doctor_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES doctor_profiles (id)'));
  static const VerificationMeta _blockedDateMeta =
      const VerificationMeta('blockedDate');
  @override
  late final GeneratedColumn<DateTime> blockedDate = GeneratedColumn<DateTime>(
      'blocked_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, doctorId, blockedDate, reason];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'doctor_blocked_dates';
  @override
  VerificationContext validateIntegrity(Insertable<DoctorBlockedDate> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('doctor_id')) {
      context.handle(_doctorIdMeta,
          doctorId.isAcceptableOrUnknown(data['doctor_id']!, _doctorIdMeta));
    } else if (isInserting) {
      context.missing(_doctorIdMeta);
    }
    if (data.containsKey('blocked_date')) {
      context.handle(
          _blockedDateMeta,
          blockedDate.isAcceptableOrUnknown(
              data['blocked_date']!, _blockedDateMeta));
    } else if (isInserting) {
      context.missing(_blockedDateMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoctorBlockedDate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoctorBlockedDate(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      doctorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doctor_id'])!,
      blockedDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}blocked_date'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
    );
  }

  @override
  $DoctorBlockedDatesTable createAlias(String alias) {
    return $DoctorBlockedDatesTable(attachedDatabase, alias);
  }
}

class DoctorBlockedDate extends DataClass
    implements Insertable<DoctorBlockedDate> {
  final String id;
  final String doctorId;
  final DateTime blockedDate;
  final String? reason;
  const DoctorBlockedDate(
      {required this.id,
      required this.doctorId,
      required this.blockedDate,
      this.reason});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['doctor_id'] = Variable<String>(doctorId);
    map['blocked_date'] = Variable<DateTime>(blockedDate);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    return map;
  }

  DoctorBlockedDatesCompanion toCompanion(bool nullToAbsent) {
    return DoctorBlockedDatesCompanion(
      id: Value(id),
      doctorId: Value(doctorId),
      blockedDate: Value(blockedDate),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
    );
  }

  factory DoctorBlockedDate.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoctorBlockedDate(
      id: serializer.fromJson<String>(json['id']),
      doctorId: serializer.fromJson<String>(json['doctorId']),
      blockedDate: serializer.fromJson<DateTime>(json['blockedDate']),
      reason: serializer.fromJson<String?>(json['reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'doctorId': serializer.toJson<String>(doctorId),
      'blockedDate': serializer.toJson<DateTime>(blockedDate),
      'reason': serializer.toJson<String?>(reason),
    };
  }

  DoctorBlockedDate copyWith(
          {String? id,
          String? doctorId,
          DateTime? blockedDate,
          Value<String?> reason = const Value.absent()}) =>
      DoctorBlockedDate(
        id: id ?? this.id,
        doctorId: doctorId ?? this.doctorId,
        blockedDate: blockedDate ?? this.blockedDate,
        reason: reason.present ? reason.value : this.reason,
      );
  DoctorBlockedDate copyWithCompanion(DoctorBlockedDatesCompanion data) {
    return DoctorBlockedDate(
      id: data.id.present ? data.id.value : this.id,
      doctorId: data.doctorId.present ? data.doctorId.value : this.doctorId,
      blockedDate:
          data.blockedDate.present ? data.blockedDate.value : this.blockedDate,
      reason: data.reason.present ? data.reason.value : this.reason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoctorBlockedDate(')
          ..write('id: $id, ')
          ..write('doctorId: $doctorId, ')
          ..write('blockedDate: $blockedDate, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, doctorId, blockedDate, reason);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoctorBlockedDate &&
          other.id == this.id &&
          other.doctorId == this.doctorId &&
          other.blockedDate == this.blockedDate &&
          other.reason == this.reason);
}

class DoctorBlockedDatesCompanion extends UpdateCompanion<DoctorBlockedDate> {
  final Value<String> id;
  final Value<String> doctorId;
  final Value<DateTime> blockedDate;
  final Value<String?> reason;
  final Value<int> rowid;
  const DoctorBlockedDatesCompanion({
    this.id = const Value.absent(),
    this.doctorId = const Value.absent(),
    this.blockedDate = const Value.absent(),
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoctorBlockedDatesCompanion.insert({
    required String id,
    required String doctorId,
    required DateTime blockedDate,
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        doctorId = Value(doctorId),
        blockedDate = Value(blockedDate);
  static Insertable<DoctorBlockedDate> custom({
    Expression<String>? id,
    Expression<String>? doctorId,
    Expression<DateTime>? blockedDate,
    Expression<String>? reason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (doctorId != null) 'doctor_id': doctorId,
      if (blockedDate != null) 'blocked_date': blockedDate,
      if (reason != null) 'reason': reason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoctorBlockedDatesCompanion copyWith(
      {Value<String>? id,
      Value<String>? doctorId,
      Value<DateTime>? blockedDate,
      Value<String?>? reason,
      Value<int>? rowid}) {
    return DoctorBlockedDatesCompanion(
      id: id ?? this.id,
      doctorId: doctorId ?? this.doctorId,
      blockedDate: blockedDate ?? this.blockedDate,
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
    if (doctorId.present) {
      map['doctor_id'] = Variable<String>(doctorId.value);
    }
    if (blockedDate.present) {
      map['blocked_date'] = Variable<DateTime>(blockedDate.value);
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
    return (StringBuffer('DoctorBlockedDatesCompanion(')
          ..write('id: $id, ')
          ..write('doctorId: $doctorId, ')
          ..write('blockedDate: $blockedDate, ')
          ..write('reason: $reason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppointmentsTable extends Appointments
    with TableInfo<$AppointmentsTable, Appointment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppointmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _doctorIdMeta =
      const VerificationMeta('doctorId');
  @override
  late final GeneratedColumn<String> doctorId = GeneratedColumn<String>(
      'doctor_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES doctor_profiles (id)'));
  static const VerificationMeta _appointmentDateMeta =
      const VerificationMeta('appointmentDate');
  @override
  late final GeneratedColumn<DateTime> appointmentDate =
      GeneratedColumn<DateTime>('appointment_date', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _timeSlotMeta =
      const VerificationMeta('timeSlot');
  @override
  late final GeneratedColumn<String> timeSlot = GeneratedColumn<String>(
      'time_slot', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _doctorTypeMeta =
      const VerificationMeta('doctorType');
  @override
  late final GeneratedColumn<String> doctorType = GeneratedColumn<String>(
      'doctor_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _consultationFeeMeta =
      const VerificationMeta('consultationFee');
  @override
  late final GeneratedColumn<double> consultationFee = GeneratedColumn<double>(
      'consultation_fee', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        patientId,
        doctorId,
        appointmentDate,
        timeSlot,
        doctorType,
        status,
        reason,
        consultationFee,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'appointments';
  @override
  VerificationContext validateIntegrity(Insertable<Appointment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('doctor_id')) {
      context.handle(_doctorIdMeta,
          doctorId.isAcceptableOrUnknown(data['doctor_id']!, _doctorIdMeta));
    } else if (isInserting) {
      context.missing(_doctorIdMeta);
    }
    if (data.containsKey('appointment_date')) {
      context.handle(
          _appointmentDateMeta,
          appointmentDate.isAcceptableOrUnknown(
              data['appointment_date']!, _appointmentDateMeta));
    } else if (isInserting) {
      context.missing(_appointmentDateMeta);
    }
    if (data.containsKey('time_slot')) {
      context.handle(_timeSlotMeta,
          timeSlot.isAcceptableOrUnknown(data['time_slot']!, _timeSlotMeta));
    } else if (isInserting) {
      context.missing(_timeSlotMeta);
    }
    if (data.containsKey('doctor_type')) {
      context.handle(
          _doctorTypeMeta,
          doctorType.isAcceptableOrUnknown(
              data['doctor_type']!, _doctorTypeMeta));
    } else if (isInserting) {
      context.missing(_doctorTypeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('consultation_fee')) {
      context.handle(
          _consultationFeeMeta,
          consultationFee.isAcceptableOrUnknown(
              data['consultation_fee']!, _consultationFeeMeta));
    } else if (isInserting) {
      context.missing(_consultationFeeMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Appointment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Appointment(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      doctorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doctor_id'])!,
      appointmentDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}appointment_date'])!,
      timeSlot: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}time_slot'])!,
      doctorType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doctor_type'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
      consultationFee: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}consultation_fee'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AppointmentsTable createAlias(String alias) {
    return $AppointmentsTable(attachedDatabase, alias);
  }
}

class Appointment extends DataClass implements Insertable<Appointment> {
  final String id;
  final String patientId;
  final String doctorId;
  final DateTime appointmentDate;
  final String timeSlot;
  final String doctorType;
  final String status;
  final String? reason;
  final double consultationFee;
  final DateTime createdAt;
  const Appointment(
      {required this.id,
      required this.patientId,
      required this.doctorId,
      required this.appointmentDate,
      required this.timeSlot,
      required this.doctorType,
      required this.status,
      this.reason,
      required this.consultationFee,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['doctor_id'] = Variable<String>(doctorId);
    map['appointment_date'] = Variable<DateTime>(appointmentDate);
    map['time_slot'] = Variable<String>(timeSlot);
    map['doctor_type'] = Variable<String>(doctorType);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['consultation_fee'] = Variable<double>(consultationFee);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AppointmentsCompanion toCompanion(bool nullToAbsent) {
    return AppointmentsCompanion(
      id: Value(id),
      patientId: Value(patientId),
      doctorId: Value(doctorId),
      appointmentDate: Value(appointmentDate),
      timeSlot: Value(timeSlot),
      doctorType: Value(doctorType),
      status: Value(status),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      consultationFee: Value(consultationFee),
      createdAt: Value(createdAt),
    );
  }

  factory Appointment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Appointment(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      doctorId: serializer.fromJson<String>(json['doctorId']),
      appointmentDate: serializer.fromJson<DateTime>(json['appointmentDate']),
      timeSlot: serializer.fromJson<String>(json['timeSlot']),
      doctorType: serializer.fromJson<String>(json['doctorType']),
      status: serializer.fromJson<String>(json['status']),
      reason: serializer.fromJson<String?>(json['reason']),
      consultationFee: serializer.fromJson<double>(json['consultationFee']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'doctorId': serializer.toJson<String>(doctorId),
      'appointmentDate': serializer.toJson<DateTime>(appointmentDate),
      'timeSlot': serializer.toJson<String>(timeSlot),
      'doctorType': serializer.toJson<String>(doctorType),
      'status': serializer.toJson<String>(status),
      'reason': serializer.toJson<String?>(reason),
      'consultationFee': serializer.toJson<double>(consultationFee),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Appointment copyWith(
          {String? id,
          String? patientId,
          String? doctorId,
          DateTime? appointmentDate,
          String? timeSlot,
          String? doctorType,
          String? status,
          Value<String?> reason = const Value.absent(),
          double? consultationFee,
          DateTime? createdAt}) =>
      Appointment(
        id: id ?? this.id,
        patientId: patientId ?? this.patientId,
        doctorId: doctorId ?? this.doctorId,
        appointmentDate: appointmentDate ?? this.appointmentDate,
        timeSlot: timeSlot ?? this.timeSlot,
        doctorType: doctorType ?? this.doctorType,
        status: status ?? this.status,
        reason: reason.present ? reason.value : this.reason,
        consultationFee: consultationFee ?? this.consultationFee,
        createdAt: createdAt ?? this.createdAt,
      );
  Appointment copyWithCompanion(AppointmentsCompanion data) {
    return Appointment(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      doctorId: data.doctorId.present ? data.doctorId.value : this.doctorId,
      appointmentDate: data.appointmentDate.present
          ? data.appointmentDate.value
          : this.appointmentDate,
      timeSlot: data.timeSlot.present ? data.timeSlot.value : this.timeSlot,
      doctorType:
          data.doctorType.present ? data.doctorType.value : this.doctorType,
      status: data.status.present ? data.status.value : this.status,
      reason: data.reason.present ? data.reason.value : this.reason,
      consultationFee: data.consultationFee.present
          ? data.consultationFee.value
          : this.consultationFee,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Appointment(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('doctorId: $doctorId, ')
          ..write('appointmentDate: $appointmentDate, ')
          ..write('timeSlot: $timeSlot, ')
          ..write('doctorType: $doctorType, ')
          ..write('status: $status, ')
          ..write('reason: $reason, ')
          ..write('consultationFee: $consultationFee, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, patientId, doctorId, appointmentDate,
      timeSlot, doctorType, status, reason, consultationFee, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Appointment &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.doctorId == this.doctorId &&
          other.appointmentDate == this.appointmentDate &&
          other.timeSlot == this.timeSlot &&
          other.doctorType == this.doctorType &&
          other.status == this.status &&
          other.reason == this.reason &&
          other.consultationFee == this.consultationFee &&
          other.createdAt == this.createdAt);
}

class AppointmentsCompanion extends UpdateCompanion<Appointment> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String> doctorId;
  final Value<DateTime> appointmentDate;
  final Value<String> timeSlot;
  final Value<String> doctorType;
  final Value<String> status;
  final Value<String?> reason;
  final Value<double> consultationFee;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AppointmentsCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.doctorId = const Value.absent(),
    this.appointmentDate = const Value.absent(),
    this.timeSlot = const Value.absent(),
    this.doctorType = const Value.absent(),
    this.status = const Value.absent(),
    this.reason = const Value.absent(),
    this.consultationFee = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppointmentsCompanion.insert({
    required String id,
    required String patientId,
    required String doctorId,
    required DateTime appointmentDate,
    required String timeSlot,
    required String doctorType,
    required String status,
    this.reason = const Value.absent(),
    required double consultationFee,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        patientId = Value(patientId),
        doctorId = Value(doctorId),
        appointmentDate = Value(appointmentDate),
        timeSlot = Value(timeSlot),
        doctorType = Value(doctorType),
        status = Value(status),
        consultationFee = Value(consultationFee);
  static Insertable<Appointment> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? doctorId,
    Expression<DateTime>? appointmentDate,
    Expression<String>? timeSlot,
    Expression<String>? doctorType,
    Expression<String>? status,
    Expression<String>? reason,
    Expression<double>? consultationFee,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (doctorId != null) 'doctor_id': doctorId,
      if (appointmentDate != null) 'appointment_date': appointmentDate,
      if (timeSlot != null) 'time_slot': timeSlot,
      if (doctorType != null) 'doctor_type': doctorType,
      if (status != null) 'status': status,
      if (reason != null) 'reason': reason,
      if (consultationFee != null) 'consultation_fee': consultationFee,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppointmentsCompanion copyWith(
      {Value<String>? id,
      Value<String>? patientId,
      Value<String>? doctorId,
      Value<DateTime>? appointmentDate,
      Value<String>? timeSlot,
      Value<String>? doctorType,
      Value<String>? status,
      Value<String?>? reason,
      Value<double>? consultationFee,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return AppointmentsCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      doctorId: doctorId ?? this.doctorId,
      appointmentDate: appointmentDate ?? this.appointmentDate,
      timeSlot: timeSlot ?? this.timeSlot,
      doctorType: doctorType ?? this.doctorType,
      status: status ?? this.status,
      reason: reason ?? this.reason,
      consultationFee: consultationFee ?? this.consultationFee,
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
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (doctorId.present) {
      map['doctor_id'] = Variable<String>(doctorId.value);
    }
    if (appointmentDate.present) {
      map['appointment_date'] = Variable<DateTime>(appointmentDate.value);
    }
    if (timeSlot.present) {
      map['time_slot'] = Variable<String>(timeSlot.value);
    }
    if (doctorType.present) {
      map['doctor_type'] = Variable<String>(doctorType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (consultationFee.present) {
      map['consultation_fee'] = Variable<double>(consultationFee.value);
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
    return (StringBuffer('AppointmentsCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('doctorId: $doctorId, ')
          ..write('appointmentDate: $appointmentDate, ')
          ..write('timeSlot: $timeSlot, ')
          ..write('doctorType: $doctorType, ')
          ..write('status: $status, ')
          ..write('reason: $reason, ')
          ..write('consultationFee: $consultationFee, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrescriptionsTable extends Prescriptions
    with TableInfo<$PrescriptionsTable, Prescription> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrescriptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _appointmentIdMeta =
      const VerificationMeta('appointmentId');
  @override
  late final GeneratedColumn<String> appointmentId = GeneratedColumn<String>(
      'appointment_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES appointments (id)'));
  static const VerificationMeta _doctorIdMeta =
      const VerificationMeta('doctorId');
  @override
  late final GeneratedColumn<String> doctorId = GeneratedColumn<String>(
      'doctor_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES doctor_profiles (id)'));
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _diagnosisMeta =
      const VerificationMeta('diagnosis');
  @override
  late final GeneratedColumn<String> diagnosis = GeneratedColumn<String>(
      'diagnosis', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _prescriptionDateMeta =
      const VerificationMeta('prescriptionDate');
  @override
  late final GeneratedColumn<DateTime> prescriptionDate =
      GeneratedColumn<DateTime>('prescription_date', aliasedName, false,
          type: DriftSqlType.dateTime,
          requiredDuringInsert: false,
          defaultValue: currentDateAndTime);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        appointmentId,
        doctorId,
        patientId,
        diagnosis,
        notes,
        prescriptionDate,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prescriptions';
  @override
  VerificationContext validateIntegrity(Insertable<Prescription> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('appointment_id')) {
      context.handle(
          _appointmentIdMeta,
          appointmentId.isAcceptableOrUnknown(
              data['appointment_id']!, _appointmentIdMeta));
    } else if (isInserting) {
      context.missing(_appointmentIdMeta);
    }
    if (data.containsKey('doctor_id')) {
      context.handle(_doctorIdMeta,
          doctorId.isAcceptableOrUnknown(data['doctor_id']!, _doctorIdMeta));
    } else if (isInserting) {
      context.missing(_doctorIdMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('diagnosis')) {
      context.handle(_diagnosisMeta,
          diagnosis.isAcceptableOrUnknown(data['diagnosis']!, _diagnosisMeta));
    } else if (isInserting) {
      context.missing(_diagnosisMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('prescription_date')) {
      context.handle(
          _prescriptionDateMeta,
          prescriptionDate.isAcceptableOrUnknown(
              data['prescription_date']!, _prescriptionDateMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Prescription map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Prescription(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      appointmentId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}appointment_id'])!,
      doctorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doctor_id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      diagnosis: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}diagnosis'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      prescriptionDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}prescription_date'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $PrescriptionsTable createAlias(String alias) {
    return $PrescriptionsTable(attachedDatabase, alias);
  }
}

class Prescription extends DataClass implements Insertable<Prescription> {
  final String id;
  final String appointmentId;
  final String doctorId;
  final String patientId;
  final String diagnosis;
  final String? notes;
  final DateTime prescriptionDate;
  final DateTime createdAt;
  const Prescription(
      {required this.id,
      required this.appointmentId,
      required this.doctorId,
      required this.patientId,
      required this.diagnosis,
      this.notes,
      required this.prescriptionDate,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['appointment_id'] = Variable<String>(appointmentId);
    map['doctor_id'] = Variable<String>(doctorId);
    map['patient_id'] = Variable<String>(patientId);
    map['diagnosis'] = Variable<String>(diagnosis);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['prescription_date'] = Variable<DateTime>(prescriptionDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PrescriptionsCompanion toCompanion(bool nullToAbsent) {
    return PrescriptionsCompanion(
      id: Value(id),
      appointmentId: Value(appointmentId),
      doctorId: Value(doctorId),
      patientId: Value(patientId),
      diagnosis: Value(diagnosis),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      prescriptionDate: Value(prescriptionDate),
      createdAt: Value(createdAt),
    );
  }

  factory Prescription.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Prescription(
      id: serializer.fromJson<String>(json['id']),
      appointmentId: serializer.fromJson<String>(json['appointmentId']),
      doctorId: serializer.fromJson<String>(json['doctorId']),
      patientId: serializer.fromJson<String>(json['patientId']),
      diagnosis: serializer.fromJson<String>(json['diagnosis']),
      notes: serializer.fromJson<String?>(json['notes']),
      prescriptionDate: serializer.fromJson<DateTime>(json['prescriptionDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'appointmentId': serializer.toJson<String>(appointmentId),
      'doctorId': serializer.toJson<String>(doctorId),
      'patientId': serializer.toJson<String>(patientId),
      'diagnosis': serializer.toJson<String>(diagnosis),
      'notes': serializer.toJson<String?>(notes),
      'prescriptionDate': serializer.toJson<DateTime>(prescriptionDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Prescription copyWith(
          {String? id,
          String? appointmentId,
          String? doctorId,
          String? patientId,
          String? diagnosis,
          Value<String?> notes = const Value.absent(),
          DateTime? prescriptionDate,
          DateTime? createdAt}) =>
      Prescription(
        id: id ?? this.id,
        appointmentId: appointmentId ?? this.appointmentId,
        doctorId: doctorId ?? this.doctorId,
        patientId: patientId ?? this.patientId,
        diagnosis: diagnosis ?? this.diagnosis,
        notes: notes.present ? notes.value : this.notes,
        prescriptionDate: prescriptionDate ?? this.prescriptionDate,
        createdAt: createdAt ?? this.createdAt,
      );
  Prescription copyWithCompanion(PrescriptionsCompanion data) {
    return Prescription(
      id: data.id.present ? data.id.value : this.id,
      appointmentId: data.appointmentId.present
          ? data.appointmentId.value
          : this.appointmentId,
      doctorId: data.doctorId.present ? data.doctorId.value : this.doctorId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      diagnosis: data.diagnosis.present ? data.diagnosis.value : this.diagnosis,
      notes: data.notes.present ? data.notes.value : this.notes,
      prescriptionDate: data.prescriptionDate.present
          ? data.prescriptionDate.value
          : this.prescriptionDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Prescription(')
          ..write('id: $id, ')
          ..write('appointmentId: $appointmentId, ')
          ..write('doctorId: $doctorId, ')
          ..write('patientId: $patientId, ')
          ..write('diagnosis: $diagnosis, ')
          ..write('notes: $notes, ')
          ..write('prescriptionDate: $prescriptionDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, appointmentId, doctorId, patientId,
      diagnosis, notes, prescriptionDate, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Prescription &&
          other.id == this.id &&
          other.appointmentId == this.appointmentId &&
          other.doctorId == this.doctorId &&
          other.patientId == this.patientId &&
          other.diagnosis == this.diagnosis &&
          other.notes == this.notes &&
          other.prescriptionDate == this.prescriptionDate &&
          other.createdAt == this.createdAt);
}

class PrescriptionsCompanion extends UpdateCompanion<Prescription> {
  final Value<String> id;
  final Value<String> appointmentId;
  final Value<String> doctorId;
  final Value<String> patientId;
  final Value<String> diagnosis;
  final Value<String?> notes;
  final Value<DateTime> prescriptionDate;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PrescriptionsCompanion({
    this.id = const Value.absent(),
    this.appointmentId = const Value.absent(),
    this.doctorId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.diagnosis = const Value.absent(),
    this.notes = const Value.absent(),
    this.prescriptionDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrescriptionsCompanion.insert({
    required String id,
    required String appointmentId,
    required String doctorId,
    required String patientId,
    required String diagnosis,
    this.notes = const Value.absent(),
    this.prescriptionDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        appointmentId = Value(appointmentId),
        doctorId = Value(doctorId),
        patientId = Value(patientId),
        diagnosis = Value(diagnosis);
  static Insertable<Prescription> custom({
    Expression<String>? id,
    Expression<String>? appointmentId,
    Expression<String>? doctorId,
    Expression<String>? patientId,
    Expression<String>? diagnosis,
    Expression<String>? notes,
    Expression<DateTime>? prescriptionDate,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (appointmentId != null) 'appointment_id': appointmentId,
      if (doctorId != null) 'doctor_id': doctorId,
      if (patientId != null) 'patient_id': patientId,
      if (diagnosis != null) 'diagnosis': diagnosis,
      if (notes != null) 'notes': notes,
      if (prescriptionDate != null) 'prescription_date': prescriptionDate,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrescriptionsCompanion copyWith(
      {Value<String>? id,
      Value<String>? appointmentId,
      Value<String>? doctorId,
      Value<String>? patientId,
      Value<String>? diagnosis,
      Value<String?>? notes,
      Value<DateTime>? prescriptionDate,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return PrescriptionsCompanion(
      id: id ?? this.id,
      appointmentId: appointmentId ?? this.appointmentId,
      doctorId: doctorId ?? this.doctorId,
      patientId: patientId ?? this.patientId,
      diagnosis: diagnosis ?? this.diagnosis,
      notes: notes ?? this.notes,
      prescriptionDate: prescriptionDate ?? this.prescriptionDate,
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
    if (appointmentId.present) {
      map['appointment_id'] = Variable<String>(appointmentId.value);
    }
    if (doctorId.present) {
      map['doctor_id'] = Variable<String>(doctorId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (diagnosis.present) {
      map['diagnosis'] = Variable<String>(diagnosis.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (prescriptionDate.present) {
      map['prescription_date'] = Variable<DateTime>(prescriptionDate.value);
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
    return (StringBuffer('PrescriptionsCompanion(')
          ..write('id: $id, ')
          ..write('appointmentId: $appointmentId, ')
          ..write('doctorId: $doctorId, ')
          ..write('patientId: $patientId, ')
          ..write('diagnosis: $diagnosis, ')
          ..write('notes: $notes, ')
          ..write('prescriptionDate: $prescriptionDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrescriptionItemsTable extends PrescriptionItems
    with TableInfo<$PrescriptionItemsTable, PrescriptionItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrescriptionItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _prescriptionIdMeta =
      const VerificationMeta('prescriptionId');
  @override
  late final GeneratedColumn<String> prescriptionId = GeneratedColumn<String>(
      'prescription_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES prescriptions (id)'));
  static const VerificationMeta _medicineNameMeta =
      const VerificationMeta('medicineName');
  @override
  late final GeneratedColumn<String> medicineName = GeneratedColumn<String>(
      'medicine_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dosageMeta = const VerificationMeta('dosage');
  @override
  late final GeneratedColumn<String> dosage = GeneratedColumn<String>(
      'dosage', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _frequencyMeta =
      const VerificationMeta('frequency');
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
      'frequency', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _durationDaysMeta =
      const VerificationMeta('durationDays');
  @override
  late final GeneratedColumn<int> durationDays = GeneratedColumn<int>(
      'duration_days', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _instructionsMeta =
      const VerificationMeta('instructions');
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
      'instructions', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        prescriptionId,
        medicineName,
        dosage,
        frequency,
        durationDays,
        instructions
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prescription_items';
  @override
  VerificationContext validateIntegrity(Insertable<PrescriptionItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('prescription_id')) {
      context.handle(
          _prescriptionIdMeta,
          prescriptionId.isAcceptableOrUnknown(
              data['prescription_id']!, _prescriptionIdMeta));
    } else if (isInserting) {
      context.missing(_prescriptionIdMeta);
    }
    if (data.containsKey('medicine_name')) {
      context.handle(
          _medicineNameMeta,
          medicineName.isAcceptableOrUnknown(
              data['medicine_name']!, _medicineNameMeta));
    } else if (isInserting) {
      context.missing(_medicineNameMeta);
    }
    if (data.containsKey('dosage')) {
      context.handle(_dosageMeta,
          dosage.isAcceptableOrUnknown(data['dosage']!, _dosageMeta));
    } else if (isInserting) {
      context.missing(_dosageMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(_frequencyMeta,
          frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta));
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('duration_days')) {
      context.handle(
          _durationDaysMeta,
          durationDays.isAcceptableOrUnknown(
              data['duration_days']!, _durationDaysMeta));
    } else if (isInserting) {
      context.missing(_durationDaysMeta);
    }
    if (data.containsKey('instructions')) {
      context.handle(
          _instructionsMeta,
          instructions.isAcceptableOrUnknown(
              data['instructions']!, _instructionsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrescriptionItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrescriptionItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      prescriptionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}prescription_id'])!,
      medicineName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medicine_name'])!,
      dosage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}dosage'])!,
      frequency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}frequency'])!,
      durationDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_days'])!,
      instructions: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}instructions']),
    );
  }

  @override
  $PrescriptionItemsTable createAlias(String alias) {
    return $PrescriptionItemsTable(attachedDatabase, alias);
  }
}

class PrescriptionItem extends DataClass
    implements Insertable<PrescriptionItem> {
  final String id;
  final String prescriptionId;
  final String medicineName;
  final String dosage;
  final String frequency;
  final int durationDays;
  final String? instructions;
  const PrescriptionItem(
      {required this.id,
      required this.prescriptionId,
      required this.medicineName,
      required this.dosage,
      required this.frequency,
      required this.durationDays,
      this.instructions});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['prescription_id'] = Variable<String>(prescriptionId);
    map['medicine_name'] = Variable<String>(medicineName);
    map['dosage'] = Variable<String>(dosage);
    map['frequency'] = Variable<String>(frequency);
    map['duration_days'] = Variable<int>(durationDays);
    if (!nullToAbsent || instructions != null) {
      map['instructions'] = Variable<String>(instructions);
    }
    return map;
  }

  PrescriptionItemsCompanion toCompanion(bool nullToAbsent) {
    return PrescriptionItemsCompanion(
      id: Value(id),
      prescriptionId: Value(prescriptionId),
      medicineName: Value(medicineName),
      dosage: Value(dosage),
      frequency: Value(frequency),
      durationDays: Value(durationDays),
      instructions: instructions == null && nullToAbsent
          ? const Value.absent()
          : Value(instructions),
    );
  }

  factory PrescriptionItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrescriptionItem(
      id: serializer.fromJson<String>(json['id']),
      prescriptionId: serializer.fromJson<String>(json['prescriptionId']),
      medicineName: serializer.fromJson<String>(json['medicineName']),
      dosage: serializer.fromJson<String>(json['dosage']),
      frequency: serializer.fromJson<String>(json['frequency']),
      durationDays: serializer.fromJson<int>(json['durationDays']),
      instructions: serializer.fromJson<String?>(json['instructions']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'prescriptionId': serializer.toJson<String>(prescriptionId),
      'medicineName': serializer.toJson<String>(medicineName),
      'dosage': serializer.toJson<String>(dosage),
      'frequency': serializer.toJson<String>(frequency),
      'durationDays': serializer.toJson<int>(durationDays),
      'instructions': serializer.toJson<String?>(instructions),
    };
  }

  PrescriptionItem copyWith(
          {String? id,
          String? prescriptionId,
          String? medicineName,
          String? dosage,
          String? frequency,
          int? durationDays,
          Value<String?> instructions = const Value.absent()}) =>
      PrescriptionItem(
        id: id ?? this.id,
        prescriptionId: prescriptionId ?? this.prescriptionId,
        medicineName: medicineName ?? this.medicineName,
        dosage: dosage ?? this.dosage,
        frequency: frequency ?? this.frequency,
        durationDays: durationDays ?? this.durationDays,
        instructions:
            instructions.present ? instructions.value : this.instructions,
      );
  PrescriptionItem copyWithCompanion(PrescriptionItemsCompanion data) {
    return PrescriptionItem(
      id: data.id.present ? data.id.value : this.id,
      prescriptionId: data.prescriptionId.present
          ? data.prescriptionId.value
          : this.prescriptionId,
      medicineName: data.medicineName.present
          ? data.medicineName.value
          : this.medicineName,
      dosage: data.dosage.present ? data.dosage.value : this.dosage,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      durationDays: data.durationDays.present
          ? data.durationDays.value
          : this.durationDays,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrescriptionItem(')
          ..write('id: $id, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('medicineName: $medicineName, ')
          ..write('dosage: $dosage, ')
          ..write('frequency: $frequency, ')
          ..write('durationDays: $durationDays, ')
          ..write('instructions: $instructions')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, prescriptionId, medicineName, dosage,
      frequency, durationDays, instructions);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrescriptionItem &&
          other.id == this.id &&
          other.prescriptionId == this.prescriptionId &&
          other.medicineName == this.medicineName &&
          other.dosage == this.dosage &&
          other.frequency == this.frequency &&
          other.durationDays == this.durationDays &&
          other.instructions == this.instructions);
}

class PrescriptionItemsCompanion extends UpdateCompanion<PrescriptionItem> {
  final Value<String> id;
  final Value<String> prescriptionId;
  final Value<String> medicineName;
  final Value<String> dosage;
  final Value<String> frequency;
  final Value<int> durationDays;
  final Value<String?> instructions;
  final Value<int> rowid;
  const PrescriptionItemsCompanion({
    this.id = const Value.absent(),
    this.prescriptionId = const Value.absent(),
    this.medicineName = const Value.absent(),
    this.dosage = const Value.absent(),
    this.frequency = const Value.absent(),
    this.durationDays = const Value.absent(),
    this.instructions = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrescriptionItemsCompanion.insert({
    required String id,
    required String prescriptionId,
    required String medicineName,
    required String dosage,
    required String frequency,
    required int durationDays,
    this.instructions = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        prescriptionId = Value(prescriptionId),
        medicineName = Value(medicineName),
        dosage = Value(dosage),
        frequency = Value(frequency),
        durationDays = Value(durationDays);
  static Insertable<PrescriptionItem> custom({
    Expression<String>? id,
    Expression<String>? prescriptionId,
    Expression<String>? medicineName,
    Expression<String>? dosage,
    Expression<String>? frequency,
    Expression<int>? durationDays,
    Expression<String>? instructions,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (prescriptionId != null) 'prescription_id': prescriptionId,
      if (medicineName != null) 'medicine_name': medicineName,
      if (dosage != null) 'dosage': dosage,
      if (frequency != null) 'frequency': frequency,
      if (durationDays != null) 'duration_days': durationDays,
      if (instructions != null) 'instructions': instructions,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrescriptionItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? prescriptionId,
      Value<String>? medicineName,
      Value<String>? dosage,
      Value<String>? frequency,
      Value<int>? durationDays,
      Value<String?>? instructions,
      Value<int>? rowid}) {
    return PrescriptionItemsCompanion(
      id: id ?? this.id,
      prescriptionId: prescriptionId ?? this.prescriptionId,
      medicineName: medicineName ?? this.medicineName,
      dosage: dosage ?? this.dosage,
      frequency: frequency ?? this.frequency,
      durationDays: durationDays ?? this.durationDays,
      instructions: instructions ?? this.instructions,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (prescriptionId.present) {
      map['prescription_id'] = Variable<String>(prescriptionId.value);
    }
    if (medicineName.present) {
      map['medicine_name'] = Variable<String>(medicineName.value);
    }
    if (dosage.present) {
      map['dosage'] = Variable<String>(dosage.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (durationDays.present) {
      map['duration_days'] = Variable<int>(durationDays.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrescriptionItemsCompanion(')
          ..write('id: $id, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('medicineName: $medicineName, ')
          ..write('dosage: $dosage, ')
          ..write('frequency: $frequency, ')
          ..write('durationDays: $durationDays, ')
          ..write('instructions: $instructions, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicinesTable extends Medicines
    with TableInfo<$MedicinesTable, Medicine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
      'price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _stockMeta = const VerificationMeta('stock');
  @override
  late final GeneratedColumn<int> stock = GeneratedColumn<int>(
      'stock', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _imageUrlMeta =
      const VerificationMeta('imageUrl');
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
      'image_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, category, price, stock, description, imageUrl];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medicines';
  @override
  VerificationContext validateIntegrity(Insertable<Medicine> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('stock')) {
      context.handle(
          _stockMeta, stock.isAcceptableOrUnknown(data['stock']!, _stockMeta));
    } else if (isInserting) {
      context.missing(_stockMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(_imageUrlMeta,
          imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Medicine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Medicine(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      price: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}price'])!,
      stock: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}stock'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      imageUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_url']),
    );
  }

  @override
  $MedicinesTable createAlias(String alias) {
    return $MedicinesTable(attachedDatabase, alias);
  }
}

class Medicine extends DataClass implements Insertable<Medicine> {
  final String id;
  final String name;
  final String category;
  final double price;
  final int stock;
  final String description;
  final String? imageUrl;
  const Medicine(
      {required this.id,
      required this.name,
      required this.category,
      required this.price,
      required this.stock,
      required this.description,
      this.imageUrl});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['price'] = Variable<double>(price);
    map['stock'] = Variable<int>(stock);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    return map;
  }

  MedicinesCompanion toCompanion(bool nullToAbsent) {
    return MedicinesCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      price: Value(price),
      stock: Value(stock),
      description: Value(description),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
    );
  }

  factory Medicine.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Medicine(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      price: serializer.fromJson<double>(json['price']),
      stock: serializer.fromJson<int>(json['stock']),
      description: serializer.fromJson<String>(json['description']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'price': serializer.toJson<double>(price),
      'stock': serializer.toJson<int>(stock),
      'description': serializer.toJson<String>(description),
      'imageUrl': serializer.toJson<String?>(imageUrl),
    };
  }

  Medicine copyWith(
          {String? id,
          String? name,
          String? category,
          double? price,
          int? stock,
          String? description,
          Value<String?> imageUrl = const Value.absent()}) =>
      Medicine(
        id: id ?? this.id,
        name: name ?? this.name,
        category: category ?? this.category,
        price: price ?? this.price,
        stock: stock ?? this.stock,
        description: description ?? this.description,
        imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
      );
  Medicine copyWithCompanion(MedicinesCompanion data) {
    return Medicine(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      price: data.price.present ? data.price.value : this.price,
      stock: data.stock.present ? data.stock.value : this.stock,
      description:
          data.description.present ? data.description.value : this.description,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Medicine(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('price: $price, ')
          ..write('stock: $stock, ')
          ..write('description: $description, ')
          ..write('imageUrl: $imageUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, category, price, stock, description, imageUrl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Medicine &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.price == this.price &&
          other.stock == this.stock &&
          other.description == this.description &&
          other.imageUrl == this.imageUrl);
}

class MedicinesCompanion extends UpdateCompanion<Medicine> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> category;
  final Value<double> price;
  final Value<int> stock;
  final Value<String> description;
  final Value<String?> imageUrl;
  final Value<int> rowid;
  const MedicinesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.price = const Value.absent(),
    this.stock = const Value.absent(),
    this.description = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicinesCompanion.insert({
    required String id,
    required String name,
    required String category,
    required double price,
    required int stock,
    required String description,
    this.imageUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        category = Value(category),
        price = Value(price),
        stock = Value(stock),
        description = Value(description);
  static Insertable<Medicine> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<double>? price,
    Expression<int>? stock,
    Expression<String>? description,
    Expression<String>? imageUrl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (price != null) 'price': price,
      if (stock != null) 'stock': stock,
      if (description != null) 'description': description,
      if (imageUrl != null) 'image_url': imageUrl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicinesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? category,
      Value<double>? price,
      Value<int>? stock,
      Value<String>? description,
      Value<String?>? imageUrl,
      Value<int>? rowid}) {
    return MedicinesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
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
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (stock.present) {
      map['stock'] = Variable<int>(stock.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicinesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('price: $price, ')
          ..write('stock: $stock, ')
          ..write('description: $description, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PharmacyOrdersTable extends PharmacyOrders
    with TableInfo<$PharmacyOrdersTable, PharmacyOrder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PharmacyOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _totalAmountMeta =
      const VerificationMeta('totalAmount');
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
      'total_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _deliveryAddressMeta =
      const VerificationMeta('deliveryAddress');
  @override
  late final GeneratedColumn<String> deliveryAddress = GeneratedColumn<String>(
      'delivery_address', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _paymentStatusMeta =
      const VerificationMeta('paymentStatus');
  @override
  late final GeneratedColumn<String> paymentStatus = GeneratedColumn<String>(
      'payment_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('paid'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        patientId,
        totalAmount,
        deliveryAddress,
        status,
        paymentStatus,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pharmacy_orders';
  @override
  VerificationContext validateIntegrity(Insertable<PharmacyOrder> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
          _totalAmountMeta,
          totalAmount.isAcceptableOrUnknown(
              data['total_amount']!, _totalAmountMeta));
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('delivery_address')) {
      context.handle(
          _deliveryAddressMeta,
          deliveryAddress.isAcceptableOrUnknown(
              data['delivery_address']!, _deliveryAddressMeta));
    } else if (isInserting) {
      context.missing(_deliveryAddressMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('payment_status')) {
      context.handle(
          _paymentStatusMeta,
          paymentStatus.isAcceptableOrUnknown(
              data['payment_status']!, _paymentStatusMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PharmacyOrder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PharmacyOrder(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      totalAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_amount'])!,
      deliveryAddress: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}delivery_address'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      paymentStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $PharmacyOrdersTable createAlias(String alias) {
    return $PharmacyOrdersTable(attachedDatabase, alias);
  }
}

class PharmacyOrder extends DataClass implements Insertable<PharmacyOrder> {
  final String id;
  final String patientId;
  final double totalAmount;
  final String deliveryAddress;
  final String status;
  final String paymentStatus;
  final DateTime createdAt;
  const PharmacyOrder(
      {required this.id,
      required this.patientId,
      required this.totalAmount,
      required this.deliveryAddress,
      required this.status,
      required this.paymentStatus,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['total_amount'] = Variable<double>(totalAmount);
    map['delivery_address'] = Variable<String>(deliveryAddress);
    map['status'] = Variable<String>(status);
    map['payment_status'] = Variable<String>(paymentStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PharmacyOrdersCompanion toCompanion(bool nullToAbsent) {
    return PharmacyOrdersCompanion(
      id: Value(id),
      patientId: Value(patientId),
      totalAmount: Value(totalAmount),
      deliveryAddress: Value(deliveryAddress),
      status: Value(status),
      paymentStatus: Value(paymentStatus),
      createdAt: Value(createdAt),
    );
  }

  factory PharmacyOrder.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PharmacyOrder(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      deliveryAddress: serializer.fromJson<String>(json['deliveryAddress']),
      status: serializer.fromJson<String>(json['status']),
      paymentStatus: serializer.fromJson<String>(json['paymentStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'deliveryAddress': serializer.toJson<String>(deliveryAddress),
      'status': serializer.toJson<String>(status),
      'paymentStatus': serializer.toJson<String>(paymentStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PharmacyOrder copyWith(
          {String? id,
          String? patientId,
          double? totalAmount,
          String? deliveryAddress,
          String? status,
          String? paymentStatus,
          DateTime? createdAt}) =>
      PharmacyOrder(
        id: id ?? this.id,
        patientId: patientId ?? this.patientId,
        totalAmount: totalAmount ?? this.totalAmount,
        deliveryAddress: deliveryAddress ?? this.deliveryAddress,
        status: status ?? this.status,
        paymentStatus: paymentStatus ?? this.paymentStatus,
        createdAt: createdAt ?? this.createdAt,
      );
  PharmacyOrder copyWithCompanion(PharmacyOrdersCompanion data) {
    return PharmacyOrder(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      totalAmount:
          data.totalAmount.present ? data.totalAmount.value : this.totalAmount,
      deliveryAddress: data.deliveryAddress.present
          ? data.deliveryAddress.value
          : this.deliveryAddress,
      status: data.status.present ? data.status.value : this.status,
      paymentStatus: data.paymentStatus.present
          ? data.paymentStatus.value
          : this.paymentStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PharmacyOrder(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('deliveryAddress: $deliveryAddress, ')
          ..write('status: $status, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, patientId, totalAmount, deliveryAddress,
      status, paymentStatus, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PharmacyOrder &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.totalAmount == this.totalAmount &&
          other.deliveryAddress == this.deliveryAddress &&
          other.status == this.status &&
          other.paymentStatus == this.paymentStatus &&
          other.createdAt == this.createdAt);
}

class PharmacyOrdersCompanion extends UpdateCompanion<PharmacyOrder> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<double> totalAmount;
  final Value<String> deliveryAddress;
  final Value<String> status;
  final Value<String> paymentStatus;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PharmacyOrdersCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.deliveryAddress = const Value.absent(),
    this.status = const Value.absent(),
    this.paymentStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PharmacyOrdersCompanion.insert({
    required String id,
    required String patientId,
    required double totalAmount,
    required String deliveryAddress,
    required String status,
    this.paymentStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        patientId = Value(patientId),
        totalAmount = Value(totalAmount),
        deliveryAddress = Value(deliveryAddress),
        status = Value(status);
  static Insertable<PharmacyOrder> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<double>? totalAmount,
    Expression<String>? deliveryAddress,
    Expression<String>? status,
    Expression<String>? paymentStatus,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (deliveryAddress != null) 'delivery_address': deliveryAddress,
      if (status != null) 'status': status,
      if (paymentStatus != null) 'payment_status': paymentStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PharmacyOrdersCompanion copyWith(
      {Value<String>? id,
      Value<String>? patientId,
      Value<double>? totalAmount,
      Value<String>? deliveryAddress,
      Value<String>? status,
      Value<String>? paymentStatus,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return PharmacyOrdersCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      totalAmount: totalAmount ?? this.totalAmount,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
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
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (deliveryAddress.present) {
      map['delivery_address'] = Variable<String>(deliveryAddress.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (paymentStatus.present) {
      map['payment_status'] = Variable<String>(paymentStatus.value);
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
    return (StringBuffer('PharmacyOrdersCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('deliveryAddress: $deliveryAddress, ')
          ..write('status: $status, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PharmacyOrderItemsTable extends PharmacyOrderItems
    with TableInfo<$PharmacyOrderItemsTable, PharmacyOrderItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PharmacyOrderItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _orderIdMeta =
      const VerificationMeta('orderId');
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
      'order_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES pharmacy_orders (id)'));
  static const VerificationMeta _medicineIdMeta =
      const VerificationMeta('medicineId');
  @override
  late final GeneratedColumn<String> medicineId = GeneratedColumn<String>(
      'medicine_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES medicines (id)'));
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
      'quantity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _unitPriceMeta =
      const VerificationMeta('unitPrice');
  @override
  late final GeneratedColumn<double> unitPrice = GeneratedColumn<double>(
      'unit_price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, orderId, medicineId, quantity, unitPrice];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pharmacy_order_items';
  @override
  VerificationContext validateIntegrity(Insertable<PharmacyOrderItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('order_id')) {
      context.handle(_orderIdMeta,
          orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta));
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('medicine_id')) {
      context.handle(
          _medicineIdMeta,
          medicineId.isAcceptableOrUnknown(
              data['medicine_id']!, _medicineIdMeta));
    } else if (isInserting) {
      context.missing(_medicineIdMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit_price')) {
      context.handle(_unitPriceMeta,
          unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta));
    } else if (isInserting) {
      context.missing(_unitPriceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PharmacyOrderItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PharmacyOrderItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      orderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}order_id'])!,
      medicineId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medicine_id'])!,
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantity'])!,
      unitPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}unit_price'])!,
    );
  }

  @override
  $PharmacyOrderItemsTable createAlias(String alias) {
    return $PharmacyOrderItemsTable(attachedDatabase, alias);
  }
}

class PharmacyOrderItem extends DataClass
    implements Insertable<PharmacyOrderItem> {
  final String id;
  final String orderId;
  final String medicineId;
  final int quantity;
  final double unitPrice;
  const PharmacyOrderItem(
      {required this.id,
      required this.orderId,
      required this.medicineId,
      required this.quantity,
      required this.unitPrice});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['order_id'] = Variable<String>(orderId);
    map['medicine_id'] = Variable<String>(medicineId);
    map['quantity'] = Variable<int>(quantity);
    map['unit_price'] = Variable<double>(unitPrice);
    return map;
  }

  PharmacyOrderItemsCompanion toCompanion(bool nullToAbsent) {
    return PharmacyOrderItemsCompanion(
      id: Value(id),
      orderId: Value(orderId),
      medicineId: Value(medicineId),
      quantity: Value(quantity),
      unitPrice: Value(unitPrice),
    );
  }

  factory PharmacyOrderItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PharmacyOrderItem(
      id: serializer.fromJson<String>(json['id']),
      orderId: serializer.fromJson<String>(json['orderId']),
      medicineId: serializer.fromJson<String>(json['medicineId']),
      quantity: serializer.fromJson<int>(json['quantity']),
      unitPrice: serializer.fromJson<double>(json['unitPrice']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orderId': serializer.toJson<String>(orderId),
      'medicineId': serializer.toJson<String>(medicineId),
      'quantity': serializer.toJson<int>(quantity),
      'unitPrice': serializer.toJson<double>(unitPrice),
    };
  }

  PharmacyOrderItem copyWith(
          {String? id,
          String? orderId,
          String? medicineId,
          int? quantity,
          double? unitPrice}) =>
      PharmacyOrderItem(
        id: id ?? this.id,
        orderId: orderId ?? this.orderId,
        medicineId: medicineId ?? this.medicineId,
        quantity: quantity ?? this.quantity,
        unitPrice: unitPrice ?? this.unitPrice,
      );
  PharmacyOrderItem copyWithCompanion(PharmacyOrderItemsCompanion data) {
    return PharmacyOrderItem(
      id: data.id.present ? data.id.value : this.id,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      medicineId:
          data.medicineId.present ? data.medicineId.value : this.medicineId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unitPrice: data.unitPrice.present ? data.unitPrice.value : this.unitPrice,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PharmacyOrderItem(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('medicineId: $medicineId, ')
          ..write('quantity: $quantity, ')
          ..write('unitPrice: $unitPrice')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, orderId, medicineId, quantity, unitPrice);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PharmacyOrderItem &&
          other.id == this.id &&
          other.orderId == this.orderId &&
          other.medicineId == this.medicineId &&
          other.quantity == this.quantity &&
          other.unitPrice == this.unitPrice);
}

class PharmacyOrderItemsCompanion extends UpdateCompanion<PharmacyOrderItem> {
  final Value<String> id;
  final Value<String> orderId;
  final Value<String> medicineId;
  final Value<int> quantity;
  final Value<double> unitPrice;
  final Value<int> rowid;
  const PharmacyOrderItemsCompanion({
    this.id = const Value.absent(),
    this.orderId = const Value.absent(),
    this.medicineId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PharmacyOrderItemsCompanion.insert({
    required String id,
    required String orderId,
    required String medicineId,
    required int quantity,
    required double unitPrice,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        orderId = Value(orderId),
        medicineId = Value(medicineId),
        quantity = Value(quantity),
        unitPrice = Value(unitPrice);
  static Insertable<PharmacyOrderItem> custom({
    Expression<String>? id,
    Expression<String>? orderId,
    Expression<String>? medicineId,
    Expression<int>? quantity,
    Expression<double>? unitPrice,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderId != null) 'order_id': orderId,
      if (medicineId != null) 'medicine_id': medicineId,
      if (quantity != null) 'quantity': quantity,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PharmacyOrderItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? orderId,
      Value<String>? medicineId,
      Value<int>? quantity,
      Value<double>? unitPrice,
      Value<int>? rowid}) {
    return PharmacyOrderItemsCompanion(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      medicineId: medicineId ?? this.medicineId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (medicineId.present) {
      map['medicine_id'] = Variable<String>(medicineId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<double>(unitPrice.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PharmacyOrderItemsCompanion(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('medicineId: $medicineId, ')
          ..write('quantity: $quantity, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeliveriesTable extends Deliveries
    with TableInfo<$DeliveriesTable, Delivery> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeliveriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _orderIdMeta =
      const VerificationMeta('orderId');
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
      'order_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES pharmacy_orders (id)'));
  static const VerificationMeta _deliveryPartnerIdMeta =
      const VerificationMeta('deliveryPartnerId');
  @override
  late final GeneratedColumn<String> deliveryPartnerId =
      GeneratedColumn<String>('delivery_partner_id', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'REFERENCES delivery_partner_profiles (id)'));
  static const VerificationMeta _pickupAddressMeta =
      const VerificationMeta('pickupAddress');
  @override
  late final GeneratedColumn<String> pickupAddress = GeneratedColumn<String>(
      'pickup_address', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _deliveryAddressMeta =
      const VerificationMeta('deliveryAddress');
  @override
  late final GeneratedColumn<String> deliveryAddress = GeneratedColumn<String>(
      'delivery_address', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _assignedAtMeta =
      const VerificationMeta('assignedAt');
  @override
  late final GeneratedColumn<DateTime> assignedAt = GeneratedColumn<DateTime>(
      'assigned_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _deliveredAtMeta =
      const VerificationMeta('deliveredAt');
  @override
  late final GeneratedColumn<DateTime> deliveredAt = GeneratedColumn<DateTime>(
      'delivered_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        orderId,
        deliveryPartnerId,
        pickupAddress,
        deliveryAddress,
        status,
        assignedAt,
        deliveredAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deliveries';
  @override
  VerificationContext validateIntegrity(Insertable<Delivery> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('order_id')) {
      context.handle(_orderIdMeta,
          orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta));
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('delivery_partner_id')) {
      context.handle(
          _deliveryPartnerIdMeta,
          deliveryPartnerId.isAcceptableOrUnknown(
              data['delivery_partner_id']!, _deliveryPartnerIdMeta));
    }
    if (data.containsKey('pickup_address')) {
      context.handle(
          _pickupAddressMeta,
          pickupAddress.isAcceptableOrUnknown(
              data['pickup_address']!, _pickupAddressMeta));
    } else if (isInserting) {
      context.missing(_pickupAddressMeta);
    }
    if (data.containsKey('delivery_address')) {
      context.handle(
          _deliveryAddressMeta,
          deliveryAddress.isAcceptableOrUnknown(
              data['delivery_address']!, _deliveryAddressMeta));
    } else if (isInserting) {
      context.missing(_deliveryAddressMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('assigned_at')) {
      context.handle(
          _assignedAtMeta,
          assignedAt.isAcceptableOrUnknown(
              data['assigned_at']!, _assignedAtMeta));
    }
    if (data.containsKey('delivered_at')) {
      context.handle(
          _deliveredAtMeta,
          deliveredAt.isAcceptableOrUnknown(
              data['delivered_at']!, _deliveredAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Delivery map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Delivery(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      orderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}order_id'])!,
      deliveryPartnerId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}delivery_partner_id']),
      pickupAddress: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pickup_address'])!,
      deliveryAddress: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}delivery_address'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      assignedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}assigned_at']),
      deliveredAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}delivered_at']),
    );
  }

  @override
  $DeliveriesTable createAlias(String alias) {
    return $DeliveriesTable(attachedDatabase, alias);
  }
}

class Delivery extends DataClass implements Insertable<Delivery> {
  final String id;
  final String orderId;
  final String? deliveryPartnerId;
  final String pickupAddress;
  final String deliveryAddress;
  final String status;
  final DateTime? assignedAt;
  final DateTime? deliveredAt;
  const Delivery(
      {required this.id,
      required this.orderId,
      this.deliveryPartnerId,
      required this.pickupAddress,
      required this.deliveryAddress,
      required this.status,
      this.assignedAt,
      this.deliveredAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['order_id'] = Variable<String>(orderId);
    if (!nullToAbsent || deliveryPartnerId != null) {
      map['delivery_partner_id'] = Variable<String>(deliveryPartnerId);
    }
    map['pickup_address'] = Variable<String>(pickupAddress);
    map['delivery_address'] = Variable<String>(deliveryAddress);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || assignedAt != null) {
      map['assigned_at'] = Variable<DateTime>(assignedAt);
    }
    if (!nullToAbsent || deliveredAt != null) {
      map['delivered_at'] = Variable<DateTime>(deliveredAt);
    }
    return map;
  }

  DeliveriesCompanion toCompanion(bool nullToAbsent) {
    return DeliveriesCompanion(
      id: Value(id),
      orderId: Value(orderId),
      deliveryPartnerId: deliveryPartnerId == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryPartnerId),
      pickupAddress: Value(pickupAddress),
      deliveryAddress: Value(deliveryAddress),
      status: Value(status),
      assignedAt: assignedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(assignedAt),
      deliveredAt: deliveredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveredAt),
    );
  }

  factory Delivery.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Delivery(
      id: serializer.fromJson<String>(json['id']),
      orderId: serializer.fromJson<String>(json['orderId']),
      deliveryPartnerId:
          serializer.fromJson<String?>(json['deliveryPartnerId']),
      pickupAddress: serializer.fromJson<String>(json['pickupAddress']),
      deliveryAddress: serializer.fromJson<String>(json['deliveryAddress']),
      status: serializer.fromJson<String>(json['status']),
      assignedAt: serializer.fromJson<DateTime?>(json['assignedAt']),
      deliveredAt: serializer.fromJson<DateTime?>(json['deliveredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orderId': serializer.toJson<String>(orderId),
      'deliveryPartnerId': serializer.toJson<String?>(deliveryPartnerId),
      'pickupAddress': serializer.toJson<String>(pickupAddress),
      'deliveryAddress': serializer.toJson<String>(deliveryAddress),
      'status': serializer.toJson<String>(status),
      'assignedAt': serializer.toJson<DateTime?>(assignedAt),
      'deliveredAt': serializer.toJson<DateTime?>(deliveredAt),
    };
  }

  Delivery copyWith(
          {String? id,
          String? orderId,
          Value<String?> deliveryPartnerId = const Value.absent(),
          String? pickupAddress,
          String? deliveryAddress,
          String? status,
          Value<DateTime?> assignedAt = const Value.absent(),
          Value<DateTime?> deliveredAt = const Value.absent()}) =>
      Delivery(
        id: id ?? this.id,
        orderId: orderId ?? this.orderId,
        deliveryPartnerId: deliveryPartnerId.present
            ? deliveryPartnerId.value
            : this.deliveryPartnerId,
        pickupAddress: pickupAddress ?? this.pickupAddress,
        deliveryAddress: deliveryAddress ?? this.deliveryAddress,
        status: status ?? this.status,
        assignedAt: assignedAt.present ? assignedAt.value : this.assignedAt,
        deliveredAt: deliveredAt.present ? deliveredAt.value : this.deliveredAt,
      );
  Delivery copyWithCompanion(DeliveriesCompanion data) {
    return Delivery(
      id: data.id.present ? data.id.value : this.id,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      deliveryPartnerId: data.deliveryPartnerId.present
          ? data.deliveryPartnerId.value
          : this.deliveryPartnerId,
      pickupAddress: data.pickupAddress.present
          ? data.pickupAddress.value
          : this.pickupAddress,
      deliveryAddress: data.deliveryAddress.present
          ? data.deliveryAddress.value
          : this.deliveryAddress,
      status: data.status.present ? data.status.value : this.status,
      assignedAt:
          data.assignedAt.present ? data.assignedAt.value : this.assignedAt,
      deliveredAt:
          data.deliveredAt.present ? data.deliveredAt.value : this.deliveredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Delivery(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('deliveryPartnerId: $deliveryPartnerId, ')
          ..write('pickupAddress: $pickupAddress, ')
          ..write('deliveryAddress: $deliveryAddress, ')
          ..write('status: $status, ')
          ..write('assignedAt: $assignedAt, ')
          ..write('deliveredAt: $deliveredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, orderId, deliveryPartnerId, pickupAddress,
      deliveryAddress, status, assignedAt, deliveredAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Delivery &&
          other.id == this.id &&
          other.orderId == this.orderId &&
          other.deliveryPartnerId == this.deliveryPartnerId &&
          other.pickupAddress == this.pickupAddress &&
          other.deliveryAddress == this.deliveryAddress &&
          other.status == this.status &&
          other.assignedAt == this.assignedAt &&
          other.deliveredAt == this.deliveredAt);
}

class DeliveriesCompanion extends UpdateCompanion<Delivery> {
  final Value<String> id;
  final Value<String> orderId;
  final Value<String?> deliveryPartnerId;
  final Value<String> pickupAddress;
  final Value<String> deliveryAddress;
  final Value<String> status;
  final Value<DateTime?> assignedAt;
  final Value<DateTime?> deliveredAt;
  final Value<int> rowid;
  const DeliveriesCompanion({
    this.id = const Value.absent(),
    this.orderId = const Value.absent(),
    this.deliveryPartnerId = const Value.absent(),
    this.pickupAddress = const Value.absent(),
    this.deliveryAddress = const Value.absent(),
    this.status = const Value.absent(),
    this.assignedAt = const Value.absent(),
    this.deliveredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeliveriesCompanion.insert({
    required String id,
    required String orderId,
    this.deliveryPartnerId = const Value.absent(),
    required String pickupAddress,
    required String deliveryAddress,
    required String status,
    this.assignedAt = const Value.absent(),
    this.deliveredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        orderId = Value(orderId),
        pickupAddress = Value(pickupAddress),
        deliveryAddress = Value(deliveryAddress),
        status = Value(status);
  static Insertable<Delivery> custom({
    Expression<String>? id,
    Expression<String>? orderId,
    Expression<String>? deliveryPartnerId,
    Expression<String>? pickupAddress,
    Expression<String>? deliveryAddress,
    Expression<String>? status,
    Expression<DateTime>? assignedAt,
    Expression<DateTime>? deliveredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderId != null) 'order_id': orderId,
      if (deliveryPartnerId != null) 'delivery_partner_id': deliveryPartnerId,
      if (pickupAddress != null) 'pickup_address': pickupAddress,
      if (deliveryAddress != null) 'delivery_address': deliveryAddress,
      if (status != null) 'status': status,
      if (assignedAt != null) 'assigned_at': assignedAt,
      if (deliveredAt != null) 'delivered_at': deliveredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeliveriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? orderId,
      Value<String?>? deliveryPartnerId,
      Value<String>? pickupAddress,
      Value<String>? deliveryAddress,
      Value<String>? status,
      Value<DateTime?>? assignedAt,
      Value<DateTime?>? deliveredAt,
      Value<int>? rowid}) {
    return DeliveriesCompanion(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      deliveryPartnerId: deliveryPartnerId ?? this.deliveryPartnerId,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      status: status ?? this.status,
      assignedAt: assignedAt ?? this.assignedAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (deliveryPartnerId.present) {
      map['delivery_partner_id'] = Variable<String>(deliveryPartnerId.value);
    }
    if (pickupAddress.present) {
      map['pickup_address'] = Variable<String>(pickupAddress.value);
    }
    if (deliveryAddress.present) {
      map['delivery_address'] = Variable<String>(deliveryAddress.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (assignedAt.present) {
      map['assigned_at'] = Variable<DateTime>(assignedAt.value);
    }
    if (deliveredAt.present) {
      map['delivered_at'] = Variable<DateTime>(deliveredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeliveriesCompanion(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('deliveryPartnerId: $deliveryPartnerId, ')
          ..write('pickupAddress: $pickupAddress, ')
          ..write('deliveryAddress: $deliveryAddress, ')
          ..write('status: $status, ')
          ..write('assignedAt: $assignedAt, ')
          ..write('deliveredAt: $deliveredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeliveryStatusLogsTable extends DeliveryStatusLogs
    with TableInfo<$DeliveryStatusLogsTable, DeliveryStatusLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeliveryStatusLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _deliveryIdMeta =
      const VerificationMeta('deliveryId');
  @override
  late final GeneratedColumn<String> deliveryId = GeneratedColumn<String>(
      'delivery_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES deliveries (id)'));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
      'lat', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
      'lng', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, deliveryId, status, timestamp, lat, lng, note];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'delivery_status_logs';
  @override
  VerificationContext validateIntegrity(Insertable<DeliveryStatusLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('delivery_id')) {
      context.handle(
          _deliveryIdMeta,
          deliveryId.isAcceptableOrUnknown(
              data['delivery_id']!, _deliveryIdMeta));
    } else if (isInserting) {
      context.missing(_deliveryIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    }
    if (data.containsKey('lat')) {
      context.handle(
          _latMeta, lat.isAcceptableOrUnknown(data['lat']!, _latMeta));
    }
    if (data.containsKey('lng')) {
      context.handle(
          _lngMeta, lng.isAcceptableOrUnknown(data['lng']!, _lngMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeliveryStatusLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeliveryStatusLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      deliveryId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}delivery_id'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
      lat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}lat']),
      lng: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}lng']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
    );
  }

  @override
  $DeliveryStatusLogsTable createAlias(String alias) {
    return $DeliveryStatusLogsTable(attachedDatabase, alias);
  }
}

class DeliveryStatusLog extends DataClass
    implements Insertable<DeliveryStatusLog> {
  final String id;
  final String deliveryId;
  final String status;
  final DateTime timestamp;
  final double? lat;
  final double? lng;
  final String? note;
  const DeliveryStatusLog(
      {required this.id,
      required this.deliveryId,
      required this.status,
      required this.timestamp,
      this.lat,
      this.lng,
      this.note});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['delivery_id'] = Variable<String>(deliveryId);
    map['status'] = Variable<String>(status);
    map['timestamp'] = Variable<DateTime>(timestamp);
    if (!nullToAbsent || lat != null) {
      map['lat'] = Variable<double>(lat);
    }
    if (!nullToAbsent || lng != null) {
      map['lng'] = Variable<double>(lng);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  DeliveryStatusLogsCompanion toCompanion(bool nullToAbsent) {
    return DeliveryStatusLogsCompanion(
      id: Value(id),
      deliveryId: Value(deliveryId),
      status: Value(status),
      timestamp: Value(timestamp),
      lat: lat == null && nullToAbsent ? const Value.absent() : Value(lat),
      lng: lng == null && nullToAbsent ? const Value.absent() : Value(lng),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory DeliveryStatusLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeliveryStatusLog(
      id: serializer.fromJson<String>(json['id']),
      deliveryId: serializer.fromJson<String>(json['deliveryId']),
      status: serializer.fromJson<String>(json['status']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      lat: serializer.fromJson<double?>(json['lat']),
      lng: serializer.fromJson<double?>(json['lng']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deliveryId': serializer.toJson<String>(deliveryId),
      'status': serializer.toJson<String>(status),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'lat': serializer.toJson<double?>(lat),
      'lng': serializer.toJson<double?>(lng),
      'note': serializer.toJson<String?>(note),
    };
  }

  DeliveryStatusLog copyWith(
          {String? id,
          String? deliveryId,
          String? status,
          DateTime? timestamp,
          Value<double?> lat = const Value.absent(),
          Value<double?> lng = const Value.absent(),
          Value<String?> note = const Value.absent()}) =>
      DeliveryStatusLog(
        id: id ?? this.id,
        deliveryId: deliveryId ?? this.deliveryId,
        status: status ?? this.status,
        timestamp: timestamp ?? this.timestamp,
        lat: lat.present ? lat.value : this.lat,
        lng: lng.present ? lng.value : this.lng,
        note: note.present ? note.value : this.note,
      );
  DeliveryStatusLog copyWithCompanion(DeliveryStatusLogsCompanion data) {
    return DeliveryStatusLog(
      id: data.id.present ? data.id.value : this.id,
      deliveryId:
          data.deliveryId.present ? data.deliveryId.value : this.deliveryId,
      status: data.status.present ? data.status.value : this.status,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryStatusLog(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('status: $status, ')
          ..write('timestamp: $timestamp, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, deliveryId, status, timestamp, lat, lng, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeliveryStatusLog &&
          other.id == this.id &&
          other.deliveryId == this.deliveryId &&
          other.status == this.status &&
          other.timestamp == this.timestamp &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.note == this.note);
}

class DeliveryStatusLogsCompanion extends UpdateCompanion<DeliveryStatusLog> {
  final Value<String> id;
  final Value<String> deliveryId;
  final Value<String> status;
  final Value<DateTime> timestamp;
  final Value<double?> lat;
  final Value<double?> lng;
  final Value<String?> note;
  final Value<int> rowid;
  const DeliveryStatusLogsCompanion({
    this.id = const Value.absent(),
    this.deliveryId = const Value.absent(),
    this.status = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeliveryStatusLogsCompanion.insert({
    required String id,
    required String deliveryId,
    required String status,
    this.timestamp = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        deliveryId = Value(deliveryId),
        status = Value(status);
  static Insertable<DeliveryStatusLog> custom({
    Expression<String>? id,
    Expression<String>? deliveryId,
    Expression<String>? status,
    Expression<DateTime>? timestamp,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deliveryId != null) 'delivery_id': deliveryId,
      if (status != null) 'status': status,
      if (timestamp != null) 'timestamp': timestamp,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeliveryStatusLogsCompanion copyWith(
      {Value<String>? id,
      Value<String>? deliveryId,
      Value<String>? status,
      Value<DateTime>? timestamp,
      Value<double?>? lat,
      Value<double?>? lng,
      Value<String?>? note,
      Value<int>? rowid}) {
    return DeliveryStatusLogsCompanion(
      id: id ?? this.id,
      deliveryId: deliveryId ?? this.deliveryId,
      status: status ?? this.status,
      timestamp: timestamp ?? this.timestamp,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (deliveryId.present) {
      map['delivery_id'] = Variable<String>(deliveryId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryStatusLogsCompanion(')
          ..write('id: $id, ')
          ..write('deliveryId: $deliveryId, ')
          ..write('status: $status, ')
          ..write('timestamp: $timestamp, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LabsTable extends Labs with TableInfo<$LabsTable, Lab> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LabsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contactNumberMeta =
      const VerificationMeta('contactNumber');
  @override
  late final GeneratedColumn<String> contactNumber = GeneratedColumn<String>(
      'contact_number', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
      'rating', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(4.5));
  static const VerificationMeta _isAvailableMeta =
      const VerificationMeta('isAvailable');
  @override
  late final GeneratedColumn<bool> isAvailable = GeneratedColumn<bool>(
      'is_available', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_available" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, address, contactNumber, rating, isAvailable];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'labs';
  @override
  VerificationContext validateIntegrity(Insertable<Lab> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('contact_number')) {
      context.handle(
          _contactNumberMeta,
          contactNumber.isAcceptableOrUnknown(
              data['contact_number']!, _contactNumberMeta));
    } else if (isInserting) {
      context.missing(_contactNumberMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(_ratingMeta,
          rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta));
    }
    if (data.containsKey('is_available')) {
      context.handle(
          _isAvailableMeta,
          isAvailable.isAcceptableOrUnknown(
              data['is_available']!, _isAvailableMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Lab map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Lab(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address'])!,
      contactNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contact_number'])!,
      rating: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rating'])!,
      isAvailable: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_available'])!,
    );
  }

  @override
  $LabsTable createAlias(String alias) {
    return $LabsTable(attachedDatabase, alias);
  }
}

class Lab extends DataClass implements Insertable<Lab> {
  final String id;
  final String name;
  final String address;
  final String contactNumber;
  final double rating;
  final bool isAvailable;
  const Lab(
      {required this.id,
      required this.name,
      required this.address,
      required this.contactNumber,
      required this.rating,
      required this.isAvailable});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['address'] = Variable<String>(address);
    map['contact_number'] = Variable<String>(contactNumber);
    map['rating'] = Variable<double>(rating);
    map['is_available'] = Variable<bool>(isAvailable);
    return map;
  }

  LabsCompanion toCompanion(bool nullToAbsent) {
    return LabsCompanion(
      id: Value(id),
      name: Value(name),
      address: Value(address),
      contactNumber: Value(contactNumber),
      rating: Value(rating),
      isAvailable: Value(isAvailable),
    );
  }

  factory Lab.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Lab(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String>(json['address']),
      contactNumber: serializer.fromJson<String>(json['contactNumber']),
      rating: serializer.fromJson<double>(json['rating']),
      isAvailable: serializer.fromJson<bool>(json['isAvailable']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String>(address),
      'contactNumber': serializer.toJson<String>(contactNumber),
      'rating': serializer.toJson<double>(rating),
      'isAvailable': serializer.toJson<bool>(isAvailable),
    };
  }

  Lab copyWith(
          {String? id,
          String? name,
          String? address,
          String? contactNumber,
          double? rating,
          bool? isAvailable}) =>
      Lab(
        id: id ?? this.id,
        name: name ?? this.name,
        address: address ?? this.address,
        contactNumber: contactNumber ?? this.contactNumber,
        rating: rating ?? this.rating,
        isAvailable: isAvailable ?? this.isAvailable,
      );
  Lab copyWithCompanion(LabsCompanion data) {
    return Lab(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      contactNumber: data.contactNumber.present
          ? data.contactNumber.value
          : this.contactNumber,
      rating: data.rating.present ? data.rating.value : this.rating,
      isAvailable:
          data.isAvailable.present ? data.isAvailable.value : this.isAvailable,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Lab(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('contactNumber: $contactNumber, ')
          ..write('rating: $rating, ')
          ..write('isAvailable: $isAvailable')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, address, contactNumber, rating, isAvailable);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Lab &&
          other.id == this.id &&
          other.name == this.name &&
          other.address == this.address &&
          other.contactNumber == this.contactNumber &&
          other.rating == this.rating &&
          other.isAvailable == this.isAvailable);
}

class LabsCompanion extends UpdateCompanion<Lab> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> address;
  final Value<String> contactNumber;
  final Value<double> rating;
  final Value<bool> isAvailable;
  final Value<int> rowid;
  const LabsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.contactNumber = const Value.absent(),
    this.rating = const Value.absent(),
    this.isAvailable = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LabsCompanion.insert({
    required String id,
    required String name,
    required String address,
    required String contactNumber,
    this.rating = const Value.absent(),
    this.isAvailable = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        address = Value(address),
        contactNumber = Value(contactNumber);
  static Insertable<Lab> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? contactNumber,
    Expression<double>? rating,
    Expression<bool>? isAvailable,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (contactNumber != null) 'contact_number': contactNumber,
      if (rating != null) 'rating': rating,
      if (isAvailable != null) 'is_available': isAvailable,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LabsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? address,
      Value<String>? contactNumber,
      Value<double>? rating,
      Value<bool>? isAvailable,
      Value<int>? rowid}) {
    return LabsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      contactNumber: contactNumber ?? this.contactNumber,
      rating: rating ?? this.rating,
      isAvailable: isAvailable ?? this.isAvailable,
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
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (contactNumber.present) {
      map['contact_number'] = Variable<String>(contactNumber.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (isAvailable.present) {
      map['is_available'] = Variable<bool>(isAvailable.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LabsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('contactNumber: $contactNumber, ')
          ..write('rating: $rating, ')
          ..write('isAvailable: $isAvailable, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LabTestsTable extends LabTests with TableInfo<$LabTestsTable, LabTest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LabTestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _labIdMeta = const VerificationMeta('labId');
  @override
  late final GeneratedColumn<String> labId = GeneratedColumn<String>(
      'lab_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES labs (id)'));
  static const VerificationMeta _testNameMeta =
      const VerificationMeta('testName');
  @override
  late final GeneratedColumn<String> testName = GeneratedColumn<String>(
      'test_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
      'price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _turnaroundHoursMeta =
      const VerificationMeta('turnaroundHours');
  @override
  late final GeneratedColumn<int> turnaroundHours = GeneratedColumn<int>(
      'turnaround_hours', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, labId, testName, category, price, turnaroundHours, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lab_tests';
  @override
  VerificationContext validateIntegrity(Insertable<LabTest> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lab_id')) {
      context.handle(
          _labIdMeta, labId.isAcceptableOrUnknown(data['lab_id']!, _labIdMeta));
    } else if (isInserting) {
      context.missing(_labIdMeta);
    }
    if (data.containsKey('test_name')) {
      context.handle(_testNameMeta,
          testName.isAcceptableOrUnknown(data['test_name']!, _testNameMeta));
    } else if (isInserting) {
      context.missing(_testNameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('turnaround_hours')) {
      context.handle(
          _turnaroundHoursMeta,
          turnaroundHours.isAcceptableOrUnknown(
              data['turnaround_hours']!, _turnaroundHoursMeta));
    } else if (isInserting) {
      context.missing(_turnaroundHoursMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LabTest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LabTest(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      labId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lab_id'])!,
      testName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}test_name'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      price: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}price'])!,
      turnaroundHours: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}turnaround_hours'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
    );
  }

  @override
  $LabTestsTable createAlias(String alias) {
    return $LabTestsTable(attachedDatabase, alias);
  }
}

class LabTest extends DataClass implements Insertable<LabTest> {
  final String id;
  final String labId;
  final String testName;
  final String category;
  final double price;
  final int turnaroundHours;
  final String description;
  const LabTest(
      {required this.id,
      required this.labId,
      required this.testName,
      required this.category,
      required this.price,
      required this.turnaroundHours,
      required this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['lab_id'] = Variable<String>(labId);
    map['test_name'] = Variable<String>(testName);
    map['category'] = Variable<String>(category);
    map['price'] = Variable<double>(price);
    map['turnaround_hours'] = Variable<int>(turnaroundHours);
    map['description'] = Variable<String>(description);
    return map;
  }

  LabTestsCompanion toCompanion(bool nullToAbsent) {
    return LabTestsCompanion(
      id: Value(id),
      labId: Value(labId),
      testName: Value(testName),
      category: Value(category),
      price: Value(price),
      turnaroundHours: Value(turnaroundHours),
      description: Value(description),
    );
  }

  factory LabTest.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LabTest(
      id: serializer.fromJson<String>(json['id']),
      labId: serializer.fromJson<String>(json['labId']),
      testName: serializer.fromJson<String>(json['testName']),
      category: serializer.fromJson<String>(json['category']),
      price: serializer.fromJson<double>(json['price']),
      turnaroundHours: serializer.fromJson<int>(json['turnaroundHours']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'labId': serializer.toJson<String>(labId),
      'testName': serializer.toJson<String>(testName),
      'category': serializer.toJson<String>(category),
      'price': serializer.toJson<double>(price),
      'turnaroundHours': serializer.toJson<int>(turnaroundHours),
      'description': serializer.toJson<String>(description),
    };
  }

  LabTest copyWith(
          {String? id,
          String? labId,
          String? testName,
          String? category,
          double? price,
          int? turnaroundHours,
          String? description}) =>
      LabTest(
        id: id ?? this.id,
        labId: labId ?? this.labId,
        testName: testName ?? this.testName,
        category: category ?? this.category,
        price: price ?? this.price,
        turnaroundHours: turnaroundHours ?? this.turnaroundHours,
        description: description ?? this.description,
      );
  LabTest copyWithCompanion(LabTestsCompanion data) {
    return LabTest(
      id: data.id.present ? data.id.value : this.id,
      labId: data.labId.present ? data.labId.value : this.labId,
      testName: data.testName.present ? data.testName.value : this.testName,
      category: data.category.present ? data.category.value : this.category,
      price: data.price.present ? data.price.value : this.price,
      turnaroundHours: data.turnaroundHours.present
          ? data.turnaroundHours.value
          : this.turnaroundHours,
      description:
          data.description.present ? data.description.value : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LabTest(')
          ..write('id: $id, ')
          ..write('labId: $labId, ')
          ..write('testName: $testName, ')
          ..write('category: $category, ')
          ..write('price: $price, ')
          ..write('turnaroundHours: $turnaroundHours, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, labId, testName, category, price, turnaroundHours, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LabTest &&
          other.id == this.id &&
          other.labId == this.labId &&
          other.testName == this.testName &&
          other.category == this.category &&
          other.price == this.price &&
          other.turnaroundHours == this.turnaroundHours &&
          other.description == this.description);
}

class LabTestsCompanion extends UpdateCompanion<LabTest> {
  final Value<String> id;
  final Value<String> labId;
  final Value<String> testName;
  final Value<String> category;
  final Value<double> price;
  final Value<int> turnaroundHours;
  final Value<String> description;
  final Value<int> rowid;
  const LabTestsCompanion({
    this.id = const Value.absent(),
    this.labId = const Value.absent(),
    this.testName = const Value.absent(),
    this.category = const Value.absent(),
    this.price = const Value.absent(),
    this.turnaroundHours = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LabTestsCompanion.insert({
    required String id,
    required String labId,
    required String testName,
    required String category,
    required double price,
    required int turnaroundHours,
    required String description,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        labId = Value(labId),
        testName = Value(testName),
        category = Value(category),
        price = Value(price),
        turnaroundHours = Value(turnaroundHours),
        description = Value(description);
  static Insertable<LabTest> custom({
    Expression<String>? id,
    Expression<String>? labId,
    Expression<String>? testName,
    Expression<String>? category,
    Expression<double>? price,
    Expression<int>? turnaroundHours,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (labId != null) 'lab_id': labId,
      if (testName != null) 'test_name': testName,
      if (category != null) 'category': category,
      if (price != null) 'price': price,
      if (turnaroundHours != null) 'turnaround_hours': turnaroundHours,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LabTestsCompanion copyWith(
      {Value<String>? id,
      Value<String>? labId,
      Value<String>? testName,
      Value<String>? category,
      Value<double>? price,
      Value<int>? turnaroundHours,
      Value<String>? description,
      Value<int>? rowid}) {
    return LabTestsCompanion(
      id: id ?? this.id,
      labId: labId ?? this.labId,
      testName: testName ?? this.testName,
      category: category ?? this.category,
      price: price ?? this.price,
      turnaroundHours: turnaroundHours ?? this.turnaroundHours,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (labId.present) {
      map['lab_id'] = Variable<String>(labId.value);
    }
    if (testName.present) {
      map['test_name'] = Variable<String>(testName.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (turnaroundHours.present) {
      map['turnaround_hours'] = Variable<int>(turnaroundHours.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LabTestsCompanion(')
          ..write('id: $id, ')
          ..write('labId: $labId, ')
          ..write('testName: $testName, ')
          ..write('category: $category, ')
          ..write('price: $price, ')
          ..write('turnaroundHours: $turnaroundHours, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LabOrdersTable extends LabOrders
    with TableInfo<$LabOrdersTable, LabOrder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LabOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _doctorIdMeta =
      const VerificationMeta('doctorId');
  @override
  late final GeneratedColumn<String> doctorId = GeneratedColumn<String>(
      'doctor_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES doctor_profiles (id)'));
  static const VerificationMeta _labIdMeta = const VerificationMeta('labId');
  @override
  late final GeneratedColumn<String> labId = GeneratedColumn<String>(
      'lab_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES labs (id)'));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bookingDateMeta =
      const VerificationMeta('bookingDate');
  @override
  late final GeneratedColumn<DateTime> bookingDate = GeneratedColumn<DateTime>(
      'booking_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _totalAmountMeta =
      const VerificationMeta('totalAmount');
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
      'total_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, patientId, doctorId, labId, status, bookingDate, totalAmount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lab_orders';
  @override
  VerificationContext validateIntegrity(Insertable<LabOrder> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('doctor_id')) {
      context.handle(_doctorIdMeta,
          doctorId.isAcceptableOrUnknown(data['doctor_id']!, _doctorIdMeta));
    }
    if (data.containsKey('lab_id')) {
      context.handle(
          _labIdMeta, labId.isAcceptableOrUnknown(data['lab_id']!, _labIdMeta));
    } else if (isInserting) {
      context.missing(_labIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('booking_date')) {
      context.handle(
          _bookingDateMeta,
          bookingDate.isAcceptableOrUnknown(
              data['booking_date']!, _bookingDateMeta));
    } else if (isInserting) {
      context.missing(_bookingDateMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
          _totalAmountMeta,
          totalAmount.isAcceptableOrUnknown(
              data['total_amount']!, _totalAmountMeta));
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LabOrder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LabOrder(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      doctorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doctor_id']),
      labId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lab_id'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      bookingDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}booking_date'])!,
      totalAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_amount'])!,
    );
  }

  @override
  $LabOrdersTable createAlias(String alias) {
    return $LabOrdersTable(attachedDatabase, alias);
  }
}

class LabOrder extends DataClass implements Insertable<LabOrder> {
  final String id;
  final String patientId;
  final String? doctorId;
  final String labId;
  final String status;
  final DateTime bookingDate;
  final double totalAmount;
  const LabOrder(
      {required this.id,
      required this.patientId,
      this.doctorId,
      required this.labId,
      required this.status,
      required this.bookingDate,
      required this.totalAmount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    if (!nullToAbsent || doctorId != null) {
      map['doctor_id'] = Variable<String>(doctorId);
    }
    map['lab_id'] = Variable<String>(labId);
    map['status'] = Variable<String>(status);
    map['booking_date'] = Variable<DateTime>(bookingDate);
    map['total_amount'] = Variable<double>(totalAmount);
    return map;
  }

  LabOrdersCompanion toCompanion(bool nullToAbsent) {
    return LabOrdersCompanion(
      id: Value(id),
      patientId: Value(patientId),
      doctorId: doctorId == null && nullToAbsent
          ? const Value.absent()
          : Value(doctorId),
      labId: Value(labId),
      status: Value(status),
      bookingDate: Value(bookingDate),
      totalAmount: Value(totalAmount),
    );
  }

  factory LabOrder.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LabOrder(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      doctorId: serializer.fromJson<String?>(json['doctorId']),
      labId: serializer.fromJson<String>(json['labId']),
      status: serializer.fromJson<String>(json['status']),
      bookingDate: serializer.fromJson<DateTime>(json['bookingDate']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'doctorId': serializer.toJson<String?>(doctorId),
      'labId': serializer.toJson<String>(labId),
      'status': serializer.toJson<String>(status),
      'bookingDate': serializer.toJson<DateTime>(bookingDate),
      'totalAmount': serializer.toJson<double>(totalAmount),
    };
  }

  LabOrder copyWith(
          {String? id,
          String? patientId,
          Value<String?> doctorId = const Value.absent(),
          String? labId,
          String? status,
          DateTime? bookingDate,
          double? totalAmount}) =>
      LabOrder(
        id: id ?? this.id,
        patientId: patientId ?? this.patientId,
        doctorId: doctorId.present ? doctorId.value : this.doctorId,
        labId: labId ?? this.labId,
        status: status ?? this.status,
        bookingDate: bookingDate ?? this.bookingDate,
        totalAmount: totalAmount ?? this.totalAmount,
      );
  LabOrder copyWithCompanion(LabOrdersCompanion data) {
    return LabOrder(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      doctorId: data.doctorId.present ? data.doctorId.value : this.doctorId,
      labId: data.labId.present ? data.labId.value : this.labId,
      status: data.status.present ? data.status.value : this.status,
      bookingDate:
          data.bookingDate.present ? data.bookingDate.value : this.bookingDate,
      totalAmount:
          data.totalAmount.present ? data.totalAmount.value : this.totalAmount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LabOrder(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('doctorId: $doctorId, ')
          ..write('labId: $labId, ')
          ..write('status: $status, ')
          ..write('bookingDate: $bookingDate, ')
          ..write('totalAmount: $totalAmount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, patientId, doctorId, labId, status, bookingDate, totalAmount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LabOrder &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.doctorId == this.doctorId &&
          other.labId == this.labId &&
          other.status == this.status &&
          other.bookingDate == this.bookingDate &&
          other.totalAmount == this.totalAmount);
}

class LabOrdersCompanion extends UpdateCompanion<LabOrder> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String?> doctorId;
  final Value<String> labId;
  final Value<String> status;
  final Value<DateTime> bookingDate;
  final Value<double> totalAmount;
  final Value<int> rowid;
  const LabOrdersCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.doctorId = const Value.absent(),
    this.labId = const Value.absent(),
    this.status = const Value.absent(),
    this.bookingDate = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LabOrdersCompanion.insert({
    required String id,
    required String patientId,
    this.doctorId = const Value.absent(),
    required String labId,
    required String status,
    required DateTime bookingDate,
    required double totalAmount,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        patientId = Value(patientId),
        labId = Value(labId),
        status = Value(status),
        bookingDate = Value(bookingDate),
        totalAmount = Value(totalAmount);
  static Insertable<LabOrder> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? doctorId,
    Expression<String>? labId,
    Expression<String>? status,
    Expression<DateTime>? bookingDate,
    Expression<double>? totalAmount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (doctorId != null) 'doctor_id': doctorId,
      if (labId != null) 'lab_id': labId,
      if (status != null) 'status': status,
      if (bookingDate != null) 'booking_date': bookingDate,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LabOrdersCompanion copyWith(
      {Value<String>? id,
      Value<String>? patientId,
      Value<String?>? doctorId,
      Value<String>? labId,
      Value<String>? status,
      Value<DateTime>? bookingDate,
      Value<double>? totalAmount,
      Value<int>? rowid}) {
    return LabOrdersCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      doctorId: doctorId ?? this.doctorId,
      labId: labId ?? this.labId,
      status: status ?? this.status,
      bookingDate: bookingDate ?? this.bookingDate,
      totalAmount: totalAmount ?? this.totalAmount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (doctorId.present) {
      map['doctor_id'] = Variable<String>(doctorId.value);
    }
    if (labId.present) {
      map['lab_id'] = Variable<String>(labId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (bookingDate.present) {
      map['booking_date'] = Variable<DateTime>(bookingDate.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LabOrdersCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('doctorId: $doctorId, ')
          ..write('labId: $labId, ')
          ..write('status: $status, ')
          ..write('bookingDate: $bookingDate, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LabOrderItemsTable extends LabOrderItems
    with TableInfo<$LabOrderItemsTable, LabOrderItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LabOrderItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _labOrderIdMeta =
      const VerificationMeta('labOrderId');
  @override
  late final GeneratedColumn<String> labOrderId = GeneratedColumn<String>(
      'lab_order_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES lab_orders (id)'));
  static const VerificationMeta _labTestIdMeta =
      const VerificationMeta('labTestId');
  @override
  late final GeneratedColumn<String> labTestId = GeneratedColumn<String>(
      'lab_test_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES lab_tests (id)'));
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
      'price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, labOrderId, labTestId, price];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lab_order_items';
  @override
  VerificationContext validateIntegrity(Insertable<LabOrderItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lab_order_id')) {
      context.handle(
          _labOrderIdMeta,
          labOrderId.isAcceptableOrUnknown(
              data['lab_order_id']!, _labOrderIdMeta));
    } else if (isInserting) {
      context.missing(_labOrderIdMeta);
    }
    if (data.containsKey('lab_test_id')) {
      context.handle(
          _labTestIdMeta,
          labTestId.isAcceptableOrUnknown(
              data['lab_test_id']!, _labTestIdMeta));
    } else if (isInserting) {
      context.missing(_labTestIdMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LabOrderItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LabOrderItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      labOrderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lab_order_id'])!,
      labTestId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lab_test_id'])!,
      price: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}price'])!,
    );
  }

  @override
  $LabOrderItemsTable createAlias(String alias) {
    return $LabOrderItemsTable(attachedDatabase, alias);
  }
}

class LabOrderItem extends DataClass implements Insertable<LabOrderItem> {
  final String id;
  final String labOrderId;
  final String labTestId;
  final double price;
  const LabOrderItem(
      {required this.id,
      required this.labOrderId,
      required this.labTestId,
      required this.price});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['lab_order_id'] = Variable<String>(labOrderId);
    map['lab_test_id'] = Variable<String>(labTestId);
    map['price'] = Variable<double>(price);
    return map;
  }

  LabOrderItemsCompanion toCompanion(bool nullToAbsent) {
    return LabOrderItemsCompanion(
      id: Value(id),
      labOrderId: Value(labOrderId),
      labTestId: Value(labTestId),
      price: Value(price),
    );
  }

  factory LabOrderItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LabOrderItem(
      id: serializer.fromJson<String>(json['id']),
      labOrderId: serializer.fromJson<String>(json['labOrderId']),
      labTestId: serializer.fromJson<String>(json['labTestId']),
      price: serializer.fromJson<double>(json['price']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'labOrderId': serializer.toJson<String>(labOrderId),
      'labTestId': serializer.toJson<String>(labTestId),
      'price': serializer.toJson<double>(price),
    };
  }

  LabOrderItem copyWith(
          {String? id, String? labOrderId, String? labTestId, double? price}) =>
      LabOrderItem(
        id: id ?? this.id,
        labOrderId: labOrderId ?? this.labOrderId,
        labTestId: labTestId ?? this.labTestId,
        price: price ?? this.price,
      );
  LabOrderItem copyWithCompanion(LabOrderItemsCompanion data) {
    return LabOrderItem(
      id: data.id.present ? data.id.value : this.id,
      labOrderId:
          data.labOrderId.present ? data.labOrderId.value : this.labOrderId,
      labTestId: data.labTestId.present ? data.labTestId.value : this.labTestId,
      price: data.price.present ? data.price.value : this.price,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LabOrderItem(')
          ..write('id: $id, ')
          ..write('labOrderId: $labOrderId, ')
          ..write('labTestId: $labTestId, ')
          ..write('price: $price')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, labOrderId, labTestId, price);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LabOrderItem &&
          other.id == this.id &&
          other.labOrderId == this.labOrderId &&
          other.labTestId == this.labTestId &&
          other.price == this.price);
}

class LabOrderItemsCompanion extends UpdateCompanion<LabOrderItem> {
  final Value<String> id;
  final Value<String> labOrderId;
  final Value<String> labTestId;
  final Value<double> price;
  final Value<int> rowid;
  const LabOrderItemsCompanion({
    this.id = const Value.absent(),
    this.labOrderId = const Value.absent(),
    this.labTestId = const Value.absent(),
    this.price = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LabOrderItemsCompanion.insert({
    required String id,
    required String labOrderId,
    required String labTestId,
    required double price,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        labOrderId = Value(labOrderId),
        labTestId = Value(labTestId),
        price = Value(price);
  static Insertable<LabOrderItem> custom({
    Expression<String>? id,
    Expression<String>? labOrderId,
    Expression<String>? labTestId,
    Expression<double>? price,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (labOrderId != null) 'lab_order_id': labOrderId,
      if (labTestId != null) 'lab_test_id': labTestId,
      if (price != null) 'price': price,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LabOrderItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? labOrderId,
      Value<String>? labTestId,
      Value<double>? price,
      Value<int>? rowid}) {
    return LabOrderItemsCompanion(
      id: id ?? this.id,
      labOrderId: labOrderId ?? this.labOrderId,
      labTestId: labTestId ?? this.labTestId,
      price: price ?? this.price,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (labOrderId.present) {
      map['lab_order_id'] = Variable<String>(labOrderId.value);
    }
    if (labTestId.present) {
      map['lab_test_id'] = Variable<String>(labTestId.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LabOrderItemsCompanion(')
          ..write('id: $id, ')
          ..write('labOrderId: $labOrderId, ')
          ..write('labTestId: $labTestId, ')
          ..write('price: $price, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LabReportsTable extends LabReports
    with TableInfo<$LabReportsTable, LabReport> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LabReportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _labOrderIdMeta =
      const VerificationMeta('labOrderId');
  @override
  late final GeneratedColumn<String> labOrderId = GeneratedColumn<String>(
      'lab_order_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES lab_orders (id)'));
  static const VerificationMeta _reportTitleMeta =
      const VerificationMeta('reportTitle');
  @override
  late final GeneratedColumn<String> reportTitle = GeneratedColumn<String>(
      'report_title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _reportFilePathMeta =
      const VerificationMeta('reportFilePath');
  @override
  late final GeneratedColumn<String> reportFilePath = GeneratedColumn<String>(
      'report_file_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fileTypeMeta =
      const VerificationMeta('fileType');
  @override
  late final GeneratedColumn<String> fileType = GeneratedColumn<String>(
      'file_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pdf'));
  static const VerificationMeta _uploadedAtMeta =
      const VerificationMeta('uploadedAt');
  @override
  late final GeneratedColumn<DateTime> uploadedAt = GeneratedColumn<DateTime>(
      'uploaded_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, labOrderId, reportTitle, reportFilePath, fileType, uploadedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lab_reports';
  @override
  VerificationContext validateIntegrity(Insertable<LabReport> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lab_order_id')) {
      context.handle(
          _labOrderIdMeta,
          labOrderId.isAcceptableOrUnknown(
              data['lab_order_id']!, _labOrderIdMeta));
    } else if (isInserting) {
      context.missing(_labOrderIdMeta);
    }
    if (data.containsKey('report_title')) {
      context.handle(
          _reportTitleMeta,
          reportTitle.isAcceptableOrUnknown(
              data['report_title']!, _reportTitleMeta));
    } else if (isInserting) {
      context.missing(_reportTitleMeta);
    }
    if (data.containsKey('report_file_path')) {
      context.handle(
          _reportFilePathMeta,
          reportFilePath.isAcceptableOrUnknown(
              data['report_file_path']!, _reportFilePathMeta));
    } else if (isInserting) {
      context.missing(_reportFilePathMeta);
    }
    if (data.containsKey('file_type')) {
      context.handle(_fileTypeMeta,
          fileType.isAcceptableOrUnknown(data['file_type']!, _fileTypeMeta));
    }
    if (data.containsKey('uploaded_at')) {
      context.handle(
          _uploadedAtMeta,
          uploadedAt.isAcceptableOrUnknown(
              data['uploaded_at']!, _uploadedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LabReport map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LabReport(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      labOrderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lab_order_id'])!,
      reportTitle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}report_title'])!,
      reportFilePath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}report_file_path'])!,
      fileType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_type'])!,
      uploadedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}uploaded_at'])!,
    );
  }

  @override
  $LabReportsTable createAlias(String alias) {
    return $LabReportsTable(attachedDatabase, alias);
  }
}

class LabReport extends DataClass implements Insertable<LabReport> {
  final String id;
  final String labOrderId;
  final String reportTitle;
  final String reportFilePath;
  final String fileType;
  final DateTime uploadedAt;
  const LabReport(
      {required this.id,
      required this.labOrderId,
      required this.reportTitle,
      required this.reportFilePath,
      required this.fileType,
      required this.uploadedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['lab_order_id'] = Variable<String>(labOrderId);
    map['report_title'] = Variable<String>(reportTitle);
    map['report_file_path'] = Variable<String>(reportFilePath);
    map['file_type'] = Variable<String>(fileType);
    map['uploaded_at'] = Variable<DateTime>(uploadedAt);
    return map;
  }

  LabReportsCompanion toCompanion(bool nullToAbsent) {
    return LabReportsCompanion(
      id: Value(id),
      labOrderId: Value(labOrderId),
      reportTitle: Value(reportTitle),
      reportFilePath: Value(reportFilePath),
      fileType: Value(fileType),
      uploadedAt: Value(uploadedAt),
    );
  }

  factory LabReport.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LabReport(
      id: serializer.fromJson<String>(json['id']),
      labOrderId: serializer.fromJson<String>(json['labOrderId']),
      reportTitle: serializer.fromJson<String>(json['reportTitle']),
      reportFilePath: serializer.fromJson<String>(json['reportFilePath']),
      fileType: serializer.fromJson<String>(json['fileType']),
      uploadedAt: serializer.fromJson<DateTime>(json['uploadedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'labOrderId': serializer.toJson<String>(labOrderId),
      'reportTitle': serializer.toJson<String>(reportTitle),
      'reportFilePath': serializer.toJson<String>(reportFilePath),
      'fileType': serializer.toJson<String>(fileType),
      'uploadedAt': serializer.toJson<DateTime>(uploadedAt),
    };
  }

  LabReport copyWith(
          {String? id,
          String? labOrderId,
          String? reportTitle,
          String? reportFilePath,
          String? fileType,
          DateTime? uploadedAt}) =>
      LabReport(
        id: id ?? this.id,
        labOrderId: labOrderId ?? this.labOrderId,
        reportTitle: reportTitle ?? this.reportTitle,
        reportFilePath: reportFilePath ?? this.reportFilePath,
        fileType: fileType ?? this.fileType,
        uploadedAt: uploadedAt ?? this.uploadedAt,
      );
  LabReport copyWithCompanion(LabReportsCompanion data) {
    return LabReport(
      id: data.id.present ? data.id.value : this.id,
      labOrderId:
          data.labOrderId.present ? data.labOrderId.value : this.labOrderId,
      reportTitle:
          data.reportTitle.present ? data.reportTitle.value : this.reportTitle,
      reportFilePath: data.reportFilePath.present
          ? data.reportFilePath.value
          : this.reportFilePath,
      fileType: data.fileType.present ? data.fileType.value : this.fileType,
      uploadedAt:
          data.uploadedAt.present ? data.uploadedAt.value : this.uploadedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LabReport(')
          ..write('id: $id, ')
          ..write('labOrderId: $labOrderId, ')
          ..write('reportTitle: $reportTitle, ')
          ..write('reportFilePath: $reportFilePath, ')
          ..write('fileType: $fileType, ')
          ..write('uploadedAt: $uploadedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, labOrderId, reportTitle, reportFilePath, fileType, uploadedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LabReport &&
          other.id == this.id &&
          other.labOrderId == this.labOrderId &&
          other.reportTitle == this.reportTitle &&
          other.reportFilePath == this.reportFilePath &&
          other.fileType == this.fileType &&
          other.uploadedAt == this.uploadedAt);
}

class LabReportsCompanion extends UpdateCompanion<LabReport> {
  final Value<String> id;
  final Value<String> labOrderId;
  final Value<String> reportTitle;
  final Value<String> reportFilePath;
  final Value<String> fileType;
  final Value<DateTime> uploadedAt;
  final Value<int> rowid;
  const LabReportsCompanion({
    this.id = const Value.absent(),
    this.labOrderId = const Value.absent(),
    this.reportTitle = const Value.absent(),
    this.reportFilePath = const Value.absent(),
    this.fileType = const Value.absent(),
    this.uploadedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LabReportsCompanion.insert({
    required String id,
    required String labOrderId,
    required String reportTitle,
    required String reportFilePath,
    this.fileType = const Value.absent(),
    this.uploadedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        labOrderId = Value(labOrderId),
        reportTitle = Value(reportTitle),
        reportFilePath = Value(reportFilePath);
  static Insertable<LabReport> custom({
    Expression<String>? id,
    Expression<String>? labOrderId,
    Expression<String>? reportTitle,
    Expression<String>? reportFilePath,
    Expression<String>? fileType,
    Expression<DateTime>? uploadedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (labOrderId != null) 'lab_order_id': labOrderId,
      if (reportTitle != null) 'report_title': reportTitle,
      if (reportFilePath != null) 'report_file_path': reportFilePath,
      if (fileType != null) 'file_type': fileType,
      if (uploadedAt != null) 'uploaded_at': uploadedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LabReportsCompanion copyWith(
      {Value<String>? id,
      Value<String>? labOrderId,
      Value<String>? reportTitle,
      Value<String>? reportFilePath,
      Value<String>? fileType,
      Value<DateTime>? uploadedAt,
      Value<int>? rowid}) {
    return LabReportsCompanion(
      id: id ?? this.id,
      labOrderId: labOrderId ?? this.labOrderId,
      reportTitle: reportTitle ?? this.reportTitle,
      reportFilePath: reportFilePath ?? this.reportFilePath,
      fileType: fileType ?? this.fileType,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (labOrderId.present) {
      map['lab_order_id'] = Variable<String>(labOrderId.value);
    }
    if (reportTitle.present) {
      map['report_title'] = Variable<String>(reportTitle.value);
    }
    if (reportFilePath.present) {
      map['report_file_path'] = Variable<String>(reportFilePath.value);
    }
    if (fileType.present) {
      map['file_type'] = Variable<String>(fileType.value);
    }
    if (uploadedAt.present) {
      map['uploaded_at'] = Variable<DateTime>(uploadedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LabReportsCompanion(')
          ..write('id: $id, ')
          ..write('labOrderId: $labOrderId, ')
          ..write('reportTitle: $reportTitle, ')
          ..write('reportFilePath: $reportFilePath, ')
          ..write('fileType: $fileType, ')
          ..write('uploadedAt: $uploadedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AmbulanceRequestsTable extends AmbulanceRequests
    with TableInfo<$AmbulanceRequestsTable, AmbulanceRequest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AmbulanceRequestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _pickupLatMeta =
      const VerificationMeta('pickupLat');
  @override
  late final GeneratedColumn<double> pickupLat = GeneratedColumn<double>(
      'pickup_lat', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _pickupLngMeta =
      const VerificationMeta('pickupLng');
  @override
  late final GeneratedColumn<double> pickupLng = GeneratedColumn<double>(
      'pickup_lng', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _pickupAddressMeta =
      const VerificationMeta('pickupAddress');
  @override
  late final GeneratedColumn<String> pickupAddress = GeneratedColumn<String>(
      'pickup_address', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _destinationAddressMeta =
      const VerificationMeta('destinationAddress');
  @override
  late final GeneratedColumn<String> destinationAddress =
      GeneratedColumn<String>('destination_address', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _requestedAtMeta =
      const VerificationMeta('requestedAt');
  @override
  late final GeneratedColumn<DateTime> requestedAt = GeneratedColumn<DateTime>(
      'requested_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _assignedDriverNameMeta =
      const VerificationMeta('assignedDriverName');
  @override
  late final GeneratedColumn<String> assignedDriverName =
      GeneratedColumn<String>('assigned_driver_name', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _driverPhoneMeta =
      const VerificationMeta('driverPhone');
  @override
  late final GeneratedColumn<String> driverPhone = GeneratedColumn<String>(
      'driver_phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        patientId,
        pickupLat,
        pickupLng,
        pickupAddress,
        destinationAddress,
        status,
        requestedAt,
        assignedDriverName,
        driverPhone
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ambulance_requests';
  @override
  VerificationContext validateIntegrity(Insertable<AmbulanceRequest> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('pickup_lat')) {
      context.handle(_pickupLatMeta,
          pickupLat.isAcceptableOrUnknown(data['pickup_lat']!, _pickupLatMeta));
    } else if (isInserting) {
      context.missing(_pickupLatMeta);
    }
    if (data.containsKey('pickup_lng')) {
      context.handle(_pickupLngMeta,
          pickupLng.isAcceptableOrUnknown(data['pickup_lng']!, _pickupLngMeta));
    } else if (isInserting) {
      context.missing(_pickupLngMeta);
    }
    if (data.containsKey('pickup_address')) {
      context.handle(
          _pickupAddressMeta,
          pickupAddress.isAcceptableOrUnknown(
              data['pickup_address']!, _pickupAddressMeta));
    } else if (isInserting) {
      context.missing(_pickupAddressMeta);
    }
    if (data.containsKey('destination_address')) {
      context.handle(
          _destinationAddressMeta,
          destinationAddress.isAcceptableOrUnknown(
              data['destination_address']!, _destinationAddressMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('requested_at')) {
      context.handle(
          _requestedAtMeta,
          requestedAt.isAcceptableOrUnknown(
              data['requested_at']!, _requestedAtMeta));
    }
    if (data.containsKey('assigned_driver_name')) {
      context.handle(
          _assignedDriverNameMeta,
          assignedDriverName.isAcceptableOrUnknown(
              data['assigned_driver_name']!, _assignedDriverNameMeta));
    }
    if (data.containsKey('driver_phone')) {
      context.handle(
          _driverPhoneMeta,
          driverPhone.isAcceptableOrUnknown(
              data['driver_phone']!, _driverPhoneMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AmbulanceRequest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AmbulanceRequest(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      pickupLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}pickup_lat'])!,
      pickupLng: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}pickup_lng'])!,
      pickupAddress: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pickup_address'])!,
      destinationAddress: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}destination_address']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      requestedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}requested_at'])!,
      assignedDriverName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}assigned_driver_name']),
      driverPhone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}driver_phone']),
    );
  }

  @override
  $AmbulanceRequestsTable createAlias(String alias) {
    return $AmbulanceRequestsTable(attachedDatabase, alias);
  }
}

class AmbulanceRequest extends DataClass
    implements Insertable<AmbulanceRequest> {
  final String id;
  final String patientId;
  final double pickupLat;
  final double pickupLng;
  final String pickupAddress;
  final String? destinationAddress;
  final String status;
  final DateTime requestedAt;
  final String? assignedDriverName;
  final String? driverPhone;
  const AmbulanceRequest(
      {required this.id,
      required this.patientId,
      required this.pickupLat,
      required this.pickupLng,
      required this.pickupAddress,
      this.destinationAddress,
      required this.status,
      required this.requestedAt,
      this.assignedDriverName,
      this.driverPhone});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['pickup_lat'] = Variable<double>(pickupLat);
    map['pickup_lng'] = Variable<double>(pickupLng);
    map['pickup_address'] = Variable<String>(pickupAddress);
    if (!nullToAbsent || destinationAddress != null) {
      map['destination_address'] = Variable<String>(destinationAddress);
    }
    map['status'] = Variable<String>(status);
    map['requested_at'] = Variable<DateTime>(requestedAt);
    if (!nullToAbsent || assignedDriverName != null) {
      map['assigned_driver_name'] = Variable<String>(assignedDriverName);
    }
    if (!nullToAbsent || driverPhone != null) {
      map['driver_phone'] = Variable<String>(driverPhone);
    }
    return map;
  }

  AmbulanceRequestsCompanion toCompanion(bool nullToAbsent) {
    return AmbulanceRequestsCompanion(
      id: Value(id),
      patientId: Value(patientId),
      pickupLat: Value(pickupLat),
      pickupLng: Value(pickupLng),
      pickupAddress: Value(pickupAddress),
      destinationAddress: destinationAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(destinationAddress),
      status: Value(status),
      requestedAt: Value(requestedAt),
      assignedDriverName: assignedDriverName == null && nullToAbsent
          ? const Value.absent()
          : Value(assignedDriverName),
      driverPhone: driverPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(driverPhone),
    );
  }

  factory AmbulanceRequest.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AmbulanceRequest(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      pickupLat: serializer.fromJson<double>(json['pickupLat']),
      pickupLng: serializer.fromJson<double>(json['pickupLng']),
      pickupAddress: serializer.fromJson<String>(json['pickupAddress']),
      destinationAddress:
          serializer.fromJson<String?>(json['destinationAddress']),
      status: serializer.fromJson<String>(json['status']),
      requestedAt: serializer.fromJson<DateTime>(json['requestedAt']),
      assignedDriverName:
          serializer.fromJson<String?>(json['assignedDriverName']),
      driverPhone: serializer.fromJson<String?>(json['driverPhone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'pickupLat': serializer.toJson<double>(pickupLat),
      'pickupLng': serializer.toJson<double>(pickupLng),
      'pickupAddress': serializer.toJson<String>(pickupAddress),
      'destinationAddress': serializer.toJson<String?>(destinationAddress),
      'status': serializer.toJson<String>(status),
      'requestedAt': serializer.toJson<DateTime>(requestedAt),
      'assignedDriverName': serializer.toJson<String?>(assignedDriverName),
      'driverPhone': serializer.toJson<String?>(driverPhone),
    };
  }

  AmbulanceRequest copyWith(
          {String? id,
          String? patientId,
          double? pickupLat,
          double? pickupLng,
          String? pickupAddress,
          Value<String?> destinationAddress = const Value.absent(),
          String? status,
          DateTime? requestedAt,
          Value<String?> assignedDriverName = const Value.absent(),
          Value<String?> driverPhone = const Value.absent()}) =>
      AmbulanceRequest(
        id: id ?? this.id,
        patientId: patientId ?? this.patientId,
        pickupLat: pickupLat ?? this.pickupLat,
        pickupLng: pickupLng ?? this.pickupLng,
        pickupAddress: pickupAddress ?? this.pickupAddress,
        destinationAddress: destinationAddress.present
            ? destinationAddress.value
            : this.destinationAddress,
        status: status ?? this.status,
        requestedAt: requestedAt ?? this.requestedAt,
        assignedDriverName: assignedDriverName.present
            ? assignedDriverName.value
            : this.assignedDriverName,
        driverPhone: driverPhone.present ? driverPhone.value : this.driverPhone,
      );
  AmbulanceRequest copyWithCompanion(AmbulanceRequestsCompanion data) {
    return AmbulanceRequest(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      pickupLat: data.pickupLat.present ? data.pickupLat.value : this.pickupLat,
      pickupLng: data.pickupLng.present ? data.pickupLng.value : this.pickupLng,
      pickupAddress: data.pickupAddress.present
          ? data.pickupAddress.value
          : this.pickupAddress,
      destinationAddress: data.destinationAddress.present
          ? data.destinationAddress.value
          : this.destinationAddress,
      status: data.status.present ? data.status.value : this.status,
      requestedAt:
          data.requestedAt.present ? data.requestedAt.value : this.requestedAt,
      assignedDriverName: data.assignedDriverName.present
          ? data.assignedDriverName.value
          : this.assignedDriverName,
      driverPhone:
          data.driverPhone.present ? data.driverPhone.value : this.driverPhone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AmbulanceRequest(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('pickupLat: $pickupLat, ')
          ..write('pickupLng: $pickupLng, ')
          ..write('pickupAddress: $pickupAddress, ')
          ..write('destinationAddress: $destinationAddress, ')
          ..write('status: $status, ')
          ..write('requestedAt: $requestedAt, ')
          ..write('assignedDriverName: $assignedDriverName, ')
          ..write('driverPhone: $driverPhone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      patientId,
      pickupLat,
      pickupLng,
      pickupAddress,
      destinationAddress,
      status,
      requestedAt,
      assignedDriverName,
      driverPhone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AmbulanceRequest &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.pickupLat == this.pickupLat &&
          other.pickupLng == this.pickupLng &&
          other.pickupAddress == this.pickupAddress &&
          other.destinationAddress == this.destinationAddress &&
          other.status == this.status &&
          other.requestedAt == this.requestedAt &&
          other.assignedDriverName == this.assignedDriverName &&
          other.driverPhone == this.driverPhone);
}

class AmbulanceRequestsCompanion extends UpdateCompanion<AmbulanceRequest> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<double> pickupLat;
  final Value<double> pickupLng;
  final Value<String> pickupAddress;
  final Value<String?> destinationAddress;
  final Value<String> status;
  final Value<DateTime> requestedAt;
  final Value<String?> assignedDriverName;
  final Value<String?> driverPhone;
  final Value<int> rowid;
  const AmbulanceRequestsCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.pickupLat = const Value.absent(),
    this.pickupLng = const Value.absent(),
    this.pickupAddress = const Value.absent(),
    this.destinationAddress = const Value.absent(),
    this.status = const Value.absent(),
    this.requestedAt = const Value.absent(),
    this.assignedDriverName = const Value.absent(),
    this.driverPhone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AmbulanceRequestsCompanion.insert({
    required String id,
    required String patientId,
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    this.destinationAddress = const Value.absent(),
    required String status,
    this.requestedAt = const Value.absent(),
    this.assignedDriverName = const Value.absent(),
    this.driverPhone = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        patientId = Value(patientId),
        pickupLat = Value(pickupLat),
        pickupLng = Value(pickupLng),
        pickupAddress = Value(pickupAddress),
        status = Value(status);
  static Insertable<AmbulanceRequest> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<double>? pickupLat,
    Expression<double>? pickupLng,
    Expression<String>? pickupAddress,
    Expression<String>? destinationAddress,
    Expression<String>? status,
    Expression<DateTime>? requestedAt,
    Expression<String>? assignedDriverName,
    Expression<String>? driverPhone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (pickupLat != null) 'pickup_lat': pickupLat,
      if (pickupLng != null) 'pickup_lng': pickupLng,
      if (pickupAddress != null) 'pickup_address': pickupAddress,
      if (destinationAddress != null) 'destination_address': destinationAddress,
      if (status != null) 'status': status,
      if (requestedAt != null) 'requested_at': requestedAt,
      if (assignedDriverName != null)
        'assigned_driver_name': assignedDriverName,
      if (driverPhone != null) 'driver_phone': driverPhone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AmbulanceRequestsCompanion copyWith(
      {Value<String>? id,
      Value<String>? patientId,
      Value<double>? pickupLat,
      Value<double>? pickupLng,
      Value<String>? pickupAddress,
      Value<String?>? destinationAddress,
      Value<String>? status,
      Value<DateTime>? requestedAt,
      Value<String?>? assignedDriverName,
      Value<String?>? driverPhone,
      Value<int>? rowid}) {
    return AmbulanceRequestsCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      destinationAddress: destinationAddress ?? this.destinationAddress,
      status: status ?? this.status,
      requestedAt: requestedAt ?? this.requestedAt,
      assignedDriverName: assignedDriverName ?? this.assignedDriverName,
      driverPhone: driverPhone ?? this.driverPhone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (pickupLat.present) {
      map['pickup_lat'] = Variable<double>(pickupLat.value);
    }
    if (pickupLng.present) {
      map['pickup_lng'] = Variable<double>(pickupLng.value);
    }
    if (pickupAddress.present) {
      map['pickup_address'] = Variable<String>(pickupAddress.value);
    }
    if (destinationAddress.present) {
      map['destination_address'] = Variable<String>(destinationAddress.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (requestedAt.present) {
      map['requested_at'] = Variable<DateTime>(requestedAt.value);
    }
    if (assignedDriverName.present) {
      map['assigned_driver_name'] = Variable<String>(assignedDriverName.value);
    }
    if (driverPhone.present) {
      map['driver_phone'] = Variable<String>(driverPhone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AmbulanceRequestsCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('pickupLat: $pickupLat, ')
          ..write('pickupLng: $pickupLng, ')
          ..write('pickupAddress: $pickupAddress, ')
          ..write('destinationAddress: $destinationAddress, ')
          ..write('status: $status, ')
          ..write('requestedAt: $requestedAt, ')
          ..write('assignedDriverName: $assignedDriverName, ')
          ..write('driverPhone: $driverPhone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChatThreadsTable extends ChatThreads
    with TableInfo<$ChatThreadsTable, ChatThread> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatThreadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _doctorIdMeta =
      const VerificationMeta('doctorId');
  @override
  late final GeneratedColumn<String> doctorId = GeneratedColumn<String>(
      'doctor_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES doctor_profiles (id)'));
  static const VerificationMeta _lastMessageMeta =
      const VerificationMeta('lastMessage');
  @override
  late final GeneratedColumn<String> lastMessage = GeneratedColumn<String>(
      'last_message', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastMessageTimeMeta =
      const VerificationMeta('lastMessageTime');
  @override
  late final GeneratedColumn<DateTime> lastMessageTime =
      GeneratedColumn<DateTime>('last_message_time', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _unreadCountMeta =
      const VerificationMeta('unreadCount');
  @override
  late final GeneratedColumn<int> unreadCount = GeneratedColumn<int>(
      'unread_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, patientId, doctorId, lastMessage, lastMessageTime, unreadCount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_threads';
  @override
  VerificationContext validateIntegrity(Insertable<ChatThread> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('doctor_id')) {
      context.handle(_doctorIdMeta,
          doctorId.isAcceptableOrUnknown(data['doctor_id']!, _doctorIdMeta));
    } else if (isInserting) {
      context.missing(_doctorIdMeta);
    }
    if (data.containsKey('last_message')) {
      context.handle(
          _lastMessageMeta,
          lastMessage.isAcceptableOrUnknown(
              data['last_message']!, _lastMessageMeta));
    }
    if (data.containsKey('last_message_time')) {
      context.handle(
          _lastMessageTimeMeta,
          lastMessageTime.isAcceptableOrUnknown(
              data['last_message_time']!, _lastMessageTimeMeta));
    }
    if (data.containsKey('unread_count')) {
      context.handle(
          _unreadCountMeta,
          unreadCount.isAcceptableOrUnknown(
              data['unread_count']!, _unreadCountMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatThread map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatThread(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      doctorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doctor_id'])!,
      lastMessage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_message']),
      lastMessageTime: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_message_time']),
      unreadCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}unread_count'])!,
    );
  }

  @override
  $ChatThreadsTable createAlias(String alias) {
    return $ChatThreadsTable(attachedDatabase, alias);
  }
}

class ChatThread extends DataClass implements Insertable<ChatThread> {
  final String id;
  final String patientId;
  final String doctorId;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final int unreadCount;
  const ChatThread(
      {required this.id,
      required this.patientId,
      required this.doctorId,
      this.lastMessage,
      this.lastMessageTime,
      required this.unreadCount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['doctor_id'] = Variable<String>(doctorId);
    if (!nullToAbsent || lastMessage != null) {
      map['last_message'] = Variable<String>(lastMessage);
    }
    if (!nullToAbsent || lastMessageTime != null) {
      map['last_message_time'] = Variable<DateTime>(lastMessageTime);
    }
    map['unread_count'] = Variable<int>(unreadCount);
    return map;
  }

  ChatThreadsCompanion toCompanion(bool nullToAbsent) {
    return ChatThreadsCompanion(
      id: Value(id),
      patientId: Value(patientId),
      doctorId: Value(doctorId),
      lastMessage: lastMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessage),
      lastMessageTime: lastMessageTime == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageTime),
      unreadCount: Value(unreadCount),
    );
  }

  factory ChatThread.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatThread(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      doctorId: serializer.fromJson<String>(json['doctorId']),
      lastMessage: serializer.fromJson<String?>(json['lastMessage']),
      lastMessageTime: serializer.fromJson<DateTime?>(json['lastMessageTime']),
      unreadCount: serializer.fromJson<int>(json['unreadCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'doctorId': serializer.toJson<String>(doctorId),
      'lastMessage': serializer.toJson<String?>(lastMessage),
      'lastMessageTime': serializer.toJson<DateTime?>(lastMessageTime),
      'unreadCount': serializer.toJson<int>(unreadCount),
    };
  }

  ChatThread copyWith(
          {String? id,
          String? patientId,
          String? doctorId,
          Value<String?> lastMessage = const Value.absent(),
          Value<DateTime?> lastMessageTime = const Value.absent(),
          int? unreadCount}) =>
      ChatThread(
        id: id ?? this.id,
        patientId: patientId ?? this.patientId,
        doctorId: doctorId ?? this.doctorId,
        lastMessage: lastMessage.present ? lastMessage.value : this.lastMessage,
        lastMessageTime: lastMessageTime.present
            ? lastMessageTime.value
            : this.lastMessageTime,
        unreadCount: unreadCount ?? this.unreadCount,
      );
  ChatThread copyWithCompanion(ChatThreadsCompanion data) {
    return ChatThread(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      doctorId: data.doctorId.present ? data.doctorId.value : this.doctorId,
      lastMessage:
          data.lastMessage.present ? data.lastMessage.value : this.lastMessage,
      lastMessageTime: data.lastMessageTime.present
          ? data.lastMessageTime.value
          : this.lastMessageTime,
      unreadCount:
          data.unreadCount.present ? data.unreadCount.value : this.unreadCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatThread(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('doctorId: $doctorId, ')
          ..write('lastMessage: $lastMessage, ')
          ..write('lastMessageTime: $lastMessageTime, ')
          ..write('unreadCount: $unreadCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, patientId, doctorId, lastMessage, lastMessageTime, unreadCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatThread &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.doctorId == this.doctorId &&
          other.lastMessage == this.lastMessage &&
          other.lastMessageTime == this.lastMessageTime &&
          other.unreadCount == this.unreadCount);
}

class ChatThreadsCompanion extends UpdateCompanion<ChatThread> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String> doctorId;
  final Value<String?> lastMessage;
  final Value<DateTime?> lastMessageTime;
  final Value<int> unreadCount;
  final Value<int> rowid;
  const ChatThreadsCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.doctorId = const Value.absent(),
    this.lastMessage = const Value.absent(),
    this.lastMessageTime = const Value.absent(),
    this.unreadCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatThreadsCompanion.insert({
    required String id,
    required String patientId,
    required String doctorId,
    this.lastMessage = const Value.absent(),
    this.lastMessageTime = const Value.absent(),
    this.unreadCount = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        patientId = Value(patientId),
        doctorId = Value(doctorId);
  static Insertable<ChatThread> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? doctorId,
    Expression<String>? lastMessage,
    Expression<DateTime>? lastMessageTime,
    Expression<int>? unreadCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (doctorId != null) 'doctor_id': doctorId,
      if (lastMessage != null) 'last_message': lastMessage,
      if (lastMessageTime != null) 'last_message_time': lastMessageTime,
      if (unreadCount != null) 'unread_count': unreadCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatThreadsCompanion copyWith(
      {Value<String>? id,
      Value<String>? patientId,
      Value<String>? doctorId,
      Value<String?>? lastMessage,
      Value<DateTime?>? lastMessageTime,
      Value<int>? unreadCount,
      Value<int>? rowid}) {
    return ChatThreadsCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      doctorId: doctorId ?? this.doctorId,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (doctorId.present) {
      map['doctor_id'] = Variable<String>(doctorId.value);
    }
    if (lastMessage.present) {
      map['last_message'] = Variable<String>(lastMessage.value);
    }
    if (lastMessageTime.present) {
      map['last_message_time'] = Variable<DateTime>(lastMessageTime.value);
    }
    if (unreadCount.present) {
      map['unread_count'] = Variable<int>(unreadCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatThreadsCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('doctorId: $doctorId, ')
          ..write('lastMessage: $lastMessage, ')
          ..write('lastMessageTime: $lastMessageTime, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChatMessagesTable extends ChatMessages
    with TableInfo<$ChatMessagesTable, ChatMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _threadIdMeta =
      const VerificationMeta('threadId');
  @override
  late final GeneratedColumn<String> threadId = GeneratedColumn<String>(
      'thread_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES chat_threads (id)'));
  static const VerificationMeta _senderIdMeta =
      const VerificationMeta('senderId');
  @override
  late final GeneratedColumn<String> senderId = GeneratedColumn<String>(
      'sender_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _receiverIdMeta =
      const VerificationMeta('receiverId');
  @override
  late final GeneratedColumn<String> receiverId = GeneratedColumn<String>(
      'receiver_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _messageTextMeta =
      const VerificationMeta('messageText');
  @override
  late final GeneratedColumn<String> messageText = GeneratedColumn<String>(
      'message_text', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _mediaUrlMeta =
      const VerificationMeta('mediaUrl');
  @override
  late final GeneratedColumn<String> mediaUrl = GeneratedColumn<String>(
      'media_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _messageTypeMeta =
      const VerificationMeta('messageType');
  @override
  late final GeneratedColumn<String> messageType = GeneratedColumn<String>(
      'message_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('text'));
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
      'is_read', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_read" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        threadId,
        senderId,
        receiverId,
        messageText,
        mediaUrl,
        messageType,
        timestamp,
        isRead
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_messages';
  @override
  VerificationContext validateIntegrity(Insertable<ChatMessage> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('thread_id')) {
      context.handle(_threadIdMeta,
          threadId.isAcceptableOrUnknown(data['thread_id']!, _threadIdMeta));
    } else if (isInserting) {
      context.missing(_threadIdMeta);
    }
    if (data.containsKey('sender_id')) {
      context.handle(_senderIdMeta,
          senderId.isAcceptableOrUnknown(data['sender_id']!, _senderIdMeta));
    } else if (isInserting) {
      context.missing(_senderIdMeta);
    }
    if (data.containsKey('receiver_id')) {
      context.handle(
          _receiverIdMeta,
          receiverId.isAcceptableOrUnknown(
              data['receiver_id']!, _receiverIdMeta));
    } else if (isInserting) {
      context.missing(_receiverIdMeta);
    }
    if (data.containsKey('message_text')) {
      context.handle(
          _messageTextMeta,
          messageText.isAcceptableOrUnknown(
              data['message_text']!, _messageTextMeta));
    } else if (isInserting) {
      context.missing(_messageTextMeta);
    }
    if (data.containsKey('media_url')) {
      context.handle(_mediaUrlMeta,
          mediaUrl.isAcceptableOrUnknown(data['media_url']!, _mediaUrlMeta));
    }
    if (data.containsKey('message_type')) {
      context.handle(
          _messageTypeMeta,
          messageType.isAcceptableOrUnknown(
              data['message_type']!, _messageTypeMeta));
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    }
    if (data.containsKey('is_read')) {
      context.handle(_isReadMeta,
          isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatMessage(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      threadId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}thread_id'])!,
      senderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sender_id'])!,
      receiverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}receiver_id'])!,
      messageText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message_text'])!,
      mediaUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}media_url']),
      messageType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message_type'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
      isRead: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_read'])!,
    );
  }

  @override
  $ChatMessagesTable createAlias(String alias) {
    return $ChatMessagesTable(attachedDatabase, alias);
  }
}

class ChatMessage extends DataClass implements Insertable<ChatMessage> {
  final String id;
  final String threadId;
  final String senderId;
  final String receiverId;
  final String messageText;
  final String? mediaUrl;
  final String messageType;
  final DateTime timestamp;
  final bool isRead;
  const ChatMessage(
      {required this.id,
      required this.threadId,
      required this.senderId,
      required this.receiverId,
      required this.messageText,
      this.mediaUrl,
      required this.messageType,
      required this.timestamp,
      required this.isRead});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['thread_id'] = Variable<String>(threadId);
    map['sender_id'] = Variable<String>(senderId);
    map['receiver_id'] = Variable<String>(receiverId);
    map['message_text'] = Variable<String>(messageText);
    if (!nullToAbsent || mediaUrl != null) {
      map['media_url'] = Variable<String>(mediaUrl);
    }
    map['message_type'] = Variable<String>(messageType);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['is_read'] = Variable<bool>(isRead);
    return map;
  }

  ChatMessagesCompanion toCompanion(bool nullToAbsent) {
    return ChatMessagesCompanion(
      id: Value(id),
      threadId: Value(threadId),
      senderId: Value(senderId),
      receiverId: Value(receiverId),
      messageText: Value(messageText),
      mediaUrl: mediaUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(mediaUrl),
      messageType: Value(messageType),
      timestamp: Value(timestamp),
      isRead: Value(isRead),
    );
  }

  factory ChatMessage.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatMessage(
      id: serializer.fromJson<String>(json['id']),
      threadId: serializer.fromJson<String>(json['threadId']),
      senderId: serializer.fromJson<String>(json['senderId']),
      receiverId: serializer.fromJson<String>(json['receiverId']),
      messageText: serializer.fromJson<String>(json['messageText']),
      mediaUrl: serializer.fromJson<String?>(json['mediaUrl']),
      messageType: serializer.fromJson<String>(json['messageType']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      isRead: serializer.fromJson<bool>(json['isRead']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'threadId': serializer.toJson<String>(threadId),
      'senderId': serializer.toJson<String>(senderId),
      'receiverId': serializer.toJson<String>(receiverId),
      'messageText': serializer.toJson<String>(messageText),
      'mediaUrl': serializer.toJson<String?>(mediaUrl),
      'messageType': serializer.toJson<String>(messageType),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'isRead': serializer.toJson<bool>(isRead),
    };
  }

  ChatMessage copyWith(
          {String? id,
          String? threadId,
          String? senderId,
          String? receiverId,
          String? messageText,
          Value<String?> mediaUrl = const Value.absent(),
          String? messageType,
          DateTime? timestamp,
          bool? isRead}) =>
      ChatMessage(
        id: id ?? this.id,
        threadId: threadId ?? this.threadId,
        senderId: senderId ?? this.senderId,
        receiverId: receiverId ?? this.receiverId,
        messageText: messageText ?? this.messageText,
        mediaUrl: mediaUrl.present ? mediaUrl.value : this.mediaUrl,
        messageType: messageType ?? this.messageType,
        timestamp: timestamp ?? this.timestamp,
        isRead: isRead ?? this.isRead,
      );
  ChatMessage copyWithCompanion(ChatMessagesCompanion data) {
    return ChatMessage(
      id: data.id.present ? data.id.value : this.id,
      threadId: data.threadId.present ? data.threadId.value : this.threadId,
      senderId: data.senderId.present ? data.senderId.value : this.senderId,
      receiverId:
          data.receiverId.present ? data.receiverId.value : this.receiverId,
      messageText:
          data.messageText.present ? data.messageText.value : this.messageText,
      mediaUrl: data.mediaUrl.present ? data.mediaUrl.value : this.mediaUrl,
      messageType:
          data.messageType.present ? data.messageType.value : this.messageType,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatMessage(')
          ..write('id: $id, ')
          ..write('threadId: $threadId, ')
          ..write('senderId: $senderId, ')
          ..write('receiverId: $receiverId, ')
          ..write('messageText: $messageText, ')
          ..write('mediaUrl: $mediaUrl, ')
          ..write('messageType: $messageType, ')
          ..write('timestamp: $timestamp, ')
          ..write('isRead: $isRead')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, threadId, senderId, receiverId,
      messageText, mediaUrl, messageType, timestamp, isRead);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatMessage &&
          other.id == this.id &&
          other.threadId == this.threadId &&
          other.senderId == this.senderId &&
          other.receiverId == this.receiverId &&
          other.messageText == this.messageText &&
          other.mediaUrl == this.mediaUrl &&
          other.messageType == this.messageType &&
          other.timestamp == this.timestamp &&
          other.isRead == this.isRead);
}

class ChatMessagesCompanion extends UpdateCompanion<ChatMessage> {
  final Value<String> id;
  final Value<String> threadId;
  final Value<String> senderId;
  final Value<String> receiverId;
  final Value<String> messageText;
  final Value<String?> mediaUrl;
  final Value<String> messageType;
  final Value<DateTime> timestamp;
  final Value<bool> isRead;
  final Value<int> rowid;
  const ChatMessagesCompanion({
    this.id = const Value.absent(),
    this.threadId = const Value.absent(),
    this.senderId = const Value.absent(),
    this.receiverId = const Value.absent(),
    this.messageText = const Value.absent(),
    this.mediaUrl = const Value.absent(),
    this.messageType = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.isRead = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatMessagesCompanion.insert({
    required String id,
    required String threadId,
    required String senderId,
    required String receiverId,
    required String messageText,
    this.mediaUrl = const Value.absent(),
    this.messageType = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.isRead = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        threadId = Value(threadId),
        senderId = Value(senderId),
        receiverId = Value(receiverId),
        messageText = Value(messageText);
  static Insertable<ChatMessage> custom({
    Expression<String>? id,
    Expression<String>? threadId,
    Expression<String>? senderId,
    Expression<String>? receiverId,
    Expression<String>? messageText,
    Expression<String>? mediaUrl,
    Expression<String>? messageType,
    Expression<DateTime>? timestamp,
    Expression<bool>? isRead,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (threadId != null) 'thread_id': threadId,
      if (senderId != null) 'sender_id': senderId,
      if (receiverId != null) 'receiver_id': receiverId,
      if (messageText != null) 'message_text': messageText,
      if (mediaUrl != null) 'media_url': mediaUrl,
      if (messageType != null) 'message_type': messageType,
      if (timestamp != null) 'timestamp': timestamp,
      if (isRead != null) 'is_read': isRead,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatMessagesCompanion copyWith(
      {Value<String>? id,
      Value<String>? threadId,
      Value<String>? senderId,
      Value<String>? receiverId,
      Value<String>? messageText,
      Value<String?>? mediaUrl,
      Value<String>? messageType,
      Value<DateTime>? timestamp,
      Value<bool>? isRead,
      Value<int>? rowid}) {
    return ChatMessagesCompanion(
      id: id ?? this.id,
      threadId: threadId ?? this.threadId,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      messageText: messageText ?? this.messageText,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      messageType: messageType ?? this.messageType,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (threadId.present) {
      map['thread_id'] = Variable<String>(threadId.value);
    }
    if (senderId.present) {
      map['sender_id'] = Variable<String>(senderId.value);
    }
    if (receiverId.present) {
      map['receiver_id'] = Variable<String>(receiverId.value);
    }
    if (messageText.present) {
      map['message_text'] = Variable<String>(messageText.value);
    }
    if (mediaUrl.present) {
      map['media_url'] = Variable<String>(mediaUrl.value);
    }
    if (messageType.present) {
      map['message_type'] = Variable<String>(messageType.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (isRead.present) {
      map['is_read'] = Variable<bool>(isRead.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatMessagesCompanion(')
          ..write('id: $id, ')
          ..write('threadId: $threadId, ')
          ..write('senderId: $senderId, ')
          ..write('receiverId: $receiverId, ')
          ..write('messageText: $messageText, ')
          ..write('mediaUrl: $mediaUrl, ')
          ..write('messageType: $messageType, ')
          ..write('timestamp: $timestamp, ')
          ..write('isRead: $isRead, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionPlansTable extends SubscriptionPlans
    with TableInfo<$SubscriptionPlansTable, SubscriptionPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
      'price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _durationMonthsMeta =
      const VerificationMeta('durationMonths');
  @override
  late final GeneratedColumn<int> durationMonths = GeneratedColumn<int>(
      'duration_months', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _featuresJsonMeta =
      const VerificationMeta('featuresJson');
  @override
  late final GeneratedColumn<String> featuresJson = GeneratedColumn<String>(
      'features_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isPopularMeta =
      const VerificationMeta('isPopular');
  @override
  late final GeneratedColumn<bool> isPopular = GeneratedColumn<bool>(
      'is_popular', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_popular" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, title, price, durationMonths, featuresJson, isPopular];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscription_plans';
  @override
  VerificationContext validateIntegrity(Insertable<SubscriptionPlan> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('duration_months')) {
      context.handle(
          _durationMonthsMeta,
          durationMonths.isAcceptableOrUnknown(
              data['duration_months']!, _durationMonthsMeta));
    } else if (isInserting) {
      context.missing(_durationMonthsMeta);
    }
    if (data.containsKey('features_json')) {
      context.handle(
          _featuresJsonMeta,
          featuresJson.isAcceptableOrUnknown(
              data['features_json']!, _featuresJsonMeta));
    } else if (isInserting) {
      context.missing(_featuresJsonMeta);
    }
    if (data.containsKey('is_popular')) {
      context.handle(_isPopularMeta,
          isPopular.isAcceptableOrUnknown(data['is_popular']!, _isPopularMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubscriptionPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionPlan(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      price: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}price'])!,
      durationMonths: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_months'])!,
      featuresJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}features_json'])!,
      isPopular: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_popular'])!,
    );
  }

  @override
  $SubscriptionPlansTable createAlias(String alias) {
    return $SubscriptionPlansTable(attachedDatabase, alias);
  }
}

class SubscriptionPlan extends DataClass
    implements Insertable<SubscriptionPlan> {
  final String id;
  final String title;
  final double price;
  final int durationMonths;
  final String featuresJson;
  final bool isPopular;
  const SubscriptionPlan(
      {required this.id,
      required this.title,
      required this.price,
      required this.durationMonths,
      required this.featuresJson,
      required this.isPopular});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['price'] = Variable<double>(price);
    map['duration_months'] = Variable<int>(durationMonths);
    map['features_json'] = Variable<String>(featuresJson);
    map['is_popular'] = Variable<bool>(isPopular);
    return map;
  }

  SubscriptionPlansCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionPlansCompanion(
      id: Value(id),
      title: Value(title),
      price: Value(price),
      durationMonths: Value(durationMonths),
      featuresJson: Value(featuresJson),
      isPopular: Value(isPopular),
    );
  }

  factory SubscriptionPlan.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionPlan(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      price: serializer.fromJson<double>(json['price']),
      durationMonths: serializer.fromJson<int>(json['durationMonths']),
      featuresJson: serializer.fromJson<String>(json['featuresJson']),
      isPopular: serializer.fromJson<bool>(json['isPopular']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'price': serializer.toJson<double>(price),
      'durationMonths': serializer.toJson<int>(durationMonths),
      'featuresJson': serializer.toJson<String>(featuresJson),
      'isPopular': serializer.toJson<bool>(isPopular),
    };
  }

  SubscriptionPlan copyWith(
          {String? id,
          String? title,
          double? price,
          int? durationMonths,
          String? featuresJson,
          bool? isPopular}) =>
      SubscriptionPlan(
        id: id ?? this.id,
        title: title ?? this.title,
        price: price ?? this.price,
        durationMonths: durationMonths ?? this.durationMonths,
        featuresJson: featuresJson ?? this.featuresJson,
        isPopular: isPopular ?? this.isPopular,
      );
  SubscriptionPlan copyWithCompanion(SubscriptionPlansCompanion data) {
    return SubscriptionPlan(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      price: data.price.present ? data.price.value : this.price,
      durationMonths: data.durationMonths.present
          ? data.durationMonths.value
          : this.durationMonths,
      featuresJson: data.featuresJson.present
          ? data.featuresJson.value
          : this.featuresJson,
      isPopular: data.isPopular.present ? data.isPopular.value : this.isPopular,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionPlan(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('price: $price, ')
          ..write('durationMonths: $durationMonths, ')
          ..write('featuresJson: $featuresJson, ')
          ..write('isPopular: $isPopular')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, price, durationMonths, featuresJson, isPopular);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionPlan &&
          other.id == this.id &&
          other.title == this.title &&
          other.price == this.price &&
          other.durationMonths == this.durationMonths &&
          other.featuresJson == this.featuresJson &&
          other.isPopular == this.isPopular);
}

class SubscriptionPlansCompanion extends UpdateCompanion<SubscriptionPlan> {
  final Value<String> id;
  final Value<String> title;
  final Value<double> price;
  final Value<int> durationMonths;
  final Value<String> featuresJson;
  final Value<bool> isPopular;
  final Value<int> rowid;
  const SubscriptionPlansCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.price = const Value.absent(),
    this.durationMonths = const Value.absent(),
    this.featuresJson = const Value.absent(),
    this.isPopular = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionPlansCompanion.insert({
    required String id,
    required String title,
    required double price,
    required int durationMonths,
    required String featuresJson,
    this.isPopular = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        price = Value(price),
        durationMonths = Value(durationMonths),
        featuresJson = Value(featuresJson);
  static Insertable<SubscriptionPlan> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<double>? price,
    Expression<int>? durationMonths,
    Expression<String>? featuresJson,
    Expression<bool>? isPopular,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (price != null) 'price': price,
      if (durationMonths != null) 'duration_months': durationMonths,
      if (featuresJson != null) 'features_json': featuresJson,
      if (isPopular != null) 'is_popular': isPopular,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionPlansCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<double>? price,
      Value<int>? durationMonths,
      Value<String>? featuresJson,
      Value<bool>? isPopular,
      Value<int>? rowid}) {
    return SubscriptionPlansCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      durationMonths: durationMonths ?? this.durationMonths,
      featuresJson: featuresJson ?? this.featuresJson,
      isPopular: isPopular ?? this.isPopular,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (durationMonths.present) {
      map['duration_months'] = Variable<int>(durationMonths.value);
    }
    if (featuresJson.present) {
      map['features_json'] = Variable<String>(featuresJson.value);
    }
    if (isPopular.present) {
      map['is_popular'] = Variable<bool>(isPopular.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionPlansCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('price: $price, ')
          ..write('durationMonths: $durationMonths, ')
          ..write('featuresJson: $featuresJson, ')
          ..write('isPopular: $isPopular, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserSubscriptionsTable extends UserSubscriptions
    with TableInfo<$UserSubscriptionsTable, UserSubscription> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSubscriptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
      'plan_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES subscription_plans (id)'));
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
      'end_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [id, userId, planId, startDate, endDate, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_subscriptions';
  @override
  VerificationContext validateIntegrity(Insertable<UserSubscription> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(_planIdMeta,
          planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta));
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserSubscription map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserSubscription(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      planId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}plan_id'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_date'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
    );
  }

  @override
  $UserSubscriptionsTable createAlias(String alias) {
    return $UserSubscriptionsTable(attachedDatabase, alias);
  }
}

class UserSubscription extends DataClass
    implements Insertable<UserSubscription> {
  final String id;
  final String userId;
  final String planId;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;
  const UserSubscription(
      {required this.id,
      required this.userId,
      required this.planId,
      required this.startDate,
      required this.endDate,
      required this.isActive});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['plan_id'] = Variable<String>(planId);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  UserSubscriptionsCompanion toCompanion(bool nullToAbsent) {
    return UserSubscriptionsCompanion(
      id: Value(id),
      userId: Value(userId),
      planId: Value(planId),
      startDate: Value(startDate),
      endDate: Value(endDate),
      isActive: Value(isActive),
    );
  }

  factory UserSubscription.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserSubscription(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      planId: serializer.fromJson<String>(json['planId']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'planId': serializer.toJson<String>(planId),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  UserSubscription copyWith(
          {String? id,
          String? userId,
          String? planId,
          DateTime? startDate,
          DateTime? endDate,
          bool? isActive}) =>
      UserSubscription(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        planId: planId ?? this.planId,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        isActive: isActive ?? this.isActive,
      );
  UserSubscription copyWithCompanion(UserSubscriptionsCompanion data) {
    return UserSubscription(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      planId: data.planId.present ? data.planId.value : this.planId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserSubscription(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('planId: $planId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, userId, planId, startDate, endDate, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserSubscription &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.planId == this.planId &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.isActive == this.isActive);
}

class UserSubscriptionsCompanion extends UpdateCompanion<UserSubscription> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> planId;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<bool> isActive;
  final Value<int> rowid;
  const UserSubscriptionsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.planId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserSubscriptionsCompanion.insert({
    required String id,
    required String userId,
    required String planId,
    required DateTime startDate,
    required DateTime endDate,
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        planId = Value(planId),
        startDate = Value(startDate),
        endDate = Value(endDate);
  static Insertable<UserSubscription> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? planId,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<bool>? isActive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (planId != null) 'plan_id': planId,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (isActive != null) 'is_active': isActive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserSubscriptionsCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String>? planId,
      Value<DateTime>? startDate,
      Value<DateTime>? endDate,
      Value<bool>? isActive,
      Value<int>? rowid}) {
    return UserSubscriptionsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      planId: planId ?? this.planId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSubscriptionsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('planId: $planId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isActive: $isActive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotificationsTable extends Notifications
    with TableInfo<$NotificationsTable, Notification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES users (id)'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notificationTypeMeta =
      const VerificationMeta('notificationType');
  @override
  late final GeneratedColumn<String> notificationType = GeneratedColumn<String>(
      'notification_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
      'is_read', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_read" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userId,
        title,
        body,
        notificationType,
        isRead,
        payloadJson,
        timestamp
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notifications';
  @override
  VerificationContext validateIntegrity(Insertable<Notification> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('notification_type')) {
      context.handle(
          _notificationTypeMeta,
          notificationType.isAcceptableOrUnknown(
              data['notification_type']!, _notificationTypeMeta));
    } else if (isInserting) {
      context.missing(_notificationTypeMeta);
    }
    if (data.containsKey('is_read')) {
      context.handle(_isReadMeta,
          isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta));
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Notification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Notification(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      notificationType: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}notification_type'])!,
      isRead: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_read'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json']),
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
    );
  }

  @override
  $NotificationsTable createAlias(String alias) {
    return $NotificationsTable(attachedDatabase, alias);
  }
}

class Notification extends DataClass implements Insertable<Notification> {
  final String id;
  final String userId;
  final String title;
  final String body;
  final String notificationType;
  final bool isRead;
  final String? payloadJson;
  final DateTime timestamp;
  const Notification(
      {required this.id,
      required this.userId,
      required this.title,
      required this.body,
      required this.notificationType,
      required this.isRead,
      this.payloadJson,
      required this.timestamp});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['notification_type'] = Variable<String>(notificationType);
    map['is_read'] = Variable<bool>(isRead);
    if (!nullToAbsent || payloadJson != null) {
      map['payload_json'] = Variable<String>(payloadJson);
    }
    map['timestamp'] = Variable<DateTime>(timestamp);
    return map;
  }

  NotificationsCompanion toCompanion(bool nullToAbsent) {
    return NotificationsCompanion(
      id: Value(id),
      userId: Value(userId),
      title: Value(title),
      body: Value(body),
      notificationType: Value(notificationType),
      isRead: Value(isRead),
      payloadJson: payloadJson == null && nullToAbsent
          ? const Value.absent()
          : Value(payloadJson),
      timestamp: Value(timestamp),
    );
  }

  factory Notification.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Notification(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      notificationType: serializer.fromJson<String>(json['notificationType']),
      isRead: serializer.fromJson<bool>(json['isRead']),
      payloadJson: serializer.fromJson<String?>(json['payloadJson']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'notificationType': serializer.toJson<String>(notificationType),
      'isRead': serializer.toJson<bool>(isRead),
      'payloadJson': serializer.toJson<String?>(payloadJson),
      'timestamp': serializer.toJson<DateTime>(timestamp),
    };
  }

  Notification copyWith(
          {String? id,
          String? userId,
          String? title,
          String? body,
          String? notificationType,
          bool? isRead,
          Value<String?> payloadJson = const Value.absent(),
          DateTime? timestamp}) =>
      Notification(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        title: title ?? this.title,
        body: body ?? this.body,
        notificationType: notificationType ?? this.notificationType,
        isRead: isRead ?? this.isRead,
        payloadJson: payloadJson.present ? payloadJson.value : this.payloadJson,
        timestamp: timestamp ?? this.timestamp,
      );
  Notification copyWithCompanion(NotificationsCompanion data) {
    return Notification(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      notificationType: data.notificationType.present
          ? data.notificationType.value
          : this.notificationType,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Notification(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('notificationType: $notificationType, ')
          ..write('isRead: $isRead, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, title, body, notificationType,
      isRead, payloadJson, timestamp);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Notification &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.title == this.title &&
          other.body == this.body &&
          other.notificationType == this.notificationType &&
          other.isRead == this.isRead &&
          other.payloadJson == this.payloadJson &&
          other.timestamp == this.timestamp);
}

class NotificationsCompanion extends UpdateCompanion<Notification> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> title;
  final Value<String> body;
  final Value<String> notificationType;
  final Value<bool> isRead;
  final Value<String?> payloadJson;
  final Value<DateTime> timestamp;
  final Value<int> rowid;
  const NotificationsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.notificationType = const Value.absent(),
    this.isRead = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotificationsCompanion.insert({
    required String id,
    required String userId,
    required String title,
    required String body,
    required String notificationType,
    this.isRead = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        title = Value(title),
        body = Value(body),
        notificationType = Value(notificationType);
  static Insertable<Notification> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? notificationType,
    Expression<bool>? isRead,
    Expression<String>? payloadJson,
    Expression<DateTime>? timestamp,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (notificationType != null) 'notification_type': notificationType,
      if (isRead != null) 'is_read': isRead,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (timestamp != null) 'timestamp': timestamp,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotificationsCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String>? title,
      Value<String>? body,
      Value<String>? notificationType,
      Value<bool>? isRead,
      Value<String?>? payloadJson,
      Value<DateTime>? timestamp,
      Value<int>? rowid}) {
    return NotificationsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      notificationType: notificationType ?? this.notificationType,
      isRead: isRead ?? this.isRead,
      payloadJson: payloadJson ?? this.payloadJson,
      timestamp: timestamp ?? this.timestamp,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (notificationType.present) {
      map['notification_type'] = Variable<String>(notificationType.value);
    }
    if (isRead.present) {
      map['is_read'] = Variable<bool>(isRead.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('notificationType: $notificationType, ')
          ..write('isRead: $isRead, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('timestamp: $timestamp, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
      'action', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<String> target = GeneratedColumn<String>(
      'target', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _detailsMeta =
      const VerificationMeta('details');
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
      'details', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, userId, action, target, timestamp, details];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(Insertable<AuditLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('action')) {
      context.handle(_actionMeta,
          action.isAcceptableOrUnknown(data['action']!, _actionMeta));
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('target')) {
      context.handle(_targetMeta,
          target.isAcceptableOrUnknown(data['target']!, _targetMeta));
    } else if (isInserting) {
      context.missing(_targetMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    }
    if (data.containsKey('details')) {
      context.handle(_detailsMeta,
          details.isAcceptableOrUnknown(data['details']!, _detailsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id']),
      action: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}action'])!,
      target: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}target'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
      details: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}details']),
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final String id;
  final String? userId;
  final String action;
  final String target;
  final DateTime timestamp;
  final String? details;
  const AuditLog(
      {required this.id,
      this.userId,
      required this.action,
      required this.target,
      required this.timestamp,
      this.details});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['action'] = Variable<String>(action);
    map['target'] = Variable<String>(target);
    map['timestamp'] = Variable<DateTime>(timestamp);
    if (!nullToAbsent || details != null) {
      map['details'] = Variable<String>(details);
    }
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      userId:
          userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      action: Value(action),
      target: Value(target),
      timestamp: Value(timestamp),
      details: details == null && nullToAbsent
          ? const Value.absent()
          : Value(details),
    );
  }

  factory AuditLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String?>(json['userId']),
      action: serializer.fromJson<String>(json['action']),
      target: serializer.fromJson<String>(json['target']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      details: serializer.fromJson<String?>(json['details']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String?>(userId),
      'action': serializer.toJson<String>(action),
      'target': serializer.toJson<String>(target),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'details': serializer.toJson<String?>(details),
    };
  }

  AuditLog copyWith(
          {String? id,
          Value<String?> userId = const Value.absent(),
          String? action,
          String? target,
          DateTime? timestamp,
          Value<String?> details = const Value.absent()}) =>
      AuditLog(
        id: id ?? this.id,
        userId: userId.present ? userId.value : this.userId,
        action: action ?? this.action,
        target: target ?? this.target,
        timestamp: timestamp ?? this.timestamp,
        details: details.present ? details.value : this.details,
      );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      action: data.action.present ? data.action.value : this.action,
      target: data.target.present ? data.target.value : this.target,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      details: data.details.present ? data.details.value : this.details,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('action: $action, ')
          ..write('target: $target, ')
          ..write('timestamp: $timestamp, ')
          ..write('details: $details')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, userId, action, target, timestamp, details);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.action == this.action &&
          other.target == this.target &&
          other.timestamp == this.timestamp &&
          other.details == this.details);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<String> id;
  final Value<String?> userId;
  final Value<String> action;
  final Value<String> target;
  final Value<DateTime> timestamp;
  final Value<String?> details;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.action = const Value.absent(),
    this.target = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.details = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    required String id,
    this.userId = const Value.absent(),
    required String action,
    required String target,
    this.timestamp = const Value.absent(),
    this.details = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        action = Value(action),
        target = Value(target);
  static Insertable<AuditLog> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? action,
    Expression<String>? target,
    Expression<DateTime>? timestamp,
    Expression<String>? details,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (action != null) 'action': action,
      if (target != null) 'target': target,
      if (timestamp != null) 'timestamp': timestamp,
      if (details != null) 'details': details,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? userId,
      Value<String>? action,
      Value<String>? target,
      Value<DateTime>? timestamp,
      Value<String?>? details,
      Value<int>? rowid}) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      action: action ?? this.action,
      target: target ?? this.target,
      timestamp: timestamp ?? this.timestamp,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (target.present) {
      map['target'] = Variable<String>(target.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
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
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('action: $action, ')
          ..write('target: $target, ')
          ..write('timestamp: $timestamp, ')
          ..write('details: $details, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(Insertable<AppSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String key;
  final String value;
  const AppSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      key: Value(key),
      value: Value(value),
    );
  }

  factory AppSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSetting copyWith({String? key, String? value}) => AppSetting(
        key: key ?? this.key,
        value: value ?? this.value,
      );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<AppSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith(
      {Value<String>? key, Value<String>? value, Value<int>? rowid}) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $PatientProfilesTable patientProfiles =
      $PatientProfilesTable(this);
  late final $DoctorProfilesTable doctorProfiles = $DoctorProfilesTable(this);
  late final $DeliveryPartnerProfilesTable deliveryPartnerProfiles =
      $DeliveryPartnerProfilesTable(this);
  late final $DoctorSchedulesTable doctorSchedules =
      $DoctorSchedulesTable(this);
  late final $DoctorBlockedDatesTable doctorBlockedDates =
      $DoctorBlockedDatesTable(this);
  late final $AppointmentsTable appointments = $AppointmentsTable(this);
  late final $PrescriptionsTable prescriptions = $PrescriptionsTable(this);
  late final $PrescriptionItemsTable prescriptionItems =
      $PrescriptionItemsTable(this);
  late final $MedicinesTable medicines = $MedicinesTable(this);
  late final $PharmacyOrdersTable pharmacyOrders = $PharmacyOrdersTable(this);
  late final $PharmacyOrderItemsTable pharmacyOrderItems =
      $PharmacyOrderItemsTable(this);
  late final $DeliveriesTable deliveries = $DeliveriesTable(this);
  late final $DeliveryStatusLogsTable deliveryStatusLogs =
      $DeliveryStatusLogsTable(this);
  late final $LabsTable labs = $LabsTable(this);
  late final $LabTestsTable labTests = $LabTestsTable(this);
  late final $LabOrdersTable labOrders = $LabOrdersTable(this);
  late final $LabOrderItemsTable labOrderItems = $LabOrderItemsTable(this);
  late final $LabReportsTable labReports = $LabReportsTable(this);
  late final $AmbulanceRequestsTable ambulanceRequests =
      $AmbulanceRequestsTable(this);
  late final $ChatThreadsTable chatThreads = $ChatThreadsTable(this);
  late final $ChatMessagesTable chatMessages = $ChatMessagesTable(this);
  late final $SubscriptionPlansTable subscriptionPlans =
      $SubscriptionPlansTable(this);
  late final $UserSubscriptionsTable userSubscriptions =
      $UserSubscriptionsTable(this);
  late final $NotificationsTable notifications = $NotificationsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final UserDao userDao = UserDao(this as AppDatabase);
  late final AppointmentDao appointmentDao =
      AppointmentDao(this as AppDatabase);
  late final PrescriptionDao prescriptionDao =
      PrescriptionDao(this as AppDatabase);
  late final PharmacyDao pharmacyDao = PharmacyDao(this as AppDatabase);
  late final DeliveryDao deliveryDao = DeliveryDao(this as AppDatabase);
  late final LabDao labDao = LabDao(this as AppDatabase);
  late final AmbulanceDao ambulanceDao = AmbulanceDao(this as AppDatabase);
  late final ChatDao chatDao = ChatDao(this as AppDatabase);
  late final NotificationDao notificationDao =
      NotificationDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        users,
        patientProfiles,
        doctorProfiles,
        deliveryPartnerProfiles,
        doctorSchedules,
        doctorBlockedDates,
        appointments,
        prescriptions,
        prescriptionItems,
        medicines,
        pharmacyOrders,
        pharmacyOrderItems,
        deliveries,
        deliveryStatusLogs,
        labs,
        labTests,
        labOrders,
        labOrderItems,
        labReports,
        ambulanceRequests,
        chatThreads,
        chatMessages,
        subscriptionPlans,
        userSubscriptions,
        notifications,
        auditLogs,
        appSettings
      ];
}

typedef $$UsersTableCreateCompanionBuilder = UsersCompanion Function({
  required String id,
  required String fullName,
  required String email,
  required String phoneNumber,
  required String role,
  Value<String?> avatarUrl,
  Value<bool> isVerified,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$UsersTableUpdateCompanionBuilder = UsersCompanion Function({
  Value<String> id,
  Value<String> fullName,
  Value<String> email,
  Value<String> phoneNumber,
  Value<String> role,
  Value<String?> avatarUrl,
  Value<bool> isVerified,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$UsersTableReferences
    extends BaseReferences<_$AppDatabase, $UsersTable, User> {
  $$UsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PatientProfilesTable, List<PatientProfile>>
      _patientProfilesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.patientProfiles,
              aliasName:
                  $_aliasNameGenerator(db.users.id, db.patientProfiles.userId));

  $$PatientProfilesTableProcessedTableManager get patientProfilesRefs {
    final manager =
        $$PatientProfilesTableTableManager($_db, $_db.patientProfiles)
            .filter((f) => f.userId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_patientProfilesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DoctorProfilesTable, List<DoctorProfile>>
      _doctorProfilesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.doctorProfiles,
              aliasName:
                  $_aliasNameGenerator(db.users.id, db.doctorProfiles.userId));

  $$DoctorProfilesTableProcessedTableManager get doctorProfilesRefs {
    final manager = $$DoctorProfilesTableTableManager($_db, $_db.doctorProfiles)
        .filter((f) => f.userId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_doctorProfilesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DeliveryPartnerProfilesTable,
      List<DeliveryPartnerProfile>> _deliveryPartnerProfilesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.deliveryPartnerProfiles,
          aliasName: $_aliasNameGenerator(
              db.users.id, db.deliveryPartnerProfiles.userId));

  $$DeliveryPartnerProfilesTableProcessedTableManager
      get deliveryPartnerProfilesRefs {
    final manager = $$DeliveryPartnerProfilesTableTableManager(
            $_db, $_db.deliveryPartnerProfiles)
        .filter((f) => f.userId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_deliveryPartnerProfilesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AppointmentsTable, List<Appointment>>
      _appointmentsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.appointments,
              aliasName:
                  $_aliasNameGenerator(db.users.id, db.appointments.patientId));

  $$AppointmentsTableProcessedTableManager get appointmentsRefs {
    final manager = $$AppointmentsTableTableManager($_db, $_db.appointments)
        .filter((f) => f.patientId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_appointmentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PrescriptionsTable, List<Prescription>>
      _prescriptionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.prescriptions,
              aliasName: $_aliasNameGenerator(
                  db.users.id, db.prescriptions.patientId));

  $$PrescriptionsTableProcessedTableManager get prescriptionsRefs {
    final manager = $$PrescriptionsTableTableManager($_db, $_db.prescriptions)
        .filter((f) => f.patientId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_prescriptionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PharmacyOrdersTable, List<PharmacyOrder>>
      _pharmacyOrdersRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.pharmacyOrders,
              aliasName: $_aliasNameGenerator(
                  db.users.id, db.pharmacyOrders.patientId));

  $$PharmacyOrdersTableProcessedTableManager get pharmacyOrdersRefs {
    final manager = $$PharmacyOrdersTableTableManager($_db, $_db.pharmacyOrders)
        .filter((f) => f.patientId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_pharmacyOrdersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$LabOrdersTable, List<LabOrder>>
      _labOrdersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.labOrders,
          aliasName: $_aliasNameGenerator(db.users.id, db.labOrders.patientId));

  $$LabOrdersTableProcessedTableManager get labOrdersRefs {
    final manager = $$LabOrdersTableTableManager($_db, $_db.labOrders)
        .filter((f) => f.patientId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_labOrdersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AmbulanceRequestsTable, List<AmbulanceRequest>>
      _ambulanceRequestsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.ambulanceRequests,
              aliasName: $_aliasNameGenerator(
                  db.users.id, db.ambulanceRequests.patientId));

  $$AmbulanceRequestsTableProcessedTableManager get ambulanceRequestsRefs {
    final manager =
        $$AmbulanceRequestsTableTableManager($_db, $_db.ambulanceRequests)
            .filter((f) => f.patientId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_ambulanceRequestsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ChatThreadsTable, List<ChatThread>>
      _chatThreadsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.chatThreads,
              aliasName:
                  $_aliasNameGenerator(db.users.id, db.chatThreads.patientId));

  $$ChatThreadsTableProcessedTableManager get chatThreadsRefs {
    final manager = $$ChatThreadsTableTableManager($_db, $_db.chatThreads)
        .filter((f) => f.patientId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_chatThreadsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$UserSubscriptionsTable, List<UserSubscription>>
      _userSubscriptionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.userSubscriptions,
              aliasName: $_aliasNameGenerator(
                  db.users.id, db.userSubscriptions.userId));

  $$UserSubscriptionsTableProcessedTableManager get userSubscriptionsRefs {
    final manager =
        $$UserSubscriptionsTableTableManager($_db, $_db.userSubscriptions)
            .filter((f) => f.userId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_userSubscriptionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$NotificationsTable, List<Notification>>
      _notificationsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.notifications,
              aliasName:
                  $_aliasNameGenerator(db.users.id, db.notifications.userId));

  $$NotificationsTableProcessedTableManager get notificationsRefs {
    final manager = $$NotificationsTableTableManager($_db, $_db.notifications)
        .filter((f) => f.userId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_notificationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phoneNumber => $composableBuilder(
      column: $table.phoneNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatarUrl => $composableBuilder(
      column: $table.avatarUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isVerified => $composableBuilder(
      column: $table.isVerified, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> patientProfilesRefs(
      Expression<bool> Function($$PatientProfilesTableFilterComposer f) f) {
    final $$PatientProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.patientProfiles,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientProfilesTableFilterComposer(
              $db: $db,
              $table: $db.patientProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> doctorProfilesRefs(
      Expression<bool> Function($$DoctorProfilesTableFilterComposer f) f) {
    final $$DoctorProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableFilterComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> deliveryPartnerProfilesRefs(
      Expression<bool> Function($$DeliveryPartnerProfilesTableFilterComposer f)
          f) {
    final $$DeliveryPartnerProfilesTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.deliveryPartnerProfiles,
            getReferencedColumn: (t) => t.userId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DeliveryPartnerProfilesTableFilterComposer(
                  $db: $db,
                  $table: $db.deliveryPartnerProfiles,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> appointmentsRefs(
      Expression<bool> Function($$AppointmentsTableFilterComposer f) f) {
    final $$AppointmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.appointments,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AppointmentsTableFilterComposer(
              $db: $db,
              $table: $db.appointments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> prescriptionsRefs(
      Expression<bool> Function($$PrescriptionsTableFilterComposer f) f) {
    final $$PrescriptionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescriptions,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescriptionsTableFilterComposer(
              $db: $db,
              $table: $db.prescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> pharmacyOrdersRefs(
      Expression<bool> Function($$PharmacyOrdersTableFilterComposer f) f) {
    final $$PharmacyOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.pharmacyOrders,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrdersTableFilterComposer(
              $db: $db,
              $table: $db.pharmacyOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> labOrdersRefs(
      Expression<bool> Function($$LabOrdersTableFilterComposer f) f) {
    final $$LabOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableFilterComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> ambulanceRequestsRefs(
      Expression<bool> Function($$AmbulanceRequestsTableFilterComposer f) f) {
    final $$AmbulanceRequestsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ambulanceRequests,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AmbulanceRequestsTableFilterComposer(
              $db: $db,
              $table: $db.ambulanceRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> chatThreadsRefs(
      Expression<bool> Function($$ChatThreadsTableFilterComposer f) f) {
    final $$ChatThreadsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.chatThreads,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatThreadsTableFilterComposer(
              $db: $db,
              $table: $db.chatThreads,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> userSubscriptionsRefs(
      Expression<bool> Function($$UserSubscriptionsTableFilterComposer f) f) {
    final $$UserSubscriptionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userSubscriptions,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserSubscriptionsTableFilterComposer(
              $db: $db,
              $table: $db.userSubscriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> notificationsRefs(
      Expression<bool> Function($$NotificationsTableFilterComposer f) f) {
    final $$NotificationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.notifications,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NotificationsTableFilterComposer(
              $db: $db,
              $table: $db.notifications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
      column: $table.phoneNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
      column: $table.avatarUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isVerified => $composableBuilder(
      column: $table.isVerified, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
      column: $table.phoneNumber, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<bool> get isVerified => $composableBuilder(
      column: $table.isVerified, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> patientProfilesRefs<T extends Object>(
      Expression<T> Function($$PatientProfilesTableAnnotationComposer a) f) {
    final $$PatientProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.patientProfiles,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PatientProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.patientProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> doctorProfilesRefs<T extends Object>(
      Expression<T> Function($$DoctorProfilesTableAnnotationComposer a) f) {
    final $$DoctorProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> deliveryPartnerProfilesRefs<T extends Object>(
      Expression<T> Function($$DeliveryPartnerProfilesTableAnnotationComposer a)
          f) {
    final $$DeliveryPartnerProfilesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.deliveryPartnerProfiles,
            getReferencedColumn: (t) => t.userId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DeliveryPartnerProfilesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.deliveryPartnerProfiles,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> appointmentsRefs<T extends Object>(
      Expression<T> Function($$AppointmentsTableAnnotationComposer a) f) {
    final $$AppointmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.appointments,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AppointmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.appointments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> prescriptionsRefs<T extends Object>(
      Expression<T> Function($$PrescriptionsTableAnnotationComposer a) f) {
    final $$PrescriptionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescriptions,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescriptionsTableAnnotationComposer(
              $db: $db,
              $table: $db.prescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> pharmacyOrdersRefs<T extends Object>(
      Expression<T> Function($$PharmacyOrdersTableAnnotationComposer a) f) {
    final $$PharmacyOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.pharmacyOrders,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.pharmacyOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> labOrdersRefs<T extends Object>(
      Expression<T> Function($$LabOrdersTableAnnotationComposer a) f) {
    final $$LabOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> ambulanceRequestsRefs<T extends Object>(
      Expression<T> Function($$AmbulanceRequestsTableAnnotationComposer a) f) {
    final $$AmbulanceRequestsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.ambulanceRequests,
            getReferencedColumn: (t) => t.patientId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AmbulanceRequestsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.ambulanceRequests,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> chatThreadsRefs<T extends Object>(
      Expression<T> Function($$ChatThreadsTableAnnotationComposer a) f) {
    final $$ChatThreadsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.chatThreads,
        getReferencedColumn: (t) => t.patientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatThreadsTableAnnotationComposer(
              $db: $db,
              $table: $db.chatThreads,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> userSubscriptionsRefs<T extends Object>(
      Expression<T> Function($$UserSubscriptionsTableAnnotationComposer a) f) {
    final $$UserSubscriptionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.userSubscriptions,
            getReferencedColumn: (t) => t.userId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$UserSubscriptionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.userSubscriptions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> notificationsRefs<T extends Object>(
      Expression<T> Function($$NotificationsTableAnnotationComposer a) f) {
    final $$NotificationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.notifications,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NotificationsTableAnnotationComposer(
              $db: $db,
              $table: $db.notifications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UsersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UsersTable,
    User,
    $$UsersTableFilterComposer,
    $$UsersTableOrderingComposer,
    $$UsersTableAnnotationComposer,
    $$UsersTableCreateCompanionBuilder,
    $$UsersTableUpdateCompanionBuilder,
    (User, $$UsersTableReferences),
    User,
    PrefetchHooks Function(
        {bool patientProfilesRefs,
        bool doctorProfilesRefs,
        bool deliveryPartnerProfilesRefs,
        bool appointmentsRefs,
        bool prescriptionsRefs,
        bool pharmacyOrdersRefs,
        bool labOrdersRefs,
        bool ambulanceRequestsRefs,
        bool chatThreadsRefs,
        bool userSubscriptionsRefs,
        bool notificationsRefs})> {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> fullName = const Value.absent(),
            Value<String> email = const Value.absent(),
            Value<String> phoneNumber = const Value.absent(),
            Value<String> role = const Value.absent(),
            Value<String?> avatarUrl = const Value.absent(),
            Value<bool> isVerified = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UsersCompanion(
            id: id,
            fullName: fullName,
            email: email,
            phoneNumber: phoneNumber,
            role: role,
            avatarUrl: avatarUrl,
            isVerified: isVerified,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String fullName,
            required String email,
            required String phoneNumber,
            required String role,
            Value<String?> avatarUrl = const Value.absent(),
            Value<bool> isVerified = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UsersCompanion.insert(
            id: id,
            fullName: fullName,
            email: email,
            phoneNumber: phoneNumber,
            role: role,
            avatarUrl: avatarUrl,
            isVerified: isVerified,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$UsersTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {patientProfilesRefs = false,
              doctorProfilesRefs = false,
              deliveryPartnerProfilesRefs = false,
              appointmentsRefs = false,
              prescriptionsRefs = false,
              pharmacyOrdersRefs = false,
              labOrdersRefs = false,
              ambulanceRequestsRefs = false,
              chatThreadsRefs = false,
              userSubscriptionsRefs = false,
              notificationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (patientProfilesRefs) db.patientProfiles,
                if (doctorProfilesRefs) db.doctorProfiles,
                if (deliveryPartnerProfilesRefs) db.deliveryPartnerProfiles,
                if (appointmentsRefs) db.appointments,
                if (prescriptionsRefs) db.prescriptions,
                if (pharmacyOrdersRefs) db.pharmacyOrders,
                if (labOrdersRefs) db.labOrders,
                if (ambulanceRequestsRefs) db.ambulanceRequests,
                if (chatThreadsRefs) db.chatThreads,
                if (userSubscriptionsRefs) db.userSubscriptions,
                if (notificationsRefs) db.notifications
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (patientProfilesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$UsersTableReferences
                            ._patientProfilesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .patientProfilesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.userId == item.id),
                        typedResults: items),
                  if (doctorProfilesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$UsersTableReferences._doctorProfilesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .doctorProfilesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.userId == item.id),
                        typedResults: items),
                  if (deliveryPartnerProfilesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$UsersTableReferences
                            ._deliveryPartnerProfilesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .deliveryPartnerProfilesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.userId == item.id),
                        typedResults: items),
                  if (appointmentsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$UsersTableReferences._appointmentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .appointmentsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.patientId == item.id),
                        typedResults: items),
                  if (prescriptionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$UsersTableReferences._prescriptionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .prescriptionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.patientId == item.id),
                        typedResults: items),
                  if (pharmacyOrdersRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$UsersTableReferences._pharmacyOrdersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .pharmacyOrdersRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.patientId == item.id),
                        typedResults: items),
                  if (labOrdersRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$UsersTableReferences._labOrdersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0).labOrdersRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.patientId == item.id),
                        typedResults: items),
                  if (ambulanceRequestsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$UsersTableReferences
                            ._ambulanceRequestsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .ambulanceRequestsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.patientId == item.id),
                        typedResults: items),
                  if (chatThreadsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$UsersTableReferences._chatThreadsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .chatThreadsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.patientId == item.id),
                        typedResults: items),
                  if (userSubscriptionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$UsersTableReferences
                            ._userSubscriptionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .userSubscriptionsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.userId == item.id),
                        typedResults: items),
                  if (notificationsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$UsersTableReferences._notificationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .notificationsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.userId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$UsersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UsersTable,
    User,
    $$UsersTableFilterComposer,
    $$UsersTableOrderingComposer,
    $$UsersTableAnnotationComposer,
    $$UsersTableCreateCompanionBuilder,
    $$UsersTableUpdateCompanionBuilder,
    (User, $$UsersTableReferences),
    User,
    PrefetchHooks Function(
        {bool patientProfilesRefs,
        bool doctorProfilesRefs,
        bool deliveryPartnerProfilesRefs,
        bool appointmentsRefs,
        bool prescriptionsRefs,
        bool pharmacyOrdersRefs,
        bool labOrdersRefs,
        bool ambulanceRequestsRefs,
        bool chatThreadsRefs,
        bool userSubscriptionsRefs,
        bool notificationsRefs})>;
typedef $$PatientProfilesTableCreateCompanionBuilder = PatientProfilesCompanion
    Function({
  required String id,
  required String userId,
  Value<int?> age,
  Value<String?> gender,
  Value<String?> bloodGroup,
  Value<String?> address,
  Value<String?> emergencyContact,
  Value<String?> medicalHistorySummary,
  Value<int> rowid,
});
typedef $$PatientProfilesTableUpdateCompanionBuilder = PatientProfilesCompanion
    Function({
  Value<String> id,
  Value<String> userId,
  Value<int?> age,
  Value<String?> gender,
  Value<String?> bloodGroup,
  Value<String?> address,
  Value<String?> emergencyContact,
  Value<String?> medicalHistorySummary,
  Value<int> rowid,
});

final class $$PatientProfilesTableReferences extends BaseReferences<
    _$AppDatabase, $PatientProfilesTable, PatientProfile> {
  $$PatientProfilesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) => db.users.createAlias(
      $_aliasNameGenerator(db.patientProfiles.userId, db.users.id));

  $$UsersTableProcessedTableManager get userId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.userId));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PatientProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $PatientProfilesTable> {
  $$PatientProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gender => $composableBuilder(
      column: $table.gender, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bloodGroup => $composableBuilder(
      column: $table.bloodGroup, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get emergencyContact => $composableBuilder(
      column: $table.emergencyContact,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get medicalHistorySummary => $composableBuilder(
      column: $table.medicalHistorySummary,
      builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PatientProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $PatientProfilesTable> {
  $$PatientProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gender => $composableBuilder(
      column: $table.gender, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bloodGroup => $composableBuilder(
      column: $table.bloodGroup, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get emergencyContact => $composableBuilder(
      column: $table.emergencyContact,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get medicalHistorySummary => $composableBuilder(
      column: $table.medicalHistorySummary,
      builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PatientProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PatientProfilesTable> {
  $$PatientProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get bloodGroup => $composableBuilder(
      column: $table.bloodGroup, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get emergencyContact => $composableBuilder(
      column: $table.emergencyContact, builder: (column) => column);

  GeneratedColumn<String> get medicalHistorySummary => $composableBuilder(
      column: $table.medicalHistorySummary, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PatientProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PatientProfilesTable,
    PatientProfile,
    $$PatientProfilesTableFilterComposer,
    $$PatientProfilesTableOrderingComposer,
    $$PatientProfilesTableAnnotationComposer,
    $$PatientProfilesTableCreateCompanionBuilder,
    $$PatientProfilesTableUpdateCompanionBuilder,
    (PatientProfile, $$PatientProfilesTableReferences),
    PatientProfile,
    PrefetchHooks Function({bool userId})> {
  $$PatientProfilesTableTableManager(
      _$AppDatabase db, $PatientProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PatientProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PatientProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PatientProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<int?> age = const Value.absent(),
            Value<String?> gender = const Value.absent(),
            Value<String?> bloodGroup = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> emergencyContact = const Value.absent(),
            Value<String?> medicalHistorySummary = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PatientProfilesCompanion(
            id: id,
            userId: userId,
            age: age,
            gender: gender,
            bloodGroup: bloodGroup,
            address: address,
            emergencyContact: emergencyContact,
            medicalHistorySummary: medicalHistorySummary,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            Value<int?> age = const Value.absent(),
            Value<String?> gender = const Value.absent(),
            Value<String?> bloodGroup = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> emergencyContact = const Value.absent(),
            Value<String?> medicalHistorySummary = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PatientProfilesCompanion.insert(
            id: id,
            userId: userId,
            age: age,
            gender: gender,
            bloodGroup: bloodGroup,
            address: address,
            emergencyContact: emergencyContact,
            medicalHistorySummary: medicalHistorySummary,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PatientProfilesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (userId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userId,
                    referencedTable:
                        $$PatientProfilesTableReferences._userIdTable(db),
                    referencedColumn:
                        $$PatientProfilesTableReferences._userIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PatientProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PatientProfilesTable,
    PatientProfile,
    $$PatientProfilesTableFilterComposer,
    $$PatientProfilesTableOrderingComposer,
    $$PatientProfilesTableAnnotationComposer,
    $$PatientProfilesTableCreateCompanionBuilder,
    $$PatientProfilesTableUpdateCompanionBuilder,
    (PatientProfile, $$PatientProfilesTableReferences),
    PatientProfile,
    PrefetchHooks Function({bool userId})>;
typedef $$DoctorProfilesTableCreateCompanionBuilder = DoctorProfilesCompanion
    Function({
  required String id,
  required String userId,
  required String doctorType,
  required String qualification,
  required int experienceYears,
  required String hospitalName,
  required double consultationFee,
  Value<double> rating,
  Value<bool> isApproved,
  Value<String?> bio,
  Value<int> rowid,
});
typedef $$DoctorProfilesTableUpdateCompanionBuilder = DoctorProfilesCompanion
    Function({
  Value<String> id,
  Value<String> userId,
  Value<String> doctorType,
  Value<String> qualification,
  Value<int> experienceYears,
  Value<String> hospitalName,
  Value<double> consultationFee,
  Value<double> rating,
  Value<bool> isApproved,
  Value<String?> bio,
  Value<int> rowid,
});

final class $$DoctorProfilesTableReferences
    extends BaseReferences<_$AppDatabase, $DoctorProfilesTable, DoctorProfile> {
  $$DoctorProfilesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) => db.users
      .createAlias($_aliasNameGenerator(db.doctorProfiles.userId, db.users.id));

  $$UsersTableProcessedTableManager get userId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.userId));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$DoctorSchedulesTable, List<DoctorSchedule>>
      _doctorSchedulesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.doctorSchedules,
              aliasName: $_aliasNameGenerator(
                  db.doctorProfiles.id, db.doctorSchedules.doctorId));

  $$DoctorSchedulesTableProcessedTableManager get doctorSchedulesRefs {
    final manager =
        $$DoctorSchedulesTableTableManager($_db, $_db.doctorSchedules)
            .filter((f) => f.doctorId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_doctorSchedulesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DoctorBlockedDatesTable, List<DoctorBlockedDate>>
      _doctorBlockedDatesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.doctorBlockedDates,
              aliasName: $_aliasNameGenerator(
                  db.doctorProfiles.id, db.doctorBlockedDates.doctorId));

  $$DoctorBlockedDatesTableProcessedTableManager get doctorBlockedDatesRefs {
    final manager =
        $$DoctorBlockedDatesTableTableManager($_db, $_db.doctorBlockedDates)
            .filter((f) => f.doctorId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_doctorBlockedDatesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AppointmentsTable, List<Appointment>>
      _appointmentsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.appointments,
              aliasName: $_aliasNameGenerator(
                  db.doctorProfiles.id, db.appointments.doctorId));

  $$AppointmentsTableProcessedTableManager get appointmentsRefs {
    final manager = $$AppointmentsTableTableManager($_db, $_db.appointments)
        .filter((f) => f.doctorId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_appointmentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PrescriptionsTable, List<Prescription>>
      _prescriptionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.prescriptions,
              aliasName: $_aliasNameGenerator(
                  db.doctorProfiles.id, db.prescriptions.doctorId));

  $$PrescriptionsTableProcessedTableManager get prescriptionsRefs {
    final manager = $$PrescriptionsTableTableManager($_db, $_db.prescriptions)
        .filter((f) => f.doctorId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_prescriptionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$LabOrdersTable, List<LabOrder>>
      _labOrdersRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.labOrders,
              aliasName: $_aliasNameGenerator(
                  db.doctorProfiles.id, db.labOrders.doctorId));

  $$LabOrdersTableProcessedTableManager get labOrdersRefs {
    final manager = $$LabOrdersTableTableManager($_db, $_db.labOrders)
        .filter((f) => f.doctorId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_labOrdersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ChatThreadsTable, List<ChatThread>>
      _chatThreadsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.chatThreads,
              aliasName: $_aliasNameGenerator(
                  db.doctorProfiles.id, db.chatThreads.doctorId));

  $$ChatThreadsTableProcessedTableManager get chatThreadsRefs {
    final manager = $$ChatThreadsTableTableManager($_db, $_db.chatThreads)
        .filter((f) => f.doctorId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_chatThreadsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DoctorProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $DoctorProfilesTable> {
  $$DoctorProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get doctorType => $composableBuilder(
      column: $table.doctorType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get qualification => $composableBuilder(
      column: $table.qualification, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get experienceYears => $composableBuilder(
      column: $table.experienceYears,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hospitalName => $composableBuilder(
      column: $table.hospitalName, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get consultationFee => $composableBuilder(
      column: $table.consultationFee,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isApproved => $composableBuilder(
      column: $table.isApproved, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bio => $composableBuilder(
      column: $table.bio, builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> doctorSchedulesRefs(
      Expression<bool> Function($$DoctorSchedulesTableFilterComposer f) f) {
    final $$DoctorSchedulesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.doctorSchedules,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorSchedulesTableFilterComposer(
              $db: $db,
              $table: $db.doctorSchedules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> doctorBlockedDatesRefs(
      Expression<bool> Function($$DoctorBlockedDatesTableFilterComposer f) f) {
    final $$DoctorBlockedDatesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.doctorBlockedDates,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorBlockedDatesTableFilterComposer(
              $db: $db,
              $table: $db.doctorBlockedDates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> appointmentsRefs(
      Expression<bool> Function($$AppointmentsTableFilterComposer f) f) {
    final $$AppointmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.appointments,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AppointmentsTableFilterComposer(
              $db: $db,
              $table: $db.appointments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> prescriptionsRefs(
      Expression<bool> Function($$PrescriptionsTableFilterComposer f) f) {
    final $$PrescriptionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescriptions,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescriptionsTableFilterComposer(
              $db: $db,
              $table: $db.prescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> labOrdersRefs(
      Expression<bool> Function($$LabOrdersTableFilterComposer f) f) {
    final $$LabOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableFilterComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> chatThreadsRefs(
      Expression<bool> Function($$ChatThreadsTableFilterComposer f) f) {
    final $$ChatThreadsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.chatThreads,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatThreadsTableFilterComposer(
              $db: $db,
              $table: $db.chatThreads,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DoctorProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $DoctorProfilesTable> {
  $$DoctorProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get doctorType => $composableBuilder(
      column: $table.doctorType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get qualification => $composableBuilder(
      column: $table.qualification,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get experienceYears => $composableBuilder(
      column: $table.experienceYears,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hospitalName => $composableBuilder(
      column: $table.hospitalName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get consultationFee => $composableBuilder(
      column: $table.consultationFee,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isApproved => $composableBuilder(
      column: $table.isApproved, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bio => $composableBuilder(
      column: $table.bio, builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DoctorProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoctorProfilesTable> {
  $$DoctorProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get doctorType => $composableBuilder(
      column: $table.doctorType, builder: (column) => column);

  GeneratedColumn<String> get qualification => $composableBuilder(
      column: $table.qualification, builder: (column) => column);

  GeneratedColumn<int> get experienceYears => $composableBuilder(
      column: $table.experienceYears, builder: (column) => column);

  GeneratedColumn<String> get hospitalName => $composableBuilder(
      column: $table.hospitalName, builder: (column) => column);

  GeneratedColumn<double> get consultationFee => $composableBuilder(
      column: $table.consultationFee, builder: (column) => column);

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<bool> get isApproved => $composableBuilder(
      column: $table.isApproved, builder: (column) => column);

  GeneratedColumn<String> get bio =>
      $composableBuilder(column: $table.bio, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> doctorSchedulesRefs<T extends Object>(
      Expression<T> Function($$DoctorSchedulesTableAnnotationComposer a) f) {
    final $$DoctorSchedulesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.doctorSchedules,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorSchedulesTableAnnotationComposer(
              $db: $db,
              $table: $db.doctorSchedules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> doctorBlockedDatesRefs<T extends Object>(
      Expression<T> Function($$DoctorBlockedDatesTableAnnotationComposer a) f) {
    final $$DoctorBlockedDatesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.doctorBlockedDates,
            getReferencedColumn: (t) => t.doctorId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DoctorBlockedDatesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.doctorBlockedDates,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> appointmentsRefs<T extends Object>(
      Expression<T> Function($$AppointmentsTableAnnotationComposer a) f) {
    final $$AppointmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.appointments,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AppointmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.appointments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> prescriptionsRefs<T extends Object>(
      Expression<T> Function($$PrescriptionsTableAnnotationComposer a) f) {
    final $$PrescriptionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescriptions,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescriptionsTableAnnotationComposer(
              $db: $db,
              $table: $db.prescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> labOrdersRefs<T extends Object>(
      Expression<T> Function($$LabOrdersTableAnnotationComposer a) f) {
    final $$LabOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> chatThreadsRefs<T extends Object>(
      Expression<T> Function($$ChatThreadsTableAnnotationComposer a) f) {
    final $$ChatThreadsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.chatThreads,
        getReferencedColumn: (t) => t.doctorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatThreadsTableAnnotationComposer(
              $db: $db,
              $table: $db.chatThreads,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DoctorProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DoctorProfilesTable,
    DoctorProfile,
    $$DoctorProfilesTableFilterComposer,
    $$DoctorProfilesTableOrderingComposer,
    $$DoctorProfilesTableAnnotationComposer,
    $$DoctorProfilesTableCreateCompanionBuilder,
    $$DoctorProfilesTableUpdateCompanionBuilder,
    (DoctorProfile, $$DoctorProfilesTableReferences),
    DoctorProfile,
    PrefetchHooks Function(
        {bool userId,
        bool doctorSchedulesRefs,
        bool doctorBlockedDatesRefs,
        bool appointmentsRefs,
        bool prescriptionsRefs,
        bool labOrdersRefs,
        bool chatThreadsRefs})> {
  $$DoctorProfilesTableTableManager(
      _$AppDatabase db, $DoctorProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoctorProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoctorProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoctorProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> doctorType = const Value.absent(),
            Value<String> qualification = const Value.absent(),
            Value<int> experienceYears = const Value.absent(),
            Value<String> hospitalName = const Value.absent(),
            Value<double> consultationFee = const Value.absent(),
            Value<double> rating = const Value.absent(),
            Value<bool> isApproved = const Value.absent(),
            Value<String?> bio = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DoctorProfilesCompanion(
            id: id,
            userId: userId,
            doctorType: doctorType,
            qualification: qualification,
            experienceYears: experienceYears,
            hospitalName: hospitalName,
            consultationFee: consultationFee,
            rating: rating,
            isApproved: isApproved,
            bio: bio,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            required String doctorType,
            required String qualification,
            required int experienceYears,
            required String hospitalName,
            required double consultationFee,
            Value<double> rating = const Value.absent(),
            Value<bool> isApproved = const Value.absent(),
            Value<String?> bio = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DoctorProfilesCompanion.insert(
            id: id,
            userId: userId,
            doctorType: doctorType,
            qualification: qualification,
            experienceYears: experienceYears,
            hospitalName: hospitalName,
            consultationFee: consultationFee,
            rating: rating,
            isApproved: isApproved,
            bio: bio,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DoctorProfilesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {userId = false,
              doctorSchedulesRefs = false,
              doctorBlockedDatesRefs = false,
              appointmentsRefs = false,
              prescriptionsRefs = false,
              labOrdersRefs = false,
              chatThreadsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (doctorSchedulesRefs) db.doctorSchedules,
                if (doctorBlockedDatesRefs) db.doctorBlockedDates,
                if (appointmentsRefs) db.appointments,
                if (prescriptionsRefs) db.prescriptions,
                if (labOrdersRefs) db.labOrders,
                if (chatThreadsRefs) db.chatThreads
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (userId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userId,
                    referencedTable:
                        $$DoctorProfilesTableReferences._userIdTable(db),
                    referencedColumn:
                        $$DoctorProfilesTableReferences._userIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (doctorSchedulesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$DoctorProfilesTableReferences
                            ._doctorSchedulesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DoctorProfilesTableReferences(db, table, p0)
                                .doctorSchedulesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.doctorId == item.id),
                        typedResults: items),
                  if (doctorBlockedDatesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$DoctorProfilesTableReferences
                            ._doctorBlockedDatesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DoctorProfilesTableReferences(db, table, p0)
                                .doctorBlockedDatesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.doctorId == item.id),
                        typedResults: items),
                  if (appointmentsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$DoctorProfilesTableReferences
                            ._appointmentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DoctorProfilesTableReferences(db, table, p0)
                                .appointmentsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.doctorId == item.id),
                        typedResults: items),
                  if (prescriptionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$DoctorProfilesTableReferences
                            ._prescriptionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DoctorProfilesTableReferences(db, table, p0)
                                .prescriptionsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.doctorId == item.id),
                        typedResults: items),
                  if (labOrdersRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$DoctorProfilesTableReferences
                            ._labOrdersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DoctorProfilesTableReferences(db, table, p0)
                                .labOrdersRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.doctorId == item.id),
                        typedResults: items),
                  if (chatThreadsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$DoctorProfilesTableReferences
                            ._chatThreadsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DoctorProfilesTableReferences(db, table, p0)
                                .chatThreadsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.doctorId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DoctorProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DoctorProfilesTable,
    DoctorProfile,
    $$DoctorProfilesTableFilterComposer,
    $$DoctorProfilesTableOrderingComposer,
    $$DoctorProfilesTableAnnotationComposer,
    $$DoctorProfilesTableCreateCompanionBuilder,
    $$DoctorProfilesTableUpdateCompanionBuilder,
    (DoctorProfile, $$DoctorProfilesTableReferences),
    DoctorProfile,
    PrefetchHooks Function(
        {bool userId,
        bool doctorSchedulesRefs,
        bool doctorBlockedDatesRefs,
        bool appointmentsRefs,
        bool prescriptionsRefs,
        bool labOrdersRefs,
        bool chatThreadsRefs})>;
typedef $$DeliveryPartnerProfilesTableCreateCompanionBuilder
    = DeliveryPartnerProfilesCompanion Function({
  required String id,
  required String userId,
  required String vehicleType,
  required String vehicleNumber,
  required String licenseNumber,
  Value<bool> isActive,
  Value<double?> currentLat,
  Value<double?> currentLng,
  Value<int> rowid,
});
typedef $$DeliveryPartnerProfilesTableUpdateCompanionBuilder
    = DeliveryPartnerProfilesCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> vehicleType,
  Value<String> vehicleNumber,
  Value<String> licenseNumber,
  Value<bool> isActive,
  Value<double?> currentLat,
  Value<double?> currentLng,
  Value<int> rowid,
});

final class $$DeliveryPartnerProfilesTableReferences extends BaseReferences<
    _$AppDatabase, $DeliveryPartnerProfilesTable, DeliveryPartnerProfile> {
  $$DeliveryPartnerProfilesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) => db.users.createAlias(
      $_aliasNameGenerator(db.deliveryPartnerProfiles.userId, db.users.id));

  $$UsersTableProcessedTableManager get userId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.userId));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$DeliveriesTable, List<Delivery>>
      _deliveriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.deliveries,
          aliasName: $_aliasNameGenerator(
              db.deliveryPartnerProfiles.id, db.deliveries.deliveryPartnerId));

  $$DeliveriesTableProcessedTableManager get deliveriesRefs {
    final manager = $$DeliveriesTableTableManager($_db, $_db.deliveries)
        .filter((f) => f.deliveryPartnerId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_deliveriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DeliveryPartnerProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $DeliveryPartnerProfilesTable> {
  $$DeliveryPartnerProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get vehicleType => $composableBuilder(
      column: $table.vehicleType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get vehicleNumber => $composableBuilder(
      column: $table.vehicleNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get licenseNumber => $composableBuilder(
      column: $table.licenseNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get currentLat => $composableBuilder(
      column: $table.currentLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get currentLng => $composableBuilder(
      column: $table.currentLng, builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> deliveriesRefs(
      Expression<bool> Function($$DeliveriesTableFilterComposer f) f) {
    final $$DeliveriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.deliveries,
        getReferencedColumn: (t) => t.deliveryPartnerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveriesTableFilterComposer(
              $db: $db,
              $table: $db.deliveries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DeliveryPartnerProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $DeliveryPartnerProfilesTable> {
  $$DeliveryPartnerProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get vehicleType => $composableBuilder(
      column: $table.vehicleType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get vehicleNumber => $composableBuilder(
      column: $table.vehicleNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get licenseNumber => $composableBuilder(
      column: $table.licenseNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get currentLat => $composableBuilder(
      column: $table.currentLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get currentLng => $composableBuilder(
      column: $table.currentLng, builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DeliveryPartnerProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeliveryPartnerProfilesTable> {
  $$DeliveryPartnerProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get vehicleType => $composableBuilder(
      column: $table.vehicleType, builder: (column) => column);

  GeneratedColumn<String> get vehicleNumber => $composableBuilder(
      column: $table.vehicleNumber, builder: (column) => column);

  GeneratedColumn<String> get licenseNumber => $composableBuilder(
      column: $table.licenseNumber, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<double> get currentLat => $composableBuilder(
      column: $table.currentLat, builder: (column) => column);

  GeneratedColumn<double> get currentLng => $composableBuilder(
      column: $table.currentLng, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> deliveriesRefs<T extends Object>(
      Expression<T> Function($$DeliveriesTableAnnotationComposer a) f) {
    final $$DeliveriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.deliveries,
        getReferencedColumn: (t) => t.deliveryPartnerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveriesTableAnnotationComposer(
              $db: $db,
              $table: $db.deliveries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DeliveryPartnerProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DeliveryPartnerProfilesTable,
    DeliveryPartnerProfile,
    $$DeliveryPartnerProfilesTableFilterComposer,
    $$DeliveryPartnerProfilesTableOrderingComposer,
    $$DeliveryPartnerProfilesTableAnnotationComposer,
    $$DeliveryPartnerProfilesTableCreateCompanionBuilder,
    $$DeliveryPartnerProfilesTableUpdateCompanionBuilder,
    (DeliveryPartnerProfile, $$DeliveryPartnerProfilesTableReferences),
    DeliveryPartnerProfile,
    PrefetchHooks Function({bool userId, bool deliveriesRefs})> {
  $$DeliveryPartnerProfilesTableTableManager(
      _$AppDatabase db, $DeliveryPartnerProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeliveryPartnerProfilesTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$DeliveryPartnerProfilesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeliveryPartnerProfilesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> vehicleType = const Value.absent(),
            Value<String> vehicleNumber = const Value.absent(),
            Value<String> licenseNumber = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<double?> currentLat = const Value.absent(),
            Value<double?> currentLng = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DeliveryPartnerProfilesCompanion(
            id: id,
            userId: userId,
            vehicleType: vehicleType,
            vehicleNumber: vehicleNumber,
            licenseNumber: licenseNumber,
            isActive: isActive,
            currentLat: currentLat,
            currentLng: currentLng,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            required String vehicleType,
            required String vehicleNumber,
            required String licenseNumber,
            Value<bool> isActive = const Value.absent(),
            Value<double?> currentLat = const Value.absent(),
            Value<double?> currentLng = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DeliveryPartnerProfilesCompanion.insert(
            id: id,
            userId: userId,
            vehicleType: vehicleType,
            vehicleNumber: vehicleNumber,
            licenseNumber: licenseNumber,
            isActive: isActive,
            currentLat: currentLat,
            currentLng: currentLng,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DeliveryPartnerProfilesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({userId = false, deliveriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (deliveriesRefs) db.deliveries],
              addJoins: <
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
                      dynamic>>(state) {
                if (userId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userId,
                    referencedTable: $$DeliveryPartnerProfilesTableReferences
                        ._userIdTable(db),
                    referencedColumn: $$DeliveryPartnerProfilesTableReferences
                        ._userIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (deliveriesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$DeliveryPartnerProfilesTableReferences
                                ._deliveriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DeliveryPartnerProfilesTableReferences(
                                    db, table, p0)
                                .deliveriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.deliveryPartnerId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DeliveryPartnerProfilesTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $DeliveryPartnerProfilesTable,
        DeliveryPartnerProfile,
        $$DeliveryPartnerProfilesTableFilterComposer,
        $$DeliveryPartnerProfilesTableOrderingComposer,
        $$DeliveryPartnerProfilesTableAnnotationComposer,
        $$DeliveryPartnerProfilesTableCreateCompanionBuilder,
        $$DeliveryPartnerProfilesTableUpdateCompanionBuilder,
        (DeliveryPartnerProfile, $$DeliveryPartnerProfilesTableReferences),
        DeliveryPartnerProfile,
        PrefetchHooks Function({bool userId, bool deliveriesRefs})>;
typedef $$DoctorSchedulesTableCreateCompanionBuilder = DoctorSchedulesCompanion
    Function({
  required String id,
  required String doctorId,
  required int dayOfWeek,
  required String startTime,
  required String endTime,
  Value<int> slotDurationMinutes,
  Value<int> rowid,
});
typedef $$DoctorSchedulesTableUpdateCompanionBuilder = DoctorSchedulesCompanion
    Function({
  Value<String> id,
  Value<String> doctorId,
  Value<int> dayOfWeek,
  Value<String> startTime,
  Value<String> endTime,
  Value<int> slotDurationMinutes,
  Value<int> rowid,
});

final class $$DoctorSchedulesTableReferences extends BaseReferences<
    _$AppDatabase, $DoctorSchedulesTable, DoctorSchedule> {
  $$DoctorSchedulesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DoctorProfilesTable _doctorIdTable(_$AppDatabase db) =>
      db.doctorProfiles.createAlias($_aliasNameGenerator(
          db.doctorSchedules.doctorId, db.doctorProfiles.id));

  $$DoctorProfilesTableProcessedTableManager get doctorId {
    final manager = $$DoctorProfilesTableTableManager($_db, $_db.doctorProfiles)
        .filter((f) => f.id($_item.doctorId));
    final item = $_typedResult.readTableOrNull(_doctorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DoctorSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $DoctorSchedulesTable> {
  $$DoctorSchedulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get dayOfWeek => $composableBuilder(
      column: $table.dayOfWeek, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get slotDurationMinutes => $composableBuilder(
      column: $table.slotDurationMinutes,
      builder: (column) => ColumnFilters(column));

  $$DoctorProfilesTableFilterComposer get doctorId {
    final $$DoctorProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableFilterComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DoctorSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $DoctorSchedulesTable> {
  $$DoctorSchedulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dayOfWeek => $composableBuilder(
      column: $table.dayOfWeek, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get slotDurationMinutes => $composableBuilder(
      column: $table.slotDurationMinutes,
      builder: (column) => ColumnOrderings(column));

  $$DoctorProfilesTableOrderingComposer get doctorId {
    final $$DoctorProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DoctorSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoctorSchedulesTable> {
  $$DoctorSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dayOfWeek =>
      $composableBuilder(column: $table.dayOfWeek, builder: (column) => column);

  GeneratedColumn<String> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<String> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<int> get slotDurationMinutes => $composableBuilder(
      column: $table.slotDurationMinutes, builder: (column) => column);

  $$DoctorProfilesTableAnnotationComposer get doctorId {
    final $$DoctorProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DoctorSchedulesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DoctorSchedulesTable,
    DoctorSchedule,
    $$DoctorSchedulesTableFilterComposer,
    $$DoctorSchedulesTableOrderingComposer,
    $$DoctorSchedulesTableAnnotationComposer,
    $$DoctorSchedulesTableCreateCompanionBuilder,
    $$DoctorSchedulesTableUpdateCompanionBuilder,
    (DoctorSchedule, $$DoctorSchedulesTableReferences),
    DoctorSchedule,
    PrefetchHooks Function({bool doctorId})> {
  $$DoctorSchedulesTableTableManager(
      _$AppDatabase db, $DoctorSchedulesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoctorSchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoctorSchedulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoctorSchedulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> doctorId = const Value.absent(),
            Value<int> dayOfWeek = const Value.absent(),
            Value<String> startTime = const Value.absent(),
            Value<String> endTime = const Value.absent(),
            Value<int> slotDurationMinutes = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DoctorSchedulesCompanion(
            id: id,
            doctorId: doctorId,
            dayOfWeek: dayOfWeek,
            startTime: startTime,
            endTime: endTime,
            slotDurationMinutes: slotDurationMinutes,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String doctorId,
            required int dayOfWeek,
            required String startTime,
            required String endTime,
            Value<int> slotDurationMinutes = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DoctorSchedulesCompanion.insert(
            id: id,
            doctorId: doctorId,
            dayOfWeek: dayOfWeek,
            startTime: startTime,
            endTime: endTime,
            slotDurationMinutes: slotDurationMinutes,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DoctorSchedulesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({doctorId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (doctorId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.doctorId,
                    referencedTable:
                        $$DoctorSchedulesTableReferences._doctorIdTable(db),
                    referencedColumn:
                        $$DoctorSchedulesTableReferences._doctorIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DoctorSchedulesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DoctorSchedulesTable,
    DoctorSchedule,
    $$DoctorSchedulesTableFilterComposer,
    $$DoctorSchedulesTableOrderingComposer,
    $$DoctorSchedulesTableAnnotationComposer,
    $$DoctorSchedulesTableCreateCompanionBuilder,
    $$DoctorSchedulesTableUpdateCompanionBuilder,
    (DoctorSchedule, $$DoctorSchedulesTableReferences),
    DoctorSchedule,
    PrefetchHooks Function({bool doctorId})>;
typedef $$DoctorBlockedDatesTableCreateCompanionBuilder
    = DoctorBlockedDatesCompanion Function({
  required String id,
  required String doctorId,
  required DateTime blockedDate,
  Value<String?> reason,
  Value<int> rowid,
});
typedef $$DoctorBlockedDatesTableUpdateCompanionBuilder
    = DoctorBlockedDatesCompanion Function({
  Value<String> id,
  Value<String> doctorId,
  Value<DateTime> blockedDate,
  Value<String?> reason,
  Value<int> rowid,
});

final class $$DoctorBlockedDatesTableReferences extends BaseReferences<
    _$AppDatabase, $DoctorBlockedDatesTable, DoctorBlockedDate> {
  $$DoctorBlockedDatesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DoctorProfilesTable _doctorIdTable(_$AppDatabase db) =>
      db.doctorProfiles.createAlias($_aliasNameGenerator(
          db.doctorBlockedDates.doctorId, db.doctorProfiles.id));

  $$DoctorProfilesTableProcessedTableManager get doctorId {
    final manager = $$DoctorProfilesTableTableManager($_db, $_db.doctorProfiles)
        .filter((f) => f.id($_item.doctorId));
    final item = $_typedResult.readTableOrNull(_doctorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DoctorBlockedDatesTableFilterComposer
    extends Composer<_$AppDatabase, $DoctorBlockedDatesTable> {
  $$DoctorBlockedDatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get blockedDate => $composableBuilder(
      column: $table.blockedDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  $$DoctorProfilesTableFilterComposer get doctorId {
    final $$DoctorProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableFilterComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DoctorBlockedDatesTableOrderingComposer
    extends Composer<_$AppDatabase, $DoctorBlockedDatesTable> {
  $$DoctorBlockedDatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get blockedDate => $composableBuilder(
      column: $table.blockedDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  $$DoctorProfilesTableOrderingComposer get doctorId {
    final $$DoctorProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DoctorBlockedDatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoctorBlockedDatesTable> {
  $$DoctorBlockedDatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get blockedDate => $composableBuilder(
      column: $table.blockedDate, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  $$DoctorProfilesTableAnnotationComposer get doctorId {
    final $$DoctorProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DoctorBlockedDatesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DoctorBlockedDatesTable,
    DoctorBlockedDate,
    $$DoctorBlockedDatesTableFilterComposer,
    $$DoctorBlockedDatesTableOrderingComposer,
    $$DoctorBlockedDatesTableAnnotationComposer,
    $$DoctorBlockedDatesTableCreateCompanionBuilder,
    $$DoctorBlockedDatesTableUpdateCompanionBuilder,
    (DoctorBlockedDate, $$DoctorBlockedDatesTableReferences),
    DoctorBlockedDate,
    PrefetchHooks Function({bool doctorId})> {
  $$DoctorBlockedDatesTableTableManager(
      _$AppDatabase db, $DoctorBlockedDatesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoctorBlockedDatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoctorBlockedDatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoctorBlockedDatesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> doctorId = const Value.absent(),
            Value<DateTime> blockedDate = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DoctorBlockedDatesCompanion(
            id: id,
            doctorId: doctorId,
            blockedDate: blockedDate,
            reason: reason,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String doctorId,
            required DateTime blockedDate,
            Value<String?> reason = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DoctorBlockedDatesCompanion.insert(
            id: id,
            doctorId: doctorId,
            blockedDate: blockedDate,
            reason: reason,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DoctorBlockedDatesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({doctorId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (doctorId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.doctorId,
                    referencedTable:
                        $$DoctorBlockedDatesTableReferences._doctorIdTable(db),
                    referencedColumn: $$DoctorBlockedDatesTableReferences
                        ._doctorIdTable(db)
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
        ));
}

typedef $$DoctorBlockedDatesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DoctorBlockedDatesTable,
    DoctorBlockedDate,
    $$DoctorBlockedDatesTableFilterComposer,
    $$DoctorBlockedDatesTableOrderingComposer,
    $$DoctorBlockedDatesTableAnnotationComposer,
    $$DoctorBlockedDatesTableCreateCompanionBuilder,
    $$DoctorBlockedDatesTableUpdateCompanionBuilder,
    (DoctorBlockedDate, $$DoctorBlockedDatesTableReferences),
    DoctorBlockedDate,
    PrefetchHooks Function({bool doctorId})>;
typedef $$AppointmentsTableCreateCompanionBuilder = AppointmentsCompanion
    Function({
  required String id,
  required String patientId,
  required String doctorId,
  required DateTime appointmentDate,
  required String timeSlot,
  required String doctorType,
  required String status,
  Value<String?> reason,
  required double consultationFee,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$AppointmentsTableUpdateCompanionBuilder = AppointmentsCompanion
    Function({
  Value<String> id,
  Value<String> patientId,
  Value<String> doctorId,
  Value<DateTime> appointmentDate,
  Value<String> timeSlot,
  Value<String> doctorType,
  Value<String> status,
  Value<String?> reason,
  Value<double> consultationFee,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$AppointmentsTableReferences
    extends BaseReferences<_$AppDatabase, $AppointmentsTable, Appointment> {
  $$AppointmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _patientIdTable(_$AppDatabase db) => db.users.createAlias(
      $_aliasNameGenerator(db.appointments.patientId, db.users.id));

  $$UsersTableProcessedTableManager get patientId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.patientId));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $DoctorProfilesTable _doctorIdTable(_$AppDatabase db) =>
      db.doctorProfiles.createAlias(
          $_aliasNameGenerator(db.appointments.doctorId, db.doctorProfiles.id));

  $$DoctorProfilesTableProcessedTableManager get doctorId {
    final manager = $$DoctorProfilesTableTableManager($_db, $_db.doctorProfiles)
        .filter((f) => f.id($_item.doctorId));
    final item = $_typedResult.readTableOrNull(_doctorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PrescriptionsTable, List<Prescription>>
      _prescriptionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.prescriptions,
              aliasName: $_aliasNameGenerator(
                  db.appointments.id, db.prescriptions.appointmentId));

  $$PrescriptionsTableProcessedTableManager get prescriptionsRefs {
    final manager = $$PrescriptionsTableTableManager($_db, $_db.prescriptions)
        .filter((f) => f.appointmentId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_prescriptionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AppointmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get appointmentDate => $composableBuilder(
      column: $table.appointmentDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timeSlot => $composableBuilder(
      column: $table.timeSlot, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get doctorType => $composableBuilder(
      column: $table.doctorType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get consultationFee => $composableBuilder(
      column: $table.consultationFee,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get patientId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableFilterComposer get doctorId {
    final $$DoctorProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableFilterComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> prescriptionsRefs(
      Expression<bool> Function($$PrescriptionsTableFilterComposer f) f) {
    final $$PrescriptionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescriptions,
        getReferencedColumn: (t) => t.appointmentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescriptionsTableFilterComposer(
              $db: $db,
              $table: $db.prescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AppointmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get appointmentDate => $composableBuilder(
      column: $table.appointmentDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timeSlot => $composableBuilder(
      column: $table.timeSlot, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get doctorType => $composableBuilder(
      column: $table.doctorType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get consultationFee => $composableBuilder(
      column: $table.consultationFee,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get patientId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableOrderingComposer get doctorId {
    final $$DoctorProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AppointmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get appointmentDate => $composableBuilder(
      column: $table.appointmentDate, builder: (column) => column);

  GeneratedColumn<String> get timeSlot =>
      $composableBuilder(column: $table.timeSlot, builder: (column) => column);

  GeneratedColumn<String> get doctorType => $composableBuilder(
      column: $table.doctorType, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<double> get consultationFee => $composableBuilder(
      column: $table.consultationFee, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get patientId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableAnnotationComposer get doctorId {
    final $$DoctorProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> prescriptionsRefs<T extends Object>(
      Expression<T> Function($$PrescriptionsTableAnnotationComposer a) f) {
    final $$PrescriptionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescriptions,
        getReferencedColumn: (t) => t.appointmentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescriptionsTableAnnotationComposer(
              $db: $db,
              $table: $db.prescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AppointmentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppointmentsTable,
    Appointment,
    $$AppointmentsTableFilterComposer,
    $$AppointmentsTableOrderingComposer,
    $$AppointmentsTableAnnotationComposer,
    $$AppointmentsTableCreateCompanionBuilder,
    $$AppointmentsTableUpdateCompanionBuilder,
    (Appointment, $$AppointmentsTableReferences),
    Appointment,
    PrefetchHooks Function(
        {bool patientId, bool doctorId, bool prescriptionsRefs})> {
  $$AppointmentsTableTableManager(_$AppDatabase db, $AppointmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppointmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppointmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppointmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String> doctorId = const Value.absent(),
            Value<DateTime> appointmentDate = const Value.absent(),
            Value<String> timeSlot = const Value.absent(),
            Value<String> doctorType = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<double> consultationFee = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppointmentsCompanion(
            id: id,
            patientId: patientId,
            doctorId: doctorId,
            appointmentDate: appointmentDate,
            timeSlot: timeSlot,
            doctorType: doctorType,
            status: status,
            reason: reason,
            consultationFee: consultationFee,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String patientId,
            required String doctorId,
            required DateTime appointmentDate,
            required String timeSlot,
            required String doctorType,
            required String status,
            Value<String?> reason = const Value.absent(),
            required double consultationFee,
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppointmentsCompanion.insert(
            id: id,
            patientId: patientId,
            doctorId: doctorId,
            appointmentDate: appointmentDate,
            timeSlot: timeSlot,
            doctorType: doctorType,
            status: status,
            reason: reason,
            consultationFee: consultationFee,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AppointmentsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {patientId = false,
              doctorId = false,
              prescriptionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (prescriptionsRefs) db.prescriptions
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (patientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patientId,
                    referencedTable:
                        $$AppointmentsTableReferences._patientIdTable(db),
                    referencedColumn:
                        $$AppointmentsTableReferences._patientIdTable(db).id,
                  ) as T;
                }
                if (doctorId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.doctorId,
                    referencedTable:
                        $$AppointmentsTableReferences._doctorIdTable(db),
                    referencedColumn:
                        $$AppointmentsTableReferences._doctorIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (prescriptionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$AppointmentsTableReferences
                            ._prescriptionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AppointmentsTableReferences(db, table, p0)
                                .prescriptionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.appointmentId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AppointmentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppointmentsTable,
    Appointment,
    $$AppointmentsTableFilterComposer,
    $$AppointmentsTableOrderingComposer,
    $$AppointmentsTableAnnotationComposer,
    $$AppointmentsTableCreateCompanionBuilder,
    $$AppointmentsTableUpdateCompanionBuilder,
    (Appointment, $$AppointmentsTableReferences),
    Appointment,
    PrefetchHooks Function(
        {bool patientId, bool doctorId, bool prescriptionsRefs})>;
typedef $$PrescriptionsTableCreateCompanionBuilder = PrescriptionsCompanion
    Function({
  required String id,
  required String appointmentId,
  required String doctorId,
  required String patientId,
  required String diagnosis,
  Value<String?> notes,
  Value<DateTime> prescriptionDate,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$PrescriptionsTableUpdateCompanionBuilder = PrescriptionsCompanion
    Function({
  Value<String> id,
  Value<String> appointmentId,
  Value<String> doctorId,
  Value<String> patientId,
  Value<String> diagnosis,
  Value<String?> notes,
  Value<DateTime> prescriptionDate,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$PrescriptionsTableReferences
    extends BaseReferences<_$AppDatabase, $PrescriptionsTable, Prescription> {
  $$PrescriptionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $AppointmentsTable _appointmentIdTable(_$AppDatabase db) =>
      db.appointments.createAlias($_aliasNameGenerator(
          db.prescriptions.appointmentId, db.appointments.id));

  $$AppointmentsTableProcessedTableManager get appointmentId {
    final manager = $$AppointmentsTableTableManager($_db, $_db.appointments)
        .filter((f) => f.id($_item.appointmentId));
    final item = $_typedResult.readTableOrNull(_appointmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $DoctorProfilesTable _doctorIdTable(_$AppDatabase db) =>
      db.doctorProfiles.createAlias($_aliasNameGenerator(
          db.prescriptions.doctorId, db.doctorProfiles.id));

  $$DoctorProfilesTableProcessedTableManager get doctorId {
    final manager = $$DoctorProfilesTableTableManager($_db, $_db.doctorProfiles)
        .filter((f) => f.id($_item.doctorId));
    final item = $_typedResult.readTableOrNull(_doctorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $UsersTable _patientIdTable(_$AppDatabase db) => db.users.createAlias(
      $_aliasNameGenerator(db.prescriptions.patientId, db.users.id));

  $$UsersTableProcessedTableManager get patientId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.patientId));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PrescriptionItemsTable, List<PrescriptionItem>>
      _prescriptionItemsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.prescriptionItems,
              aliasName: $_aliasNameGenerator(
                  db.prescriptions.id, db.prescriptionItems.prescriptionId));

  $$PrescriptionItemsTableProcessedTableManager get prescriptionItemsRefs {
    final manager =
        $$PrescriptionItemsTableTableManager($_db, $_db.prescriptionItems)
            .filter((f) => f.prescriptionId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_prescriptionItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PrescriptionsTableFilterComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get diagnosis => $composableBuilder(
      column: $table.diagnosis, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get prescriptionDate => $composableBuilder(
      column: $table.prescriptionDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$AppointmentsTableFilterComposer get appointmentId {
    final $$AppointmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.appointmentId,
        referencedTable: $db.appointments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AppointmentsTableFilterComposer(
              $db: $db,
              $table: $db.appointments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableFilterComposer get doctorId {
    final $$DoctorProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableFilterComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UsersTableFilterComposer get patientId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> prescriptionItemsRefs(
      Expression<bool> Function($$PrescriptionItemsTableFilterComposer f) f) {
    final $$PrescriptionItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescriptionItems,
        getReferencedColumn: (t) => t.prescriptionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescriptionItemsTableFilterComposer(
              $db: $db,
              $table: $db.prescriptionItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PrescriptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get diagnosis => $composableBuilder(
      column: $table.diagnosis, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get prescriptionDate => $composableBuilder(
      column: $table.prescriptionDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$AppointmentsTableOrderingComposer get appointmentId {
    final $$AppointmentsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.appointmentId,
        referencedTable: $db.appointments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AppointmentsTableOrderingComposer(
              $db: $db,
              $table: $db.appointments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableOrderingComposer get doctorId {
    final $$DoctorProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UsersTableOrderingComposer get patientId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PrescriptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get diagnosis =>
      $composableBuilder(column: $table.diagnosis, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get prescriptionDate => $composableBuilder(
      column: $table.prescriptionDate, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$AppointmentsTableAnnotationComposer get appointmentId {
    final $$AppointmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.appointmentId,
        referencedTable: $db.appointments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AppointmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.appointments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableAnnotationComposer get doctorId {
    final $$DoctorProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UsersTableAnnotationComposer get patientId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> prescriptionItemsRefs<T extends Object>(
      Expression<T> Function($$PrescriptionItemsTableAnnotationComposer a) f) {
    final $$PrescriptionItemsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.prescriptionItems,
            getReferencedColumn: (t) => t.prescriptionId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$PrescriptionItemsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.prescriptionItems,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$PrescriptionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PrescriptionsTable,
    Prescription,
    $$PrescriptionsTableFilterComposer,
    $$PrescriptionsTableOrderingComposer,
    $$PrescriptionsTableAnnotationComposer,
    $$PrescriptionsTableCreateCompanionBuilder,
    $$PrescriptionsTableUpdateCompanionBuilder,
    (Prescription, $$PrescriptionsTableReferences),
    Prescription,
    PrefetchHooks Function(
        {bool appointmentId,
        bool doctorId,
        bool patientId,
        bool prescriptionItemsRefs})> {
  $$PrescriptionsTableTableManager(_$AppDatabase db, $PrescriptionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrescriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrescriptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrescriptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> appointmentId = const Value.absent(),
            Value<String> doctorId = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String> diagnosis = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> prescriptionDate = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PrescriptionsCompanion(
            id: id,
            appointmentId: appointmentId,
            doctorId: doctorId,
            patientId: patientId,
            diagnosis: diagnosis,
            notes: notes,
            prescriptionDate: prescriptionDate,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String appointmentId,
            required String doctorId,
            required String patientId,
            required String diagnosis,
            Value<String?> notes = const Value.absent(),
            Value<DateTime> prescriptionDate = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PrescriptionsCompanion.insert(
            id: id,
            appointmentId: appointmentId,
            doctorId: doctorId,
            patientId: patientId,
            diagnosis: diagnosis,
            notes: notes,
            prescriptionDate: prescriptionDate,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PrescriptionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {appointmentId = false,
              doctorId = false,
              patientId = false,
              prescriptionItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (prescriptionItemsRefs) db.prescriptionItems
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (appointmentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.appointmentId,
                    referencedTable:
                        $$PrescriptionsTableReferences._appointmentIdTable(db),
                    referencedColumn: $$PrescriptionsTableReferences
                        ._appointmentIdTable(db)
                        .id,
                  ) as T;
                }
                if (doctorId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.doctorId,
                    referencedTable:
                        $$PrescriptionsTableReferences._doctorIdTable(db),
                    referencedColumn:
                        $$PrescriptionsTableReferences._doctorIdTable(db).id,
                  ) as T;
                }
                if (patientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patientId,
                    referencedTable:
                        $$PrescriptionsTableReferences._patientIdTable(db),
                    referencedColumn:
                        $$PrescriptionsTableReferences._patientIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (prescriptionItemsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$PrescriptionsTableReferences
                            ._prescriptionItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PrescriptionsTableReferences(db, table, p0)
                                .prescriptionItemsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.prescriptionId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PrescriptionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PrescriptionsTable,
    Prescription,
    $$PrescriptionsTableFilterComposer,
    $$PrescriptionsTableOrderingComposer,
    $$PrescriptionsTableAnnotationComposer,
    $$PrescriptionsTableCreateCompanionBuilder,
    $$PrescriptionsTableUpdateCompanionBuilder,
    (Prescription, $$PrescriptionsTableReferences),
    Prescription,
    PrefetchHooks Function(
        {bool appointmentId,
        bool doctorId,
        bool patientId,
        bool prescriptionItemsRefs})>;
typedef $$PrescriptionItemsTableCreateCompanionBuilder
    = PrescriptionItemsCompanion Function({
  required String id,
  required String prescriptionId,
  required String medicineName,
  required String dosage,
  required String frequency,
  required int durationDays,
  Value<String?> instructions,
  Value<int> rowid,
});
typedef $$PrescriptionItemsTableUpdateCompanionBuilder
    = PrescriptionItemsCompanion Function({
  Value<String> id,
  Value<String> prescriptionId,
  Value<String> medicineName,
  Value<String> dosage,
  Value<String> frequency,
  Value<int> durationDays,
  Value<String?> instructions,
  Value<int> rowid,
});

final class $$PrescriptionItemsTableReferences extends BaseReferences<
    _$AppDatabase, $PrescriptionItemsTable, PrescriptionItem> {
  $$PrescriptionItemsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $PrescriptionsTable _prescriptionIdTable(_$AppDatabase db) =>
      db.prescriptions.createAlias($_aliasNameGenerator(
          db.prescriptionItems.prescriptionId, db.prescriptions.id));

  $$PrescriptionsTableProcessedTableManager get prescriptionId {
    final manager = $$PrescriptionsTableTableManager($_db, $_db.prescriptions)
        .filter((f) => f.id($_item.prescriptionId));
    final item = $_typedResult.readTableOrNull(_prescriptionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PrescriptionItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PrescriptionItemsTable> {
  $$PrescriptionItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get medicineName => $composableBuilder(
      column: $table.medicineName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dosage => $composableBuilder(
      column: $table.dosage, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get frequency => $composableBuilder(
      column: $table.frequency, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationDays => $composableBuilder(
      column: $table.durationDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => ColumnFilters(column));

  $$PrescriptionsTableFilterComposer get prescriptionId {
    final $$PrescriptionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.prescriptionId,
        referencedTable: $db.prescriptions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescriptionsTableFilterComposer(
              $db: $db,
              $table: $db.prescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PrescriptionItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PrescriptionItemsTable> {
  $$PrescriptionItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get medicineName => $composableBuilder(
      column: $table.medicineName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dosage => $composableBuilder(
      column: $table.dosage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get frequency => $composableBuilder(
      column: $table.frequency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationDays => $composableBuilder(
      column: $table.durationDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructions => $composableBuilder(
      column: $table.instructions,
      builder: (column) => ColumnOrderings(column));

  $$PrescriptionsTableOrderingComposer get prescriptionId {
    final $$PrescriptionsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.prescriptionId,
        referencedTable: $db.prescriptions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescriptionsTableOrderingComposer(
              $db: $db,
              $table: $db.prescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PrescriptionItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrescriptionItemsTable> {
  $$PrescriptionItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medicineName => $composableBuilder(
      column: $table.medicineName, builder: (column) => column);

  GeneratedColumn<String> get dosage =>
      $composableBuilder(column: $table.dosage, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get durationDays => $composableBuilder(
      column: $table.durationDays, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => column);

  $$PrescriptionsTableAnnotationComposer get prescriptionId {
    final $$PrescriptionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.prescriptionId,
        referencedTable: $db.prescriptions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescriptionsTableAnnotationComposer(
              $db: $db,
              $table: $db.prescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PrescriptionItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PrescriptionItemsTable,
    PrescriptionItem,
    $$PrescriptionItemsTableFilterComposer,
    $$PrescriptionItemsTableOrderingComposer,
    $$PrescriptionItemsTableAnnotationComposer,
    $$PrescriptionItemsTableCreateCompanionBuilder,
    $$PrescriptionItemsTableUpdateCompanionBuilder,
    (PrescriptionItem, $$PrescriptionItemsTableReferences),
    PrescriptionItem,
    PrefetchHooks Function({bool prescriptionId})> {
  $$PrescriptionItemsTableTableManager(
      _$AppDatabase db, $PrescriptionItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrescriptionItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrescriptionItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrescriptionItemsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> prescriptionId = const Value.absent(),
            Value<String> medicineName = const Value.absent(),
            Value<String> dosage = const Value.absent(),
            Value<String> frequency = const Value.absent(),
            Value<int> durationDays = const Value.absent(),
            Value<String?> instructions = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PrescriptionItemsCompanion(
            id: id,
            prescriptionId: prescriptionId,
            medicineName: medicineName,
            dosage: dosage,
            frequency: frequency,
            durationDays: durationDays,
            instructions: instructions,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String prescriptionId,
            required String medicineName,
            required String dosage,
            required String frequency,
            required int durationDays,
            Value<String?> instructions = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PrescriptionItemsCompanion.insert(
            id: id,
            prescriptionId: prescriptionId,
            medicineName: medicineName,
            dosage: dosage,
            frequency: frequency,
            durationDays: durationDays,
            instructions: instructions,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PrescriptionItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({prescriptionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (prescriptionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.prescriptionId,
                    referencedTable: $$PrescriptionItemsTableReferences
                        ._prescriptionIdTable(db),
                    referencedColumn: $$PrescriptionItemsTableReferences
                        ._prescriptionIdTable(db)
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
        ));
}

typedef $$PrescriptionItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PrescriptionItemsTable,
    PrescriptionItem,
    $$PrescriptionItemsTableFilterComposer,
    $$PrescriptionItemsTableOrderingComposer,
    $$PrescriptionItemsTableAnnotationComposer,
    $$PrescriptionItemsTableCreateCompanionBuilder,
    $$PrescriptionItemsTableUpdateCompanionBuilder,
    (PrescriptionItem, $$PrescriptionItemsTableReferences),
    PrescriptionItem,
    PrefetchHooks Function({bool prescriptionId})>;
typedef $$MedicinesTableCreateCompanionBuilder = MedicinesCompanion Function({
  required String id,
  required String name,
  required String category,
  required double price,
  required int stock,
  required String description,
  Value<String?> imageUrl,
  Value<int> rowid,
});
typedef $$MedicinesTableUpdateCompanionBuilder = MedicinesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> category,
  Value<double> price,
  Value<int> stock,
  Value<String> description,
  Value<String?> imageUrl,
  Value<int> rowid,
});

final class $$MedicinesTableReferences
    extends BaseReferences<_$AppDatabase, $MedicinesTable, Medicine> {
  $$MedicinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PharmacyOrderItemsTable, List<PharmacyOrderItem>>
      _pharmacyOrderItemsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.pharmacyOrderItems,
              aliasName: $_aliasNameGenerator(
                  db.medicines.id, db.pharmacyOrderItems.medicineId));

  $$PharmacyOrderItemsTableProcessedTableManager get pharmacyOrderItemsRefs {
    final manager =
        $$PharmacyOrderItemsTableTableManager($_db, $_db.pharmacyOrderItems)
            .filter((f) => f.medicineId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_pharmacyOrderItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MedicinesTableFilterComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get stock => $composableBuilder(
      column: $table.stock, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imageUrl => $composableBuilder(
      column: $table.imageUrl, builder: (column) => ColumnFilters(column));

  Expression<bool> pharmacyOrderItemsRefs(
      Expression<bool> Function($$PharmacyOrderItemsTableFilterComposer f) f) {
    final $$PharmacyOrderItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.pharmacyOrderItems,
        getReferencedColumn: (t) => t.medicineId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrderItemsTableFilterComposer(
              $db: $db,
              $table: $db.pharmacyOrderItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MedicinesTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get stock => $composableBuilder(
      column: $table.stock, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imageUrl => $composableBuilder(
      column: $table.imageUrl, builder: (column) => ColumnOrderings(column));
}

class $$MedicinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableAnnotationComposer({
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

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<int> get stock =>
      $composableBuilder(column: $table.stock, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  Expression<T> pharmacyOrderItemsRefs<T extends Object>(
      Expression<T> Function($$PharmacyOrderItemsTableAnnotationComposer a) f) {
    final $$PharmacyOrderItemsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.pharmacyOrderItems,
            getReferencedColumn: (t) => t.medicineId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$PharmacyOrderItemsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.pharmacyOrderItems,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$MedicinesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MedicinesTable,
    Medicine,
    $$MedicinesTableFilterComposer,
    $$MedicinesTableOrderingComposer,
    $$MedicinesTableAnnotationComposer,
    $$MedicinesTableCreateCompanionBuilder,
    $$MedicinesTableUpdateCompanionBuilder,
    (Medicine, $$MedicinesTableReferences),
    Medicine,
    PrefetchHooks Function({bool pharmacyOrderItemsRefs})> {
  $$MedicinesTableTableManager(_$AppDatabase db, $MedicinesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<double> price = const Value.absent(),
            Value<int> stock = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String?> imageUrl = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MedicinesCompanion(
            id: id,
            name: name,
            category: category,
            price: price,
            stock: stock,
            description: description,
            imageUrl: imageUrl,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String category,
            required double price,
            required int stock,
            required String description,
            Value<String?> imageUrl = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MedicinesCompanion.insert(
            id: id,
            name: name,
            category: category,
            price: price,
            stock: stock,
            description: description,
            imageUrl: imageUrl,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MedicinesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({pharmacyOrderItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (pharmacyOrderItemsRefs) db.pharmacyOrderItems
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pharmacyOrderItemsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$MedicinesTableReferences
                            ._pharmacyOrderItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MedicinesTableReferences(db, table, p0)
                                .pharmacyOrderItemsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.medicineId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MedicinesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MedicinesTable,
    Medicine,
    $$MedicinesTableFilterComposer,
    $$MedicinesTableOrderingComposer,
    $$MedicinesTableAnnotationComposer,
    $$MedicinesTableCreateCompanionBuilder,
    $$MedicinesTableUpdateCompanionBuilder,
    (Medicine, $$MedicinesTableReferences),
    Medicine,
    PrefetchHooks Function({bool pharmacyOrderItemsRefs})>;
typedef $$PharmacyOrdersTableCreateCompanionBuilder = PharmacyOrdersCompanion
    Function({
  required String id,
  required String patientId,
  required double totalAmount,
  required String deliveryAddress,
  required String status,
  Value<String> paymentStatus,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$PharmacyOrdersTableUpdateCompanionBuilder = PharmacyOrdersCompanion
    Function({
  Value<String> id,
  Value<String> patientId,
  Value<double> totalAmount,
  Value<String> deliveryAddress,
  Value<String> status,
  Value<String> paymentStatus,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$PharmacyOrdersTableReferences
    extends BaseReferences<_$AppDatabase, $PharmacyOrdersTable, PharmacyOrder> {
  $$PharmacyOrdersTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _patientIdTable(_$AppDatabase db) => db.users.createAlias(
      $_aliasNameGenerator(db.pharmacyOrders.patientId, db.users.id));

  $$UsersTableProcessedTableManager get patientId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.patientId));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PharmacyOrderItemsTable, List<PharmacyOrderItem>>
      _pharmacyOrderItemsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.pharmacyOrderItems,
              aliasName: $_aliasNameGenerator(
                  db.pharmacyOrders.id, db.pharmacyOrderItems.orderId));

  $$PharmacyOrderItemsTableProcessedTableManager get pharmacyOrderItemsRefs {
    final manager =
        $$PharmacyOrderItemsTableTableManager($_db, $_db.pharmacyOrderItems)
            .filter((f) => f.orderId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_pharmacyOrderItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DeliveriesTable, List<Delivery>>
      _deliveriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.deliveries,
              aliasName: $_aliasNameGenerator(
                  db.pharmacyOrders.id, db.deliveries.orderId));

  $$DeliveriesTableProcessedTableManager get deliveriesRefs {
    final manager = $$DeliveriesTableTableManager($_db, $_db.deliveries)
        .filter((f) => f.orderId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_deliveriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PharmacyOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $PharmacyOrdersTable> {
  $$PharmacyOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deliveryAddress => $composableBuilder(
      column: $table.deliveryAddress,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentStatus => $composableBuilder(
      column: $table.paymentStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get patientId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> pharmacyOrderItemsRefs(
      Expression<bool> Function($$PharmacyOrderItemsTableFilterComposer f) f) {
    final $$PharmacyOrderItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.pharmacyOrderItems,
        getReferencedColumn: (t) => t.orderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrderItemsTableFilterComposer(
              $db: $db,
              $table: $db.pharmacyOrderItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> deliveriesRefs(
      Expression<bool> Function($$DeliveriesTableFilterComposer f) f) {
    final $$DeliveriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.deliveries,
        getReferencedColumn: (t) => t.orderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveriesTableFilterComposer(
              $db: $db,
              $table: $db.deliveries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PharmacyOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $PharmacyOrdersTable> {
  $$PharmacyOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deliveryAddress => $composableBuilder(
      column: $table.deliveryAddress,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentStatus => $composableBuilder(
      column: $table.paymentStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get patientId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PharmacyOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PharmacyOrdersTable> {
  $$PharmacyOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => column);

  GeneratedColumn<String> get deliveryAddress => $composableBuilder(
      column: $table.deliveryAddress, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get paymentStatus => $composableBuilder(
      column: $table.paymentStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get patientId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> pharmacyOrderItemsRefs<T extends Object>(
      Expression<T> Function($$PharmacyOrderItemsTableAnnotationComposer a) f) {
    final $$PharmacyOrderItemsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.pharmacyOrderItems,
            getReferencedColumn: (t) => t.orderId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$PharmacyOrderItemsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.pharmacyOrderItems,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> deliveriesRefs<T extends Object>(
      Expression<T> Function($$DeliveriesTableAnnotationComposer a) f) {
    final $$DeliveriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.deliveries,
        getReferencedColumn: (t) => t.orderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveriesTableAnnotationComposer(
              $db: $db,
              $table: $db.deliveries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PharmacyOrdersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PharmacyOrdersTable,
    PharmacyOrder,
    $$PharmacyOrdersTableFilterComposer,
    $$PharmacyOrdersTableOrderingComposer,
    $$PharmacyOrdersTableAnnotationComposer,
    $$PharmacyOrdersTableCreateCompanionBuilder,
    $$PharmacyOrdersTableUpdateCompanionBuilder,
    (PharmacyOrder, $$PharmacyOrdersTableReferences),
    PharmacyOrder,
    PrefetchHooks Function(
        {bool patientId, bool pharmacyOrderItemsRefs, bool deliveriesRefs})> {
  $$PharmacyOrdersTableTableManager(
      _$AppDatabase db, $PharmacyOrdersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PharmacyOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PharmacyOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PharmacyOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<double> totalAmount = const Value.absent(),
            Value<String> deliveryAddress = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> paymentStatus = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PharmacyOrdersCompanion(
            id: id,
            patientId: patientId,
            totalAmount: totalAmount,
            deliveryAddress: deliveryAddress,
            status: status,
            paymentStatus: paymentStatus,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String patientId,
            required double totalAmount,
            required String deliveryAddress,
            required String status,
            Value<String> paymentStatus = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PharmacyOrdersCompanion.insert(
            id: id,
            patientId: patientId,
            totalAmount: totalAmount,
            deliveryAddress: deliveryAddress,
            status: status,
            paymentStatus: paymentStatus,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PharmacyOrdersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {patientId = false,
              pharmacyOrderItemsRefs = false,
              deliveriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (pharmacyOrderItemsRefs) db.pharmacyOrderItems,
                if (deliveriesRefs) db.deliveries
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (patientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patientId,
                    referencedTable:
                        $$PharmacyOrdersTableReferences._patientIdTable(db),
                    referencedColumn:
                        $$PharmacyOrdersTableReferences._patientIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pharmacyOrderItemsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$PharmacyOrdersTableReferences
                            ._pharmacyOrderItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PharmacyOrdersTableReferences(db, table, p0)
                                .pharmacyOrderItemsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.orderId == item.id),
                        typedResults: items),
                  if (deliveriesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$PharmacyOrdersTableReferences
                            ._deliveriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PharmacyOrdersTableReferences(db, table, p0)
                                .deliveriesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.orderId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PharmacyOrdersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PharmacyOrdersTable,
    PharmacyOrder,
    $$PharmacyOrdersTableFilterComposer,
    $$PharmacyOrdersTableOrderingComposer,
    $$PharmacyOrdersTableAnnotationComposer,
    $$PharmacyOrdersTableCreateCompanionBuilder,
    $$PharmacyOrdersTableUpdateCompanionBuilder,
    (PharmacyOrder, $$PharmacyOrdersTableReferences),
    PharmacyOrder,
    PrefetchHooks Function(
        {bool patientId, bool pharmacyOrderItemsRefs, bool deliveriesRefs})>;
typedef $$PharmacyOrderItemsTableCreateCompanionBuilder
    = PharmacyOrderItemsCompanion Function({
  required String id,
  required String orderId,
  required String medicineId,
  required int quantity,
  required double unitPrice,
  Value<int> rowid,
});
typedef $$PharmacyOrderItemsTableUpdateCompanionBuilder
    = PharmacyOrderItemsCompanion Function({
  Value<String> id,
  Value<String> orderId,
  Value<String> medicineId,
  Value<int> quantity,
  Value<double> unitPrice,
  Value<int> rowid,
});

final class $$PharmacyOrderItemsTableReferences extends BaseReferences<
    _$AppDatabase, $PharmacyOrderItemsTable, PharmacyOrderItem> {
  $$PharmacyOrderItemsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $PharmacyOrdersTable _orderIdTable(_$AppDatabase db) =>
      db.pharmacyOrders.createAlias($_aliasNameGenerator(
          db.pharmacyOrderItems.orderId, db.pharmacyOrders.id));

  $$PharmacyOrdersTableProcessedTableManager get orderId {
    final manager = $$PharmacyOrdersTableTableManager($_db, $_db.pharmacyOrders)
        .filter((f) => f.id($_item.orderId));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $MedicinesTable _medicineIdTable(_$AppDatabase db) =>
      db.medicines.createAlias($_aliasNameGenerator(
          db.pharmacyOrderItems.medicineId, db.medicines.id));

  $$MedicinesTableProcessedTableManager get medicineId {
    final manager = $$MedicinesTableTableManager($_db, $_db.medicines)
        .filter((f) => f.id($_item.medicineId));
    final item = $_typedResult.readTableOrNull(_medicineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PharmacyOrderItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PharmacyOrderItemsTable> {
  $$PharmacyOrderItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get unitPrice => $composableBuilder(
      column: $table.unitPrice, builder: (column) => ColumnFilters(column));

  $$PharmacyOrdersTableFilterComposer get orderId {
    final $$PharmacyOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.orderId,
        referencedTable: $db.pharmacyOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrdersTableFilterComposer(
              $db: $db,
              $table: $db.pharmacyOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MedicinesTableFilterComposer get medicineId {
    final $$MedicinesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.medicineId,
        referencedTable: $db.medicines,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicinesTableFilterComposer(
              $db: $db,
              $table: $db.medicines,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PharmacyOrderItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PharmacyOrderItemsTable> {
  $$PharmacyOrderItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get unitPrice => $composableBuilder(
      column: $table.unitPrice, builder: (column) => ColumnOrderings(column));

  $$PharmacyOrdersTableOrderingComposer get orderId {
    final $$PharmacyOrdersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.orderId,
        referencedTable: $db.pharmacyOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrdersTableOrderingComposer(
              $db: $db,
              $table: $db.pharmacyOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MedicinesTableOrderingComposer get medicineId {
    final $$MedicinesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.medicineId,
        referencedTable: $db.medicines,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicinesTableOrderingComposer(
              $db: $db,
              $table: $db.medicines,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PharmacyOrderItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PharmacyOrderItemsTable> {
  $$PharmacyOrderItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get unitPrice =>
      $composableBuilder(column: $table.unitPrice, builder: (column) => column);

  $$PharmacyOrdersTableAnnotationComposer get orderId {
    final $$PharmacyOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.orderId,
        referencedTable: $db.pharmacyOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.pharmacyOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MedicinesTableAnnotationComposer get medicineId {
    final $$MedicinesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.medicineId,
        referencedTable: $db.medicines,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicinesTableAnnotationComposer(
              $db: $db,
              $table: $db.medicines,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PharmacyOrderItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PharmacyOrderItemsTable,
    PharmacyOrderItem,
    $$PharmacyOrderItemsTableFilterComposer,
    $$PharmacyOrderItemsTableOrderingComposer,
    $$PharmacyOrderItemsTableAnnotationComposer,
    $$PharmacyOrderItemsTableCreateCompanionBuilder,
    $$PharmacyOrderItemsTableUpdateCompanionBuilder,
    (PharmacyOrderItem, $$PharmacyOrderItemsTableReferences),
    PharmacyOrderItem,
    PrefetchHooks Function({bool orderId, bool medicineId})> {
  $$PharmacyOrderItemsTableTableManager(
      _$AppDatabase db, $PharmacyOrderItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PharmacyOrderItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PharmacyOrderItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PharmacyOrderItemsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> orderId = const Value.absent(),
            Value<String> medicineId = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<double> unitPrice = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PharmacyOrderItemsCompanion(
            id: id,
            orderId: orderId,
            medicineId: medicineId,
            quantity: quantity,
            unitPrice: unitPrice,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String orderId,
            required String medicineId,
            required int quantity,
            required double unitPrice,
            Value<int> rowid = const Value.absent(),
          }) =>
              PharmacyOrderItemsCompanion.insert(
            id: id,
            orderId: orderId,
            medicineId: medicineId,
            quantity: quantity,
            unitPrice: unitPrice,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PharmacyOrderItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({orderId = false, medicineId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (orderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.orderId,
                    referencedTable:
                        $$PharmacyOrderItemsTableReferences._orderIdTable(db),
                    referencedColumn: $$PharmacyOrderItemsTableReferences
                        ._orderIdTable(db)
                        .id,
                  ) as T;
                }
                if (medicineId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.medicineId,
                    referencedTable: $$PharmacyOrderItemsTableReferences
                        ._medicineIdTable(db),
                    referencedColumn: $$PharmacyOrderItemsTableReferences
                        ._medicineIdTable(db)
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
        ));
}

typedef $$PharmacyOrderItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PharmacyOrderItemsTable,
    PharmacyOrderItem,
    $$PharmacyOrderItemsTableFilterComposer,
    $$PharmacyOrderItemsTableOrderingComposer,
    $$PharmacyOrderItemsTableAnnotationComposer,
    $$PharmacyOrderItemsTableCreateCompanionBuilder,
    $$PharmacyOrderItemsTableUpdateCompanionBuilder,
    (PharmacyOrderItem, $$PharmacyOrderItemsTableReferences),
    PharmacyOrderItem,
    PrefetchHooks Function({bool orderId, bool medicineId})>;
typedef $$DeliveriesTableCreateCompanionBuilder = DeliveriesCompanion Function({
  required String id,
  required String orderId,
  Value<String?> deliveryPartnerId,
  required String pickupAddress,
  required String deliveryAddress,
  required String status,
  Value<DateTime?> assignedAt,
  Value<DateTime?> deliveredAt,
  Value<int> rowid,
});
typedef $$DeliveriesTableUpdateCompanionBuilder = DeliveriesCompanion Function({
  Value<String> id,
  Value<String> orderId,
  Value<String?> deliveryPartnerId,
  Value<String> pickupAddress,
  Value<String> deliveryAddress,
  Value<String> status,
  Value<DateTime?> assignedAt,
  Value<DateTime?> deliveredAt,
  Value<int> rowid,
});

final class $$DeliveriesTableReferences
    extends BaseReferences<_$AppDatabase, $DeliveriesTable, Delivery> {
  $$DeliveriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PharmacyOrdersTable _orderIdTable(_$AppDatabase db) =>
      db.pharmacyOrders.createAlias(
          $_aliasNameGenerator(db.deliveries.orderId, db.pharmacyOrders.id));

  $$PharmacyOrdersTableProcessedTableManager get orderId {
    final manager = $$PharmacyOrdersTableTableManager($_db, $_db.pharmacyOrders)
        .filter((f) => f.id($_item.orderId));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $DeliveryPartnerProfilesTable _deliveryPartnerIdTable(
          _$AppDatabase db) =>
      db.deliveryPartnerProfiles.createAlias($_aliasNameGenerator(
          db.deliveries.deliveryPartnerId, db.deliveryPartnerProfiles.id));

  $$DeliveryPartnerProfilesTableProcessedTableManager? get deliveryPartnerId {
    if ($_item.deliveryPartnerId == null) return null;
    final manager = $$DeliveryPartnerProfilesTableTableManager(
            $_db, $_db.deliveryPartnerProfiles)
        .filter((f) => f.id($_item.deliveryPartnerId!));
    final item = $_typedResult.readTableOrNull(_deliveryPartnerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$DeliveryStatusLogsTable, List<DeliveryStatusLog>>
      _deliveryStatusLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.deliveryStatusLogs,
              aliasName: $_aliasNameGenerator(
                  db.deliveries.id, db.deliveryStatusLogs.deliveryId));

  $$DeliveryStatusLogsTableProcessedTableManager get deliveryStatusLogsRefs {
    final manager =
        $$DeliveryStatusLogsTableTableManager($_db, $_db.deliveryStatusLogs)
            .filter((f) => f.deliveryId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_deliveryStatusLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DeliveriesTableFilterComposer
    extends Composer<_$AppDatabase, $DeliveriesTable> {
  $$DeliveriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pickupAddress => $composableBuilder(
      column: $table.pickupAddress, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deliveryAddress => $composableBuilder(
      column: $table.deliveryAddress,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get assignedAt => $composableBuilder(
      column: $table.assignedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deliveredAt => $composableBuilder(
      column: $table.deliveredAt, builder: (column) => ColumnFilters(column));

  $$PharmacyOrdersTableFilterComposer get orderId {
    final $$PharmacyOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.orderId,
        referencedTable: $db.pharmacyOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrdersTableFilterComposer(
              $db: $db,
              $table: $db.pharmacyOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DeliveryPartnerProfilesTableFilterComposer get deliveryPartnerId {
    final $$DeliveryPartnerProfilesTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.deliveryPartnerId,
            referencedTable: $db.deliveryPartnerProfiles,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DeliveryPartnerProfilesTableFilterComposer(
                  $db: $db,
                  $table: $db.deliveryPartnerProfiles,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<bool> deliveryStatusLogsRefs(
      Expression<bool> Function($$DeliveryStatusLogsTableFilterComposer f) f) {
    final $$DeliveryStatusLogsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.deliveryStatusLogs,
        getReferencedColumn: (t) => t.deliveryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveryStatusLogsTableFilterComposer(
              $db: $db,
              $table: $db.deliveryStatusLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DeliveriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DeliveriesTable> {
  $$DeliveriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pickupAddress => $composableBuilder(
      column: $table.pickupAddress,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deliveryAddress => $composableBuilder(
      column: $table.deliveryAddress,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get assignedAt => $composableBuilder(
      column: $table.assignedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deliveredAt => $composableBuilder(
      column: $table.deliveredAt, builder: (column) => ColumnOrderings(column));

  $$PharmacyOrdersTableOrderingComposer get orderId {
    final $$PharmacyOrdersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.orderId,
        referencedTable: $db.pharmacyOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrdersTableOrderingComposer(
              $db: $db,
              $table: $db.pharmacyOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DeliveryPartnerProfilesTableOrderingComposer get deliveryPartnerId {
    final $$DeliveryPartnerProfilesTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.deliveryPartnerId,
            referencedTable: $db.deliveryPartnerProfiles,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DeliveryPartnerProfilesTableOrderingComposer(
                  $db: $db,
                  $table: $db.deliveryPartnerProfiles,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$DeliveriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeliveriesTable> {
  $$DeliveriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pickupAddress => $composableBuilder(
      column: $table.pickupAddress, builder: (column) => column);

  GeneratedColumn<String> get deliveryAddress => $composableBuilder(
      column: $table.deliveryAddress, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get assignedAt => $composableBuilder(
      column: $table.assignedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deliveredAt => $composableBuilder(
      column: $table.deliveredAt, builder: (column) => column);

  $$PharmacyOrdersTableAnnotationComposer get orderId {
    final $$PharmacyOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.orderId,
        referencedTable: $db.pharmacyOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.pharmacyOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DeliveryPartnerProfilesTableAnnotationComposer get deliveryPartnerId {
    final $$DeliveryPartnerProfilesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.deliveryPartnerId,
            referencedTable: $db.deliveryPartnerProfiles,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DeliveryPartnerProfilesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.deliveryPartnerProfiles,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> deliveryStatusLogsRefs<T extends Object>(
      Expression<T> Function($$DeliveryStatusLogsTableAnnotationComposer a) f) {
    final $$DeliveryStatusLogsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.deliveryStatusLogs,
            getReferencedColumn: (t) => t.deliveryId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DeliveryStatusLogsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.deliveryStatusLogs,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$DeliveriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DeliveriesTable,
    Delivery,
    $$DeliveriesTableFilterComposer,
    $$DeliveriesTableOrderingComposer,
    $$DeliveriesTableAnnotationComposer,
    $$DeliveriesTableCreateCompanionBuilder,
    $$DeliveriesTableUpdateCompanionBuilder,
    (Delivery, $$DeliveriesTableReferences),
    Delivery,
    PrefetchHooks Function(
        {bool orderId, bool deliveryPartnerId, bool deliveryStatusLogsRefs})> {
  $$DeliveriesTableTableManager(_$AppDatabase db, $DeliveriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeliveriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeliveriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeliveriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> orderId = const Value.absent(),
            Value<String?> deliveryPartnerId = const Value.absent(),
            Value<String> pickupAddress = const Value.absent(),
            Value<String> deliveryAddress = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime?> assignedAt = const Value.absent(),
            Value<DateTime?> deliveredAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DeliveriesCompanion(
            id: id,
            orderId: orderId,
            deliveryPartnerId: deliveryPartnerId,
            pickupAddress: pickupAddress,
            deliveryAddress: deliveryAddress,
            status: status,
            assignedAt: assignedAt,
            deliveredAt: deliveredAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String orderId,
            Value<String?> deliveryPartnerId = const Value.absent(),
            required String pickupAddress,
            required String deliveryAddress,
            required String status,
            Value<DateTime?> assignedAt = const Value.absent(),
            Value<DateTime?> deliveredAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DeliveriesCompanion.insert(
            id: id,
            orderId: orderId,
            deliveryPartnerId: deliveryPartnerId,
            pickupAddress: pickupAddress,
            deliveryAddress: deliveryAddress,
            status: status,
            assignedAt: assignedAt,
            deliveredAt: deliveredAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DeliveriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {orderId = false,
              deliveryPartnerId = false,
              deliveryStatusLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (deliveryStatusLogsRefs) db.deliveryStatusLogs
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (orderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.orderId,
                    referencedTable:
                        $$DeliveriesTableReferences._orderIdTable(db),
                    referencedColumn:
                        $$DeliveriesTableReferences._orderIdTable(db).id,
                  ) as T;
                }
                if (deliveryPartnerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.deliveryPartnerId,
                    referencedTable:
                        $$DeliveriesTableReferences._deliveryPartnerIdTable(db),
                    referencedColumn: $$DeliveriesTableReferences
                        ._deliveryPartnerIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (deliveryStatusLogsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$DeliveriesTableReferences
                            ._deliveryStatusLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DeliveriesTableReferences(db, table, p0)
                                .deliveryStatusLogsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.deliveryId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DeliveriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DeliveriesTable,
    Delivery,
    $$DeliveriesTableFilterComposer,
    $$DeliveriesTableOrderingComposer,
    $$DeliveriesTableAnnotationComposer,
    $$DeliveriesTableCreateCompanionBuilder,
    $$DeliveriesTableUpdateCompanionBuilder,
    (Delivery, $$DeliveriesTableReferences),
    Delivery,
    PrefetchHooks Function(
        {bool orderId, bool deliveryPartnerId, bool deliveryStatusLogsRefs})>;
typedef $$DeliveryStatusLogsTableCreateCompanionBuilder
    = DeliveryStatusLogsCompanion Function({
  required String id,
  required String deliveryId,
  required String status,
  Value<DateTime> timestamp,
  Value<double?> lat,
  Value<double?> lng,
  Value<String?> note,
  Value<int> rowid,
});
typedef $$DeliveryStatusLogsTableUpdateCompanionBuilder
    = DeliveryStatusLogsCompanion Function({
  Value<String> id,
  Value<String> deliveryId,
  Value<String> status,
  Value<DateTime> timestamp,
  Value<double?> lat,
  Value<double?> lng,
  Value<String?> note,
  Value<int> rowid,
});

final class $$DeliveryStatusLogsTableReferences extends BaseReferences<
    _$AppDatabase, $DeliveryStatusLogsTable, DeliveryStatusLog> {
  $$DeliveryStatusLogsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DeliveriesTable _deliveryIdTable(_$AppDatabase db) =>
      db.deliveries.createAlias($_aliasNameGenerator(
          db.deliveryStatusLogs.deliveryId, db.deliveries.id));

  $$DeliveriesTableProcessedTableManager get deliveryId {
    final manager = $$DeliveriesTableTableManager($_db, $_db.deliveries)
        .filter((f) => f.id($_item.deliveryId));
    final item = $_typedResult.readTableOrNull(_deliveryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DeliveryStatusLogsTableFilterComposer
    extends Composer<_$AppDatabase, $DeliveryStatusLogsTable> {
  $$DeliveryStatusLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get lat => $composableBuilder(
      column: $table.lat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get lng => $composableBuilder(
      column: $table.lng, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  $$DeliveriesTableFilterComposer get deliveryId {
    final $$DeliveriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.deliveryId,
        referencedTable: $db.deliveries,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveriesTableFilterComposer(
              $db: $db,
              $table: $db.deliveries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DeliveryStatusLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $DeliveryStatusLogsTable> {
  $$DeliveryStatusLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get lat => $composableBuilder(
      column: $table.lat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get lng => $composableBuilder(
      column: $table.lng, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  $$DeliveriesTableOrderingComposer get deliveryId {
    final $$DeliveriesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.deliveryId,
        referencedTable: $db.deliveries,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveriesTableOrderingComposer(
              $db: $db,
              $table: $db.deliveries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DeliveryStatusLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeliveryStatusLogsTable> {
  $$DeliveryStatusLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$DeliveriesTableAnnotationComposer get deliveryId {
    final $$DeliveriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.deliveryId,
        referencedTable: $db.deliveries,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveriesTableAnnotationComposer(
              $db: $db,
              $table: $db.deliveries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DeliveryStatusLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DeliveryStatusLogsTable,
    DeliveryStatusLog,
    $$DeliveryStatusLogsTableFilterComposer,
    $$DeliveryStatusLogsTableOrderingComposer,
    $$DeliveryStatusLogsTableAnnotationComposer,
    $$DeliveryStatusLogsTableCreateCompanionBuilder,
    $$DeliveryStatusLogsTableUpdateCompanionBuilder,
    (DeliveryStatusLog, $$DeliveryStatusLogsTableReferences),
    DeliveryStatusLog,
    PrefetchHooks Function({bool deliveryId})> {
  $$DeliveryStatusLogsTableTableManager(
      _$AppDatabase db, $DeliveryStatusLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeliveryStatusLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeliveryStatusLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeliveryStatusLogsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> deliveryId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<double?> lat = const Value.absent(),
            Value<double?> lng = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DeliveryStatusLogsCompanion(
            id: id,
            deliveryId: deliveryId,
            status: status,
            timestamp: timestamp,
            lat: lat,
            lng: lng,
            note: note,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String deliveryId,
            required String status,
            Value<DateTime> timestamp = const Value.absent(),
            Value<double?> lat = const Value.absent(),
            Value<double?> lng = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DeliveryStatusLogsCompanion.insert(
            id: id,
            deliveryId: deliveryId,
            status: status,
            timestamp: timestamp,
            lat: lat,
            lng: lng,
            note: note,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DeliveryStatusLogsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({deliveryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (deliveryId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.deliveryId,
                    referencedTable: $$DeliveryStatusLogsTableReferences
                        ._deliveryIdTable(db),
                    referencedColumn: $$DeliveryStatusLogsTableReferences
                        ._deliveryIdTable(db)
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
        ));
}

typedef $$DeliveryStatusLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DeliveryStatusLogsTable,
    DeliveryStatusLog,
    $$DeliveryStatusLogsTableFilterComposer,
    $$DeliveryStatusLogsTableOrderingComposer,
    $$DeliveryStatusLogsTableAnnotationComposer,
    $$DeliveryStatusLogsTableCreateCompanionBuilder,
    $$DeliveryStatusLogsTableUpdateCompanionBuilder,
    (DeliveryStatusLog, $$DeliveryStatusLogsTableReferences),
    DeliveryStatusLog,
    PrefetchHooks Function({bool deliveryId})>;
typedef $$LabsTableCreateCompanionBuilder = LabsCompanion Function({
  required String id,
  required String name,
  required String address,
  required String contactNumber,
  Value<double> rating,
  Value<bool> isAvailable,
  Value<int> rowid,
});
typedef $$LabsTableUpdateCompanionBuilder = LabsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> address,
  Value<String> contactNumber,
  Value<double> rating,
  Value<bool> isAvailable,
  Value<int> rowid,
});

final class $$LabsTableReferences
    extends BaseReferences<_$AppDatabase, $LabsTable, Lab> {
  $$LabsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LabTestsTable, List<LabTest>> _labTestsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.labTests,
          aliasName: $_aliasNameGenerator(db.labs.id, db.labTests.labId));

  $$LabTestsTableProcessedTableManager get labTestsRefs {
    final manager = $$LabTestsTableTableManager($_db, $_db.labTests)
        .filter((f) => f.labId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_labTestsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$LabOrdersTable, List<LabOrder>>
      _labOrdersRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.labOrders,
              aliasName: $_aliasNameGenerator(db.labs.id, db.labOrders.labId));

  $$LabOrdersTableProcessedTableManager get labOrdersRefs {
    final manager = $$LabOrdersTableTableManager($_db, $_db.labOrders)
        .filter((f) => f.labId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_labOrdersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LabsTableFilterComposer extends Composer<_$AppDatabase, $LabsTable> {
  $$LabsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contactNumber => $composableBuilder(
      column: $table.contactNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isAvailable => $composableBuilder(
      column: $table.isAvailable, builder: (column) => ColumnFilters(column));

  Expression<bool> labTestsRefs(
      Expression<bool> Function($$LabTestsTableFilterComposer f) f) {
    final $$LabTestsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labTests,
        getReferencedColumn: (t) => t.labId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabTestsTableFilterComposer(
              $db: $db,
              $table: $db.labTests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> labOrdersRefs(
      Expression<bool> Function($$LabOrdersTableFilterComposer f) f) {
    final $$LabOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.labId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableFilterComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LabsTableOrderingComposer extends Composer<_$AppDatabase, $LabsTable> {
  $$LabsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contactNumber => $composableBuilder(
      column: $table.contactNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isAvailable => $composableBuilder(
      column: $table.isAvailable, builder: (column) => ColumnOrderings(column));
}

class $$LabsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LabsTable> {
  $$LabsTableAnnotationComposer({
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

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get contactNumber => $composableBuilder(
      column: $table.contactNumber, builder: (column) => column);

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<bool> get isAvailable => $composableBuilder(
      column: $table.isAvailable, builder: (column) => column);

  Expression<T> labTestsRefs<T extends Object>(
      Expression<T> Function($$LabTestsTableAnnotationComposer a) f) {
    final $$LabTestsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labTests,
        getReferencedColumn: (t) => t.labId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabTestsTableAnnotationComposer(
              $db: $db,
              $table: $db.labTests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> labOrdersRefs<T extends Object>(
      Expression<T> Function($$LabOrdersTableAnnotationComposer a) f) {
    final $$LabOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.labId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LabsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LabsTable,
    Lab,
    $$LabsTableFilterComposer,
    $$LabsTableOrderingComposer,
    $$LabsTableAnnotationComposer,
    $$LabsTableCreateCompanionBuilder,
    $$LabsTableUpdateCompanionBuilder,
    (Lab, $$LabsTableReferences),
    Lab,
    PrefetchHooks Function({bool labTestsRefs, bool labOrdersRefs})> {
  $$LabsTableTableManager(_$AppDatabase db, $LabsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LabsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LabsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LabsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> address = const Value.absent(),
            Value<String> contactNumber = const Value.absent(),
            Value<double> rating = const Value.absent(),
            Value<bool> isAvailable = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LabsCompanion(
            id: id,
            name: name,
            address: address,
            contactNumber: contactNumber,
            rating: rating,
            isAvailable: isAvailable,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String address,
            required String contactNumber,
            Value<double> rating = const Value.absent(),
            Value<bool> isAvailable = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LabsCompanion.insert(
            id: id,
            name: name,
            address: address,
            contactNumber: contactNumber,
            rating: rating,
            isAvailable: isAvailable,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$LabsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {labTestsRefs = false, labOrdersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (labTestsRefs) db.labTests,
                if (labOrdersRefs) db.labOrders
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (labTestsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$LabsTableReferences._labTestsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LabsTableReferences(db, table, p0).labTestsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.labId == item.id),
                        typedResults: items),
                  if (labOrdersRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$LabsTableReferences._labOrdersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LabsTableReferences(db, table, p0).labOrdersRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.labId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LabsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LabsTable,
    Lab,
    $$LabsTableFilterComposer,
    $$LabsTableOrderingComposer,
    $$LabsTableAnnotationComposer,
    $$LabsTableCreateCompanionBuilder,
    $$LabsTableUpdateCompanionBuilder,
    (Lab, $$LabsTableReferences),
    Lab,
    PrefetchHooks Function({bool labTestsRefs, bool labOrdersRefs})>;
typedef $$LabTestsTableCreateCompanionBuilder = LabTestsCompanion Function({
  required String id,
  required String labId,
  required String testName,
  required String category,
  required double price,
  required int turnaroundHours,
  required String description,
  Value<int> rowid,
});
typedef $$LabTestsTableUpdateCompanionBuilder = LabTestsCompanion Function({
  Value<String> id,
  Value<String> labId,
  Value<String> testName,
  Value<String> category,
  Value<double> price,
  Value<int> turnaroundHours,
  Value<String> description,
  Value<int> rowid,
});

final class $$LabTestsTableReferences
    extends BaseReferences<_$AppDatabase, $LabTestsTable, LabTest> {
  $$LabTestsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LabsTable _labIdTable(_$AppDatabase db) =>
      db.labs.createAlias($_aliasNameGenerator(db.labTests.labId, db.labs.id));

  $$LabsTableProcessedTableManager get labId {
    final manager = $$LabsTableTableManager($_db, $_db.labs)
        .filter((f) => f.id($_item.labId));
    final item = $_typedResult.readTableOrNull(_labIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$LabOrderItemsTable, List<LabOrderItem>>
      _labOrderItemsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.labOrderItems,
              aliasName: $_aliasNameGenerator(
                  db.labTests.id, db.labOrderItems.labTestId));

  $$LabOrderItemsTableProcessedTableManager get labOrderItemsRefs {
    final manager = $$LabOrderItemsTableTableManager($_db, $_db.labOrderItems)
        .filter((f) => f.labTestId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_labOrderItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LabTestsTableFilterComposer
    extends Composer<_$AppDatabase, $LabTestsTable> {
  $$LabTestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get testName => $composableBuilder(
      column: $table.testName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get turnaroundHours => $composableBuilder(
      column: $table.turnaroundHours,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  $$LabsTableFilterComposer get labId {
    final $$LabsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labId,
        referencedTable: $db.labs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabsTableFilterComposer(
              $db: $db,
              $table: $db.labs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> labOrderItemsRefs(
      Expression<bool> Function($$LabOrderItemsTableFilterComposer f) f) {
    final $$LabOrderItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labOrderItems,
        getReferencedColumn: (t) => t.labTestId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrderItemsTableFilterComposer(
              $db: $db,
              $table: $db.labOrderItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LabTestsTableOrderingComposer
    extends Composer<_$AppDatabase, $LabTestsTable> {
  $$LabTestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get testName => $composableBuilder(
      column: $table.testName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get turnaroundHours => $composableBuilder(
      column: $table.turnaroundHours,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  $$LabsTableOrderingComposer get labId {
    final $$LabsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labId,
        referencedTable: $db.labs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabsTableOrderingComposer(
              $db: $db,
              $table: $db.labs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LabTestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LabTestsTable> {
  $$LabTestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get testName =>
      $composableBuilder(column: $table.testName, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<int> get turnaroundHours => $composableBuilder(
      column: $table.turnaroundHours, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  $$LabsTableAnnotationComposer get labId {
    final $$LabsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labId,
        referencedTable: $db.labs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabsTableAnnotationComposer(
              $db: $db,
              $table: $db.labs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> labOrderItemsRefs<T extends Object>(
      Expression<T> Function($$LabOrderItemsTableAnnotationComposer a) f) {
    final $$LabOrderItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labOrderItems,
        getReferencedColumn: (t) => t.labTestId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrderItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.labOrderItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LabTestsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LabTestsTable,
    LabTest,
    $$LabTestsTableFilterComposer,
    $$LabTestsTableOrderingComposer,
    $$LabTestsTableAnnotationComposer,
    $$LabTestsTableCreateCompanionBuilder,
    $$LabTestsTableUpdateCompanionBuilder,
    (LabTest, $$LabTestsTableReferences),
    LabTest,
    PrefetchHooks Function({bool labId, bool labOrderItemsRefs})> {
  $$LabTestsTableTableManager(_$AppDatabase db, $LabTestsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LabTestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LabTestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LabTestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> labId = const Value.absent(),
            Value<String> testName = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<double> price = const Value.absent(),
            Value<int> turnaroundHours = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LabTestsCompanion(
            id: id,
            labId: labId,
            testName: testName,
            category: category,
            price: price,
            turnaroundHours: turnaroundHours,
            description: description,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String labId,
            required String testName,
            required String category,
            required double price,
            required int turnaroundHours,
            required String description,
            Value<int> rowid = const Value.absent(),
          }) =>
              LabTestsCompanion.insert(
            id: id,
            labId: labId,
            testName: testName,
            category: category,
            price: price,
            turnaroundHours: turnaroundHours,
            description: description,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$LabTestsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({labId = false, labOrderItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (labOrderItemsRefs) db.labOrderItems
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (labId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.labId,
                    referencedTable: $$LabTestsTableReferences._labIdTable(db),
                    referencedColumn:
                        $$LabTestsTableReferences._labIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (labOrderItemsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$LabTestsTableReferences
                            ._labOrderItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LabTestsTableReferences(db, table, p0)
                                .labOrderItemsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.labTestId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LabTestsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LabTestsTable,
    LabTest,
    $$LabTestsTableFilterComposer,
    $$LabTestsTableOrderingComposer,
    $$LabTestsTableAnnotationComposer,
    $$LabTestsTableCreateCompanionBuilder,
    $$LabTestsTableUpdateCompanionBuilder,
    (LabTest, $$LabTestsTableReferences),
    LabTest,
    PrefetchHooks Function({bool labId, bool labOrderItemsRefs})>;
typedef $$LabOrdersTableCreateCompanionBuilder = LabOrdersCompanion Function({
  required String id,
  required String patientId,
  Value<String?> doctorId,
  required String labId,
  required String status,
  required DateTime bookingDate,
  required double totalAmount,
  Value<int> rowid,
});
typedef $$LabOrdersTableUpdateCompanionBuilder = LabOrdersCompanion Function({
  Value<String> id,
  Value<String> patientId,
  Value<String?> doctorId,
  Value<String> labId,
  Value<String> status,
  Value<DateTime> bookingDate,
  Value<double> totalAmount,
  Value<int> rowid,
});

final class $$LabOrdersTableReferences
    extends BaseReferences<_$AppDatabase, $LabOrdersTable, LabOrder> {
  $$LabOrdersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _patientIdTable(_$AppDatabase db) => db.users
      .createAlias($_aliasNameGenerator(db.labOrders.patientId, db.users.id));

  $$UsersTableProcessedTableManager get patientId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.patientId));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $DoctorProfilesTable _doctorIdTable(_$AppDatabase db) =>
      db.doctorProfiles.createAlias(
          $_aliasNameGenerator(db.labOrders.doctorId, db.doctorProfiles.id));

  $$DoctorProfilesTableProcessedTableManager? get doctorId {
    if ($_item.doctorId == null) return null;
    final manager = $$DoctorProfilesTableTableManager($_db, $_db.doctorProfiles)
        .filter((f) => f.id($_item.doctorId!));
    final item = $_typedResult.readTableOrNull(_doctorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $LabsTable _labIdTable(_$AppDatabase db) =>
      db.labs.createAlias($_aliasNameGenerator(db.labOrders.labId, db.labs.id));

  $$LabsTableProcessedTableManager get labId {
    final manager = $$LabsTableTableManager($_db, $_db.labs)
        .filter((f) => f.id($_item.labId));
    final item = $_typedResult.readTableOrNull(_labIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$LabOrderItemsTable, List<LabOrderItem>>
      _labOrderItemsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.labOrderItems,
              aliasName: $_aliasNameGenerator(
                  db.labOrders.id, db.labOrderItems.labOrderId));

  $$LabOrderItemsTableProcessedTableManager get labOrderItemsRefs {
    final manager = $$LabOrderItemsTableTableManager($_db, $_db.labOrderItems)
        .filter((f) => f.labOrderId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_labOrderItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$LabReportsTable, List<LabReport>>
      _labReportsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.labReports,
          aliasName:
              $_aliasNameGenerator(db.labOrders.id, db.labReports.labOrderId));

  $$LabReportsTableProcessedTableManager get labReportsRefs {
    final manager = $$LabReportsTableTableManager($_db, $_db.labReports)
        .filter((f) => f.labOrderId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_labReportsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LabOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $LabOrdersTable> {
  $$LabOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get bookingDate => $composableBuilder(
      column: $table.bookingDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get patientId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableFilterComposer get doctorId {
    final $$DoctorProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableFilterComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LabsTableFilterComposer get labId {
    final $$LabsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labId,
        referencedTable: $db.labs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabsTableFilterComposer(
              $db: $db,
              $table: $db.labs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> labOrderItemsRefs(
      Expression<bool> Function($$LabOrderItemsTableFilterComposer f) f) {
    final $$LabOrderItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labOrderItems,
        getReferencedColumn: (t) => t.labOrderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrderItemsTableFilterComposer(
              $db: $db,
              $table: $db.labOrderItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> labReportsRefs(
      Expression<bool> Function($$LabReportsTableFilterComposer f) f) {
    final $$LabReportsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labReports,
        getReferencedColumn: (t) => t.labOrderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabReportsTableFilterComposer(
              $db: $db,
              $table: $db.labReports,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LabOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $LabOrdersTable> {
  $$LabOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get bookingDate => $composableBuilder(
      column: $table.bookingDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get patientId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableOrderingComposer get doctorId {
    final $$DoctorProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LabsTableOrderingComposer get labId {
    final $$LabsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labId,
        referencedTable: $db.labs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabsTableOrderingComposer(
              $db: $db,
              $table: $db.labs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LabOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $LabOrdersTable> {
  $$LabOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get bookingDate => $composableBuilder(
      column: $table.bookingDate, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => column);

  $$UsersTableAnnotationComposer get patientId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableAnnotationComposer get doctorId {
    final $$DoctorProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LabsTableAnnotationComposer get labId {
    final $$LabsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labId,
        referencedTable: $db.labs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabsTableAnnotationComposer(
              $db: $db,
              $table: $db.labs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> labOrderItemsRefs<T extends Object>(
      Expression<T> Function($$LabOrderItemsTableAnnotationComposer a) f) {
    final $$LabOrderItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labOrderItems,
        getReferencedColumn: (t) => t.labOrderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrderItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.labOrderItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> labReportsRefs<T extends Object>(
      Expression<T> Function($$LabReportsTableAnnotationComposer a) f) {
    final $$LabReportsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.labReports,
        getReferencedColumn: (t) => t.labOrderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabReportsTableAnnotationComposer(
              $db: $db,
              $table: $db.labReports,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LabOrdersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LabOrdersTable,
    LabOrder,
    $$LabOrdersTableFilterComposer,
    $$LabOrdersTableOrderingComposer,
    $$LabOrdersTableAnnotationComposer,
    $$LabOrdersTableCreateCompanionBuilder,
    $$LabOrdersTableUpdateCompanionBuilder,
    (LabOrder, $$LabOrdersTableReferences),
    LabOrder,
    PrefetchHooks Function(
        {bool patientId,
        bool doctorId,
        bool labId,
        bool labOrderItemsRefs,
        bool labReportsRefs})> {
  $$LabOrdersTableTableManager(_$AppDatabase db, $LabOrdersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LabOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LabOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LabOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String?> doctorId = const Value.absent(),
            Value<String> labId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> bookingDate = const Value.absent(),
            Value<double> totalAmount = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LabOrdersCompanion(
            id: id,
            patientId: patientId,
            doctorId: doctorId,
            labId: labId,
            status: status,
            bookingDate: bookingDate,
            totalAmount: totalAmount,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String patientId,
            Value<String?> doctorId = const Value.absent(),
            required String labId,
            required String status,
            required DateTime bookingDate,
            required double totalAmount,
            Value<int> rowid = const Value.absent(),
          }) =>
              LabOrdersCompanion.insert(
            id: id,
            patientId: patientId,
            doctorId: doctorId,
            labId: labId,
            status: status,
            bookingDate: bookingDate,
            totalAmount: totalAmount,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$LabOrdersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {patientId = false,
              doctorId = false,
              labId = false,
              labOrderItemsRefs = false,
              labReportsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (labOrderItemsRefs) db.labOrderItems,
                if (labReportsRefs) db.labReports
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (patientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patientId,
                    referencedTable:
                        $$LabOrdersTableReferences._patientIdTable(db),
                    referencedColumn:
                        $$LabOrdersTableReferences._patientIdTable(db).id,
                  ) as T;
                }
                if (doctorId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.doctorId,
                    referencedTable:
                        $$LabOrdersTableReferences._doctorIdTable(db),
                    referencedColumn:
                        $$LabOrdersTableReferences._doctorIdTable(db).id,
                  ) as T;
                }
                if (labId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.labId,
                    referencedTable: $$LabOrdersTableReferences._labIdTable(db),
                    referencedColumn:
                        $$LabOrdersTableReferences._labIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (labOrderItemsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$LabOrdersTableReferences
                            ._labOrderItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LabOrdersTableReferences(db, table, p0)
                                .labOrderItemsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.labOrderId == item.id),
                        typedResults: items),
                  if (labReportsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$LabOrdersTableReferences._labReportsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LabOrdersTableReferences(db, table, p0)
                                .labReportsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.labOrderId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LabOrdersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LabOrdersTable,
    LabOrder,
    $$LabOrdersTableFilterComposer,
    $$LabOrdersTableOrderingComposer,
    $$LabOrdersTableAnnotationComposer,
    $$LabOrdersTableCreateCompanionBuilder,
    $$LabOrdersTableUpdateCompanionBuilder,
    (LabOrder, $$LabOrdersTableReferences),
    LabOrder,
    PrefetchHooks Function(
        {bool patientId,
        bool doctorId,
        bool labId,
        bool labOrderItemsRefs,
        bool labReportsRefs})>;
typedef $$LabOrderItemsTableCreateCompanionBuilder = LabOrderItemsCompanion
    Function({
  required String id,
  required String labOrderId,
  required String labTestId,
  required double price,
  Value<int> rowid,
});
typedef $$LabOrderItemsTableUpdateCompanionBuilder = LabOrderItemsCompanion
    Function({
  Value<String> id,
  Value<String> labOrderId,
  Value<String> labTestId,
  Value<double> price,
  Value<int> rowid,
});

final class $$LabOrderItemsTableReferences
    extends BaseReferences<_$AppDatabase, $LabOrderItemsTable, LabOrderItem> {
  $$LabOrderItemsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $LabOrdersTable _labOrderIdTable(_$AppDatabase db) =>
      db.labOrders.createAlias(
          $_aliasNameGenerator(db.labOrderItems.labOrderId, db.labOrders.id));

  $$LabOrdersTableProcessedTableManager get labOrderId {
    final manager = $$LabOrdersTableTableManager($_db, $_db.labOrders)
        .filter((f) => f.id($_item.labOrderId));
    final item = $_typedResult.readTableOrNull(_labOrderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $LabTestsTable _labTestIdTable(_$AppDatabase db) =>
      db.labTests.createAlias(
          $_aliasNameGenerator(db.labOrderItems.labTestId, db.labTests.id));

  $$LabTestsTableProcessedTableManager get labTestId {
    final manager = $$LabTestsTableTableManager($_db, $_db.labTests)
        .filter((f) => f.id($_item.labTestId));
    final item = $_typedResult.readTableOrNull(_labTestIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$LabOrderItemsTableFilterComposer
    extends Composer<_$AppDatabase, $LabOrderItemsTable> {
  $$LabOrderItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnFilters(column));

  $$LabOrdersTableFilterComposer get labOrderId {
    final $$LabOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labOrderId,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableFilterComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LabTestsTableFilterComposer get labTestId {
    final $$LabTestsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labTestId,
        referencedTable: $db.labTests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabTestsTableFilterComposer(
              $db: $db,
              $table: $db.labTests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LabOrderItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $LabOrderItemsTable> {
  $$LabOrderItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnOrderings(column));

  $$LabOrdersTableOrderingComposer get labOrderId {
    final $$LabOrdersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labOrderId,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableOrderingComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LabTestsTableOrderingComposer get labTestId {
    final $$LabTestsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labTestId,
        referencedTable: $db.labTests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabTestsTableOrderingComposer(
              $db: $db,
              $table: $db.labTests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LabOrderItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LabOrderItemsTable> {
  $$LabOrderItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  $$LabOrdersTableAnnotationComposer get labOrderId {
    final $$LabOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labOrderId,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LabTestsTableAnnotationComposer get labTestId {
    final $$LabTestsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labTestId,
        referencedTable: $db.labTests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabTestsTableAnnotationComposer(
              $db: $db,
              $table: $db.labTests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LabOrderItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LabOrderItemsTable,
    LabOrderItem,
    $$LabOrderItemsTableFilterComposer,
    $$LabOrderItemsTableOrderingComposer,
    $$LabOrderItemsTableAnnotationComposer,
    $$LabOrderItemsTableCreateCompanionBuilder,
    $$LabOrderItemsTableUpdateCompanionBuilder,
    (LabOrderItem, $$LabOrderItemsTableReferences),
    LabOrderItem,
    PrefetchHooks Function({bool labOrderId, bool labTestId})> {
  $$LabOrderItemsTableTableManager(_$AppDatabase db, $LabOrderItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LabOrderItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LabOrderItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LabOrderItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> labOrderId = const Value.absent(),
            Value<String> labTestId = const Value.absent(),
            Value<double> price = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LabOrderItemsCompanion(
            id: id,
            labOrderId: labOrderId,
            labTestId: labTestId,
            price: price,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String labOrderId,
            required String labTestId,
            required double price,
            Value<int> rowid = const Value.absent(),
          }) =>
              LabOrderItemsCompanion.insert(
            id: id,
            labOrderId: labOrderId,
            labTestId: labTestId,
            price: price,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$LabOrderItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({labOrderId = false, labTestId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (labOrderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.labOrderId,
                    referencedTable:
                        $$LabOrderItemsTableReferences._labOrderIdTable(db),
                    referencedColumn:
                        $$LabOrderItemsTableReferences._labOrderIdTable(db).id,
                  ) as T;
                }
                if (labTestId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.labTestId,
                    referencedTable:
                        $$LabOrderItemsTableReferences._labTestIdTable(db),
                    referencedColumn:
                        $$LabOrderItemsTableReferences._labTestIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$LabOrderItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LabOrderItemsTable,
    LabOrderItem,
    $$LabOrderItemsTableFilterComposer,
    $$LabOrderItemsTableOrderingComposer,
    $$LabOrderItemsTableAnnotationComposer,
    $$LabOrderItemsTableCreateCompanionBuilder,
    $$LabOrderItemsTableUpdateCompanionBuilder,
    (LabOrderItem, $$LabOrderItemsTableReferences),
    LabOrderItem,
    PrefetchHooks Function({bool labOrderId, bool labTestId})>;
typedef $$LabReportsTableCreateCompanionBuilder = LabReportsCompanion Function({
  required String id,
  required String labOrderId,
  required String reportTitle,
  required String reportFilePath,
  Value<String> fileType,
  Value<DateTime> uploadedAt,
  Value<int> rowid,
});
typedef $$LabReportsTableUpdateCompanionBuilder = LabReportsCompanion Function({
  Value<String> id,
  Value<String> labOrderId,
  Value<String> reportTitle,
  Value<String> reportFilePath,
  Value<String> fileType,
  Value<DateTime> uploadedAt,
  Value<int> rowid,
});

final class $$LabReportsTableReferences
    extends BaseReferences<_$AppDatabase, $LabReportsTable, LabReport> {
  $$LabReportsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LabOrdersTable _labOrderIdTable(_$AppDatabase db) =>
      db.labOrders.createAlias(
          $_aliasNameGenerator(db.labReports.labOrderId, db.labOrders.id));

  $$LabOrdersTableProcessedTableManager get labOrderId {
    final manager = $$LabOrdersTableTableManager($_db, $_db.labOrders)
        .filter((f) => f.id($_item.labOrderId));
    final item = $_typedResult.readTableOrNull(_labOrderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$LabReportsTableFilterComposer
    extends Composer<_$AppDatabase, $LabReportsTable> {
  $$LabReportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reportTitle => $composableBuilder(
      column: $table.reportTitle, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reportFilePath => $composableBuilder(
      column: $table.reportFilePath,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fileType => $composableBuilder(
      column: $table.fileType, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => ColumnFilters(column));

  $$LabOrdersTableFilterComposer get labOrderId {
    final $$LabOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labOrderId,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableFilterComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LabReportsTableOrderingComposer
    extends Composer<_$AppDatabase, $LabReportsTable> {
  $$LabReportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reportTitle => $composableBuilder(
      column: $table.reportTitle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reportFilePath => $composableBuilder(
      column: $table.reportFilePath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fileType => $composableBuilder(
      column: $table.fileType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => ColumnOrderings(column));

  $$LabOrdersTableOrderingComposer get labOrderId {
    final $$LabOrdersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labOrderId,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableOrderingComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LabReportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LabReportsTable> {
  $$LabReportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reportTitle => $composableBuilder(
      column: $table.reportTitle, builder: (column) => column);

  GeneratedColumn<String> get reportFilePath => $composableBuilder(
      column: $table.reportFilePath, builder: (column) => column);

  GeneratedColumn<String> get fileType =>
      $composableBuilder(column: $table.fileType, builder: (column) => column);

  GeneratedColumn<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => column);

  $$LabOrdersTableAnnotationComposer get labOrderId {
    final $$LabOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.labOrderId,
        referencedTable: $db.labOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LabOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.labOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LabReportsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LabReportsTable,
    LabReport,
    $$LabReportsTableFilterComposer,
    $$LabReportsTableOrderingComposer,
    $$LabReportsTableAnnotationComposer,
    $$LabReportsTableCreateCompanionBuilder,
    $$LabReportsTableUpdateCompanionBuilder,
    (LabReport, $$LabReportsTableReferences),
    LabReport,
    PrefetchHooks Function({bool labOrderId})> {
  $$LabReportsTableTableManager(_$AppDatabase db, $LabReportsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LabReportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LabReportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LabReportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> labOrderId = const Value.absent(),
            Value<String> reportTitle = const Value.absent(),
            Value<String> reportFilePath = const Value.absent(),
            Value<String> fileType = const Value.absent(),
            Value<DateTime> uploadedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LabReportsCompanion(
            id: id,
            labOrderId: labOrderId,
            reportTitle: reportTitle,
            reportFilePath: reportFilePath,
            fileType: fileType,
            uploadedAt: uploadedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String labOrderId,
            required String reportTitle,
            required String reportFilePath,
            Value<String> fileType = const Value.absent(),
            Value<DateTime> uploadedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LabReportsCompanion.insert(
            id: id,
            labOrderId: labOrderId,
            reportTitle: reportTitle,
            reportFilePath: reportFilePath,
            fileType: fileType,
            uploadedAt: uploadedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$LabReportsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({labOrderId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (labOrderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.labOrderId,
                    referencedTable:
                        $$LabReportsTableReferences._labOrderIdTable(db),
                    referencedColumn:
                        $$LabReportsTableReferences._labOrderIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$LabReportsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LabReportsTable,
    LabReport,
    $$LabReportsTableFilterComposer,
    $$LabReportsTableOrderingComposer,
    $$LabReportsTableAnnotationComposer,
    $$LabReportsTableCreateCompanionBuilder,
    $$LabReportsTableUpdateCompanionBuilder,
    (LabReport, $$LabReportsTableReferences),
    LabReport,
    PrefetchHooks Function({bool labOrderId})>;
typedef $$AmbulanceRequestsTableCreateCompanionBuilder
    = AmbulanceRequestsCompanion Function({
  required String id,
  required String patientId,
  required double pickupLat,
  required double pickupLng,
  required String pickupAddress,
  Value<String?> destinationAddress,
  required String status,
  Value<DateTime> requestedAt,
  Value<String?> assignedDriverName,
  Value<String?> driverPhone,
  Value<int> rowid,
});
typedef $$AmbulanceRequestsTableUpdateCompanionBuilder
    = AmbulanceRequestsCompanion Function({
  Value<String> id,
  Value<String> patientId,
  Value<double> pickupLat,
  Value<double> pickupLng,
  Value<String> pickupAddress,
  Value<String?> destinationAddress,
  Value<String> status,
  Value<DateTime> requestedAt,
  Value<String?> assignedDriverName,
  Value<String?> driverPhone,
  Value<int> rowid,
});

final class $$AmbulanceRequestsTableReferences extends BaseReferences<
    _$AppDatabase, $AmbulanceRequestsTable, AmbulanceRequest> {
  $$AmbulanceRequestsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _patientIdTable(_$AppDatabase db) => db.users.createAlias(
      $_aliasNameGenerator(db.ambulanceRequests.patientId, db.users.id));

  $$UsersTableProcessedTableManager get patientId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.patientId));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AmbulanceRequestsTableFilterComposer
    extends Composer<_$AppDatabase, $AmbulanceRequestsTable> {
  $$AmbulanceRequestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get pickupLat => $composableBuilder(
      column: $table.pickupLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get pickupLng => $composableBuilder(
      column: $table.pickupLng, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pickupAddress => $composableBuilder(
      column: $table.pickupAddress, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get destinationAddress => $composableBuilder(
      column: $table.destinationAddress,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get requestedAt => $composableBuilder(
      column: $table.requestedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get assignedDriverName => $composableBuilder(
      column: $table.assignedDriverName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get driverPhone => $composableBuilder(
      column: $table.driverPhone, builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get patientId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AmbulanceRequestsTableOrderingComposer
    extends Composer<_$AppDatabase, $AmbulanceRequestsTable> {
  $$AmbulanceRequestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get pickupLat => $composableBuilder(
      column: $table.pickupLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get pickupLng => $composableBuilder(
      column: $table.pickupLng, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pickupAddress => $composableBuilder(
      column: $table.pickupAddress,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get destinationAddress => $composableBuilder(
      column: $table.destinationAddress,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get requestedAt => $composableBuilder(
      column: $table.requestedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get assignedDriverName => $composableBuilder(
      column: $table.assignedDriverName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get driverPhone => $composableBuilder(
      column: $table.driverPhone, builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get patientId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AmbulanceRequestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AmbulanceRequestsTable> {
  $$AmbulanceRequestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get pickupLat =>
      $composableBuilder(column: $table.pickupLat, builder: (column) => column);

  GeneratedColumn<double> get pickupLng =>
      $composableBuilder(column: $table.pickupLng, builder: (column) => column);

  GeneratedColumn<String> get pickupAddress => $composableBuilder(
      column: $table.pickupAddress, builder: (column) => column);

  GeneratedColumn<String> get destinationAddress => $composableBuilder(
      column: $table.destinationAddress, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get requestedAt => $composableBuilder(
      column: $table.requestedAt, builder: (column) => column);

  GeneratedColumn<String> get assignedDriverName => $composableBuilder(
      column: $table.assignedDriverName, builder: (column) => column);

  GeneratedColumn<String> get driverPhone => $composableBuilder(
      column: $table.driverPhone, builder: (column) => column);

  $$UsersTableAnnotationComposer get patientId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AmbulanceRequestsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AmbulanceRequestsTable,
    AmbulanceRequest,
    $$AmbulanceRequestsTableFilterComposer,
    $$AmbulanceRequestsTableOrderingComposer,
    $$AmbulanceRequestsTableAnnotationComposer,
    $$AmbulanceRequestsTableCreateCompanionBuilder,
    $$AmbulanceRequestsTableUpdateCompanionBuilder,
    (AmbulanceRequest, $$AmbulanceRequestsTableReferences),
    AmbulanceRequest,
    PrefetchHooks Function({bool patientId})> {
  $$AmbulanceRequestsTableTableManager(
      _$AppDatabase db, $AmbulanceRequestsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AmbulanceRequestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AmbulanceRequestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AmbulanceRequestsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<double> pickupLat = const Value.absent(),
            Value<double> pickupLng = const Value.absent(),
            Value<String> pickupAddress = const Value.absent(),
            Value<String?> destinationAddress = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> requestedAt = const Value.absent(),
            Value<String?> assignedDriverName = const Value.absent(),
            Value<String?> driverPhone = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AmbulanceRequestsCompanion(
            id: id,
            patientId: patientId,
            pickupLat: pickupLat,
            pickupLng: pickupLng,
            pickupAddress: pickupAddress,
            destinationAddress: destinationAddress,
            status: status,
            requestedAt: requestedAt,
            assignedDriverName: assignedDriverName,
            driverPhone: driverPhone,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String patientId,
            required double pickupLat,
            required double pickupLng,
            required String pickupAddress,
            Value<String?> destinationAddress = const Value.absent(),
            required String status,
            Value<DateTime> requestedAt = const Value.absent(),
            Value<String?> assignedDriverName = const Value.absent(),
            Value<String?> driverPhone = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AmbulanceRequestsCompanion.insert(
            id: id,
            patientId: patientId,
            pickupLat: pickupLat,
            pickupLng: pickupLng,
            pickupAddress: pickupAddress,
            destinationAddress: destinationAddress,
            status: status,
            requestedAt: requestedAt,
            assignedDriverName: assignedDriverName,
            driverPhone: driverPhone,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AmbulanceRequestsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({patientId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (patientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patientId,
                    referencedTable:
                        $$AmbulanceRequestsTableReferences._patientIdTable(db),
                    referencedColumn: $$AmbulanceRequestsTableReferences
                        ._patientIdTable(db)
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
        ));
}

typedef $$AmbulanceRequestsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AmbulanceRequestsTable,
    AmbulanceRequest,
    $$AmbulanceRequestsTableFilterComposer,
    $$AmbulanceRequestsTableOrderingComposer,
    $$AmbulanceRequestsTableAnnotationComposer,
    $$AmbulanceRequestsTableCreateCompanionBuilder,
    $$AmbulanceRequestsTableUpdateCompanionBuilder,
    (AmbulanceRequest, $$AmbulanceRequestsTableReferences),
    AmbulanceRequest,
    PrefetchHooks Function({bool patientId})>;
typedef $$ChatThreadsTableCreateCompanionBuilder = ChatThreadsCompanion
    Function({
  required String id,
  required String patientId,
  required String doctorId,
  Value<String?> lastMessage,
  Value<DateTime?> lastMessageTime,
  Value<int> unreadCount,
  Value<int> rowid,
});
typedef $$ChatThreadsTableUpdateCompanionBuilder = ChatThreadsCompanion
    Function({
  Value<String> id,
  Value<String> patientId,
  Value<String> doctorId,
  Value<String?> lastMessage,
  Value<DateTime?> lastMessageTime,
  Value<int> unreadCount,
  Value<int> rowid,
});

final class $$ChatThreadsTableReferences
    extends BaseReferences<_$AppDatabase, $ChatThreadsTable, ChatThread> {
  $$ChatThreadsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _patientIdTable(_$AppDatabase db) => db.users
      .createAlias($_aliasNameGenerator(db.chatThreads.patientId, db.users.id));

  $$UsersTableProcessedTableManager get patientId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.patientId));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $DoctorProfilesTable _doctorIdTable(_$AppDatabase db) =>
      db.doctorProfiles.createAlias(
          $_aliasNameGenerator(db.chatThreads.doctorId, db.doctorProfiles.id));

  $$DoctorProfilesTableProcessedTableManager get doctorId {
    final manager = $$DoctorProfilesTableTableManager($_db, $_db.doctorProfiles)
        .filter((f) => f.id($_item.doctorId));
    final item = $_typedResult.readTableOrNull(_doctorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ChatMessagesTable, List<ChatMessage>>
      _chatMessagesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.chatMessages,
              aliasName: $_aliasNameGenerator(
                  db.chatThreads.id, db.chatMessages.threadId));

  $$ChatMessagesTableProcessedTableManager get chatMessagesRefs {
    final manager = $$ChatMessagesTableTableManager($_db, $_db.chatMessages)
        .filter((f) => f.threadId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_chatMessagesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ChatThreadsTableFilterComposer
    extends Composer<_$AppDatabase, $ChatThreadsTable> {
  $$ChatThreadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastMessage => $composableBuilder(
      column: $table.lastMessage, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastMessageTime => $composableBuilder(
      column: $table.lastMessageTime,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get unreadCount => $composableBuilder(
      column: $table.unreadCount, builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get patientId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableFilterComposer get doctorId {
    final $$DoctorProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableFilterComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> chatMessagesRefs(
      Expression<bool> Function($$ChatMessagesTableFilterComposer f) f) {
    final $$ChatMessagesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.chatMessages,
        getReferencedColumn: (t) => t.threadId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatMessagesTableFilterComposer(
              $db: $db,
              $table: $db.chatMessages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ChatThreadsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatThreadsTable> {
  $$ChatThreadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastMessage => $composableBuilder(
      column: $table.lastMessage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastMessageTime => $composableBuilder(
      column: $table.lastMessageTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get unreadCount => $composableBuilder(
      column: $table.unreadCount, builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get patientId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableOrderingComposer get doctorId {
    final $$DoctorProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ChatThreadsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatThreadsTable> {
  $$ChatThreadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get lastMessage => $composableBuilder(
      column: $table.lastMessage, builder: (column) => column);

  GeneratedColumn<DateTime> get lastMessageTime => $composableBuilder(
      column: $table.lastMessageTime, builder: (column) => column);

  GeneratedColumn<int> get unreadCount => $composableBuilder(
      column: $table.unreadCount, builder: (column) => column);

  $$UsersTableAnnotationComposer get patientId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patientId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DoctorProfilesTableAnnotationComposer get doctorId {
    final $$DoctorProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.doctorId,
        referencedTable: $db.doctorProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoctorProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.doctorProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> chatMessagesRefs<T extends Object>(
      Expression<T> Function($$ChatMessagesTableAnnotationComposer a) f) {
    final $$ChatMessagesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.chatMessages,
        getReferencedColumn: (t) => t.threadId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatMessagesTableAnnotationComposer(
              $db: $db,
              $table: $db.chatMessages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ChatThreadsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ChatThreadsTable,
    ChatThread,
    $$ChatThreadsTableFilterComposer,
    $$ChatThreadsTableOrderingComposer,
    $$ChatThreadsTableAnnotationComposer,
    $$ChatThreadsTableCreateCompanionBuilder,
    $$ChatThreadsTableUpdateCompanionBuilder,
    (ChatThread, $$ChatThreadsTableReferences),
    ChatThread,
    PrefetchHooks Function(
        {bool patientId, bool doctorId, bool chatMessagesRefs})> {
  $$ChatThreadsTableTableManager(_$AppDatabase db, $ChatThreadsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatThreadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatThreadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatThreadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String> doctorId = const Value.absent(),
            Value<String?> lastMessage = const Value.absent(),
            Value<DateTime?> lastMessageTime = const Value.absent(),
            Value<int> unreadCount = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ChatThreadsCompanion(
            id: id,
            patientId: patientId,
            doctorId: doctorId,
            lastMessage: lastMessage,
            lastMessageTime: lastMessageTime,
            unreadCount: unreadCount,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String patientId,
            required String doctorId,
            Value<String?> lastMessage = const Value.absent(),
            Value<DateTime?> lastMessageTime = const Value.absent(),
            Value<int> unreadCount = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ChatThreadsCompanion.insert(
            id: id,
            patientId: patientId,
            doctorId: doctorId,
            lastMessage: lastMessage,
            lastMessageTime: lastMessageTime,
            unreadCount: unreadCount,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ChatThreadsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {patientId = false, doctorId = false, chatMessagesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (chatMessagesRefs) db.chatMessages],
              addJoins: <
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
                      dynamic>>(state) {
                if (patientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patientId,
                    referencedTable:
                        $$ChatThreadsTableReferences._patientIdTable(db),
                    referencedColumn:
                        $$ChatThreadsTableReferences._patientIdTable(db).id,
                  ) as T;
                }
                if (doctorId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.doctorId,
                    referencedTable:
                        $$ChatThreadsTableReferences._doctorIdTable(db),
                    referencedColumn:
                        $$ChatThreadsTableReferences._doctorIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (chatMessagesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$ChatThreadsTableReferences
                            ._chatMessagesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ChatThreadsTableReferences(db, table, p0)
                                .chatMessagesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.threadId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ChatThreadsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ChatThreadsTable,
    ChatThread,
    $$ChatThreadsTableFilterComposer,
    $$ChatThreadsTableOrderingComposer,
    $$ChatThreadsTableAnnotationComposer,
    $$ChatThreadsTableCreateCompanionBuilder,
    $$ChatThreadsTableUpdateCompanionBuilder,
    (ChatThread, $$ChatThreadsTableReferences),
    ChatThread,
    PrefetchHooks Function(
        {bool patientId, bool doctorId, bool chatMessagesRefs})>;
typedef $$ChatMessagesTableCreateCompanionBuilder = ChatMessagesCompanion
    Function({
  required String id,
  required String threadId,
  required String senderId,
  required String receiverId,
  required String messageText,
  Value<String?> mediaUrl,
  Value<String> messageType,
  Value<DateTime> timestamp,
  Value<bool> isRead,
  Value<int> rowid,
});
typedef $$ChatMessagesTableUpdateCompanionBuilder = ChatMessagesCompanion
    Function({
  Value<String> id,
  Value<String> threadId,
  Value<String> senderId,
  Value<String> receiverId,
  Value<String> messageText,
  Value<String?> mediaUrl,
  Value<String> messageType,
  Value<DateTime> timestamp,
  Value<bool> isRead,
  Value<int> rowid,
});

final class $$ChatMessagesTableReferences
    extends BaseReferences<_$AppDatabase, $ChatMessagesTable, ChatMessage> {
  $$ChatMessagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatThreadsTable _threadIdTable(_$AppDatabase db) =>
      db.chatThreads.createAlias(
          $_aliasNameGenerator(db.chatMessages.threadId, db.chatThreads.id));

  $$ChatThreadsTableProcessedTableManager get threadId {
    final manager = $$ChatThreadsTableTableManager($_db, $_db.chatThreads)
        .filter((f) => f.id($_item.threadId));
    final item = $_typedResult.readTableOrNull(_threadIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $UsersTable _senderIdTable(_$AppDatabase db) => db.users
      .createAlias($_aliasNameGenerator(db.chatMessages.senderId, db.users.id));

  $$UsersTableProcessedTableManager get senderId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.senderId));
    final item = $_typedResult.readTableOrNull(_senderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $UsersTable _receiverIdTable(_$AppDatabase db) => db.users.createAlias(
      $_aliasNameGenerator(db.chatMessages.receiverId, db.users.id));

  $$UsersTableProcessedTableManager get receiverId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.receiverId));
    final item = $_typedResult.readTableOrNull(_receiverIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ChatMessagesTableFilterComposer
    extends Composer<_$AppDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get messageText => $composableBuilder(
      column: $table.messageText, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mediaUrl => $composableBuilder(
      column: $table.mediaUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get messageType => $composableBuilder(
      column: $table.messageType, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isRead => $composableBuilder(
      column: $table.isRead, builder: (column) => ColumnFilters(column));

  $$ChatThreadsTableFilterComposer get threadId {
    final $$ChatThreadsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadId,
        referencedTable: $db.chatThreads,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatThreadsTableFilterComposer(
              $db: $db,
              $table: $db.chatThreads,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UsersTableFilterComposer get senderId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.senderId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UsersTableFilterComposer get receiverId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.receiverId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ChatMessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get messageText => $composableBuilder(
      column: $table.messageText, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mediaUrl => $composableBuilder(
      column: $table.mediaUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get messageType => $composableBuilder(
      column: $table.messageType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isRead => $composableBuilder(
      column: $table.isRead, builder: (column) => ColumnOrderings(column));

  $$ChatThreadsTableOrderingComposer get threadId {
    final $$ChatThreadsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadId,
        referencedTable: $db.chatThreads,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatThreadsTableOrderingComposer(
              $db: $db,
              $table: $db.chatThreads,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UsersTableOrderingComposer get senderId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.senderId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UsersTableOrderingComposer get receiverId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.receiverId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ChatMessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get messageText => $composableBuilder(
      column: $table.messageText, builder: (column) => column);

  GeneratedColumn<String> get mediaUrl =>
      $composableBuilder(column: $table.mediaUrl, builder: (column) => column);

  GeneratedColumn<String> get messageType => $composableBuilder(
      column: $table.messageType, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  $$ChatThreadsTableAnnotationComposer get threadId {
    final $$ChatThreadsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadId,
        referencedTable: $db.chatThreads,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChatThreadsTableAnnotationComposer(
              $db: $db,
              $table: $db.chatThreads,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UsersTableAnnotationComposer get senderId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.senderId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UsersTableAnnotationComposer get receiverId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.receiverId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ChatMessagesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ChatMessagesTable,
    ChatMessage,
    $$ChatMessagesTableFilterComposer,
    $$ChatMessagesTableOrderingComposer,
    $$ChatMessagesTableAnnotationComposer,
    $$ChatMessagesTableCreateCompanionBuilder,
    $$ChatMessagesTableUpdateCompanionBuilder,
    (ChatMessage, $$ChatMessagesTableReferences),
    ChatMessage,
    PrefetchHooks Function({bool threadId, bool senderId, bool receiverId})> {
  $$ChatMessagesTableTableManager(_$AppDatabase db, $ChatMessagesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> threadId = const Value.absent(),
            Value<String> senderId = const Value.absent(),
            Value<String> receiverId = const Value.absent(),
            Value<String> messageText = const Value.absent(),
            Value<String?> mediaUrl = const Value.absent(),
            Value<String> messageType = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<bool> isRead = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ChatMessagesCompanion(
            id: id,
            threadId: threadId,
            senderId: senderId,
            receiverId: receiverId,
            messageText: messageText,
            mediaUrl: mediaUrl,
            messageType: messageType,
            timestamp: timestamp,
            isRead: isRead,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String threadId,
            required String senderId,
            required String receiverId,
            required String messageText,
            Value<String?> mediaUrl = const Value.absent(),
            Value<String> messageType = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<bool> isRead = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ChatMessagesCompanion.insert(
            id: id,
            threadId: threadId,
            senderId: senderId,
            receiverId: receiverId,
            messageText: messageText,
            mediaUrl: mediaUrl,
            messageType: messageType,
            timestamp: timestamp,
            isRead: isRead,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ChatMessagesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {threadId = false, senderId = false, receiverId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (threadId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.threadId,
                    referencedTable:
                        $$ChatMessagesTableReferences._threadIdTable(db),
                    referencedColumn:
                        $$ChatMessagesTableReferences._threadIdTable(db).id,
                  ) as T;
                }
                if (senderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.senderId,
                    referencedTable:
                        $$ChatMessagesTableReferences._senderIdTable(db),
                    referencedColumn:
                        $$ChatMessagesTableReferences._senderIdTable(db).id,
                  ) as T;
                }
                if (receiverId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.receiverId,
                    referencedTable:
                        $$ChatMessagesTableReferences._receiverIdTable(db),
                    referencedColumn:
                        $$ChatMessagesTableReferences._receiverIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ChatMessagesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ChatMessagesTable,
    ChatMessage,
    $$ChatMessagesTableFilterComposer,
    $$ChatMessagesTableOrderingComposer,
    $$ChatMessagesTableAnnotationComposer,
    $$ChatMessagesTableCreateCompanionBuilder,
    $$ChatMessagesTableUpdateCompanionBuilder,
    (ChatMessage, $$ChatMessagesTableReferences),
    ChatMessage,
    PrefetchHooks Function({bool threadId, bool senderId, bool receiverId})>;
typedef $$SubscriptionPlansTableCreateCompanionBuilder
    = SubscriptionPlansCompanion Function({
  required String id,
  required String title,
  required double price,
  required int durationMonths,
  required String featuresJson,
  Value<bool> isPopular,
  Value<int> rowid,
});
typedef $$SubscriptionPlansTableUpdateCompanionBuilder
    = SubscriptionPlansCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<double> price,
  Value<int> durationMonths,
  Value<String> featuresJson,
  Value<bool> isPopular,
  Value<int> rowid,
});

final class $$SubscriptionPlansTableReferences extends BaseReferences<
    _$AppDatabase, $SubscriptionPlansTable, SubscriptionPlan> {
  $$SubscriptionPlansTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$UserSubscriptionsTable, List<UserSubscription>>
      _userSubscriptionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.userSubscriptions,
              aliasName: $_aliasNameGenerator(
                  db.subscriptionPlans.id, db.userSubscriptions.planId));

  $$UserSubscriptionsTableProcessedTableManager get userSubscriptionsRefs {
    final manager =
        $$UserSubscriptionsTableTableManager($_db, $_db.userSubscriptions)
            .filter((f) => f.planId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_userSubscriptionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SubscriptionPlansTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionPlansTable> {
  $$SubscriptionPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMonths => $composableBuilder(
      column: $table.durationMonths,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get featuresJson => $composableBuilder(
      column: $table.featuresJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isPopular => $composableBuilder(
      column: $table.isPopular, builder: (column) => ColumnFilters(column));

  Expression<bool> userSubscriptionsRefs(
      Expression<bool> Function($$UserSubscriptionsTableFilterComposer f) f) {
    final $$UserSubscriptionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userSubscriptions,
        getReferencedColumn: (t) => t.planId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserSubscriptionsTableFilterComposer(
              $db: $db,
              $table: $db.userSubscriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SubscriptionPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionPlansTable> {
  $$SubscriptionPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMonths => $composableBuilder(
      column: $table.durationMonths,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get featuresJson => $composableBuilder(
      column: $table.featuresJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isPopular => $composableBuilder(
      column: $table.isPopular, builder: (column) => ColumnOrderings(column));
}

class $$SubscriptionPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionPlansTable> {
  $$SubscriptionPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<int> get durationMonths => $composableBuilder(
      column: $table.durationMonths, builder: (column) => column);

  GeneratedColumn<String> get featuresJson => $composableBuilder(
      column: $table.featuresJson, builder: (column) => column);

  GeneratedColumn<bool> get isPopular =>
      $composableBuilder(column: $table.isPopular, builder: (column) => column);

  Expression<T> userSubscriptionsRefs<T extends Object>(
      Expression<T> Function($$UserSubscriptionsTableAnnotationComposer a) f) {
    final $$UserSubscriptionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.userSubscriptions,
            getReferencedColumn: (t) => t.planId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$UserSubscriptionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.userSubscriptions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$SubscriptionPlansTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SubscriptionPlansTable,
    SubscriptionPlan,
    $$SubscriptionPlansTableFilterComposer,
    $$SubscriptionPlansTableOrderingComposer,
    $$SubscriptionPlansTableAnnotationComposer,
    $$SubscriptionPlansTableCreateCompanionBuilder,
    $$SubscriptionPlansTableUpdateCompanionBuilder,
    (SubscriptionPlan, $$SubscriptionPlansTableReferences),
    SubscriptionPlan,
    PrefetchHooks Function({bool userSubscriptionsRefs})> {
  $$SubscriptionPlansTableTableManager(
      _$AppDatabase db, $SubscriptionPlansTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionPlansTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<double> price = const Value.absent(),
            Value<int> durationMonths = const Value.absent(),
            Value<String> featuresJson = const Value.absent(),
            Value<bool> isPopular = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionPlansCompanion(
            id: id,
            title: title,
            price: price,
            durationMonths: durationMonths,
            featuresJson: featuresJson,
            isPopular: isPopular,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required double price,
            required int durationMonths,
            required String featuresJson,
            Value<bool> isPopular = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubscriptionPlansCompanion.insert(
            id: id,
            title: title,
            price: price,
            durationMonths: durationMonths,
            featuresJson: featuresJson,
            isPopular: isPopular,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$SubscriptionPlansTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({userSubscriptionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (userSubscriptionsRefs) db.userSubscriptions
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (userSubscriptionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$SubscriptionPlansTableReferences
                            ._userSubscriptionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SubscriptionPlansTableReferences(db, table, p0)
                                .userSubscriptionsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.planId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SubscriptionPlansTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SubscriptionPlansTable,
    SubscriptionPlan,
    $$SubscriptionPlansTableFilterComposer,
    $$SubscriptionPlansTableOrderingComposer,
    $$SubscriptionPlansTableAnnotationComposer,
    $$SubscriptionPlansTableCreateCompanionBuilder,
    $$SubscriptionPlansTableUpdateCompanionBuilder,
    (SubscriptionPlan, $$SubscriptionPlansTableReferences),
    SubscriptionPlan,
    PrefetchHooks Function({bool userSubscriptionsRefs})>;
typedef $$UserSubscriptionsTableCreateCompanionBuilder
    = UserSubscriptionsCompanion Function({
  required String id,
  required String userId,
  required String planId,
  required DateTime startDate,
  required DateTime endDate,
  Value<bool> isActive,
  Value<int> rowid,
});
typedef $$UserSubscriptionsTableUpdateCompanionBuilder
    = UserSubscriptionsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> planId,
  Value<DateTime> startDate,
  Value<DateTime> endDate,
  Value<bool> isActive,
  Value<int> rowid,
});

final class $$UserSubscriptionsTableReferences extends BaseReferences<
    _$AppDatabase, $UserSubscriptionsTable, UserSubscription> {
  $$UserSubscriptionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) => db.users.createAlias(
      $_aliasNameGenerator(db.userSubscriptions.userId, db.users.id));

  $$UsersTableProcessedTableManager get userId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.userId));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $SubscriptionPlansTable _planIdTable(_$AppDatabase db) =>
      db.subscriptionPlans.createAlias($_aliasNameGenerator(
          db.userSubscriptions.planId, db.subscriptionPlans.id));

  $$SubscriptionPlansTableProcessedTableManager get planId {
    final manager =
        $$SubscriptionPlansTableTableManager($_db, $_db.subscriptionPlans)
            .filter((f) => f.id($_item.planId));
    final item = $_typedResult.readTableOrNull(_planIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$UserSubscriptionsTableFilterComposer
    extends Composer<_$AppDatabase, $UserSubscriptionsTable> {
  $$UserSubscriptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SubscriptionPlansTableFilterComposer get planId {
    final $$SubscriptionPlansTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.planId,
        referencedTable: $db.subscriptionPlans,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SubscriptionPlansTableFilterComposer(
              $db: $db,
              $table: $db.subscriptionPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UserSubscriptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserSubscriptionsTable> {
  $$UserSubscriptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SubscriptionPlansTableOrderingComposer get planId {
    final $$SubscriptionPlansTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.planId,
        referencedTable: $db.subscriptionPlans,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SubscriptionPlansTableOrderingComposer(
              $db: $db,
              $table: $db.subscriptionPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UserSubscriptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserSubscriptionsTable> {
  $$UserSubscriptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SubscriptionPlansTableAnnotationComposer get planId {
    final $$SubscriptionPlansTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.planId,
            referencedTable: $db.subscriptionPlans,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$SubscriptionPlansTableAnnotationComposer(
                  $db: $db,
                  $table: $db.subscriptionPlans,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$UserSubscriptionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserSubscriptionsTable,
    UserSubscription,
    $$UserSubscriptionsTableFilterComposer,
    $$UserSubscriptionsTableOrderingComposer,
    $$UserSubscriptionsTableAnnotationComposer,
    $$UserSubscriptionsTableCreateCompanionBuilder,
    $$UserSubscriptionsTableUpdateCompanionBuilder,
    (UserSubscription, $$UserSubscriptionsTableReferences),
    UserSubscription,
    PrefetchHooks Function({bool userId, bool planId})> {
  $$UserSubscriptionsTableTableManager(
      _$AppDatabase db, $UserSubscriptionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSubscriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSubscriptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSubscriptionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> planId = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<DateTime> endDate = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserSubscriptionsCompanion(
            id: id,
            userId: userId,
            planId: planId,
            startDate: startDate,
            endDate: endDate,
            isActive: isActive,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            required String planId,
            required DateTime startDate,
            required DateTime endDate,
            Value<bool> isActive = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserSubscriptionsCompanion.insert(
            id: id,
            userId: userId,
            planId: planId,
            startDate: startDate,
            endDate: endDate,
            isActive: isActive,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$UserSubscriptionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({userId = false, planId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (userId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userId,
                    referencedTable:
                        $$UserSubscriptionsTableReferences._userIdTable(db),
                    referencedColumn:
                        $$UserSubscriptionsTableReferences._userIdTable(db).id,
                  ) as T;
                }
                if (planId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.planId,
                    referencedTable:
                        $$UserSubscriptionsTableReferences._planIdTable(db),
                    referencedColumn:
                        $$UserSubscriptionsTableReferences._planIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$UserSubscriptionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserSubscriptionsTable,
    UserSubscription,
    $$UserSubscriptionsTableFilterComposer,
    $$UserSubscriptionsTableOrderingComposer,
    $$UserSubscriptionsTableAnnotationComposer,
    $$UserSubscriptionsTableCreateCompanionBuilder,
    $$UserSubscriptionsTableUpdateCompanionBuilder,
    (UserSubscription, $$UserSubscriptionsTableReferences),
    UserSubscription,
    PrefetchHooks Function({bool userId, bool planId})>;
typedef $$NotificationsTableCreateCompanionBuilder = NotificationsCompanion
    Function({
  required String id,
  required String userId,
  required String title,
  required String body,
  required String notificationType,
  Value<bool> isRead,
  Value<String?> payloadJson,
  Value<DateTime> timestamp,
  Value<int> rowid,
});
typedef $$NotificationsTableUpdateCompanionBuilder = NotificationsCompanion
    Function({
  Value<String> id,
  Value<String> userId,
  Value<String> title,
  Value<String> body,
  Value<String> notificationType,
  Value<bool> isRead,
  Value<String?> payloadJson,
  Value<DateTime> timestamp,
  Value<int> rowid,
});

final class $$NotificationsTableReferences
    extends BaseReferences<_$AppDatabase, $NotificationsTable, Notification> {
  $$NotificationsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) => db.users
      .createAlias($_aliasNameGenerator(db.notifications.userId, db.users.id));

  $$UsersTableProcessedTableManager get userId {
    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id($_item.userId));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$NotificationsTableFilterComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notificationType => $composableBuilder(
      column: $table.notificationType,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isRead => $composableBuilder(
      column: $table.isRead, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NotificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notificationType => $composableBuilder(
      column: $table.notificationType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isRead => $composableBuilder(
      column: $table.isRead, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NotificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get notificationType => $composableBuilder(
      column: $table.notificationType, builder: (column) => column);

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NotificationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NotificationsTable,
    Notification,
    $$NotificationsTableFilterComposer,
    $$NotificationsTableOrderingComposer,
    $$NotificationsTableAnnotationComposer,
    $$NotificationsTableCreateCompanionBuilder,
    $$NotificationsTableUpdateCompanionBuilder,
    (Notification, $$NotificationsTableReferences),
    Notification,
    PrefetchHooks Function({bool userId})> {
  $$NotificationsTableTableManager(_$AppDatabase db, $NotificationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotificationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<String> notificationType = const Value.absent(),
            Value<bool> isRead = const Value.absent(),
            Value<String?> payloadJson = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NotificationsCompanion(
            id: id,
            userId: userId,
            title: title,
            body: body,
            notificationType: notificationType,
            isRead: isRead,
            payloadJson: payloadJson,
            timestamp: timestamp,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            required String title,
            required String body,
            required String notificationType,
            Value<bool> isRead = const Value.absent(),
            Value<String?> payloadJson = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NotificationsCompanion.insert(
            id: id,
            userId: userId,
            title: title,
            body: body,
            notificationType: notificationType,
            isRead: isRead,
            payloadJson: payloadJson,
            timestamp: timestamp,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$NotificationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (userId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userId,
                    referencedTable:
                        $$NotificationsTableReferences._userIdTable(db),
                    referencedColumn:
                        $$NotificationsTableReferences._userIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$NotificationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NotificationsTable,
    Notification,
    $$NotificationsTableFilterComposer,
    $$NotificationsTableOrderingComposer,
    $$NotificationsTableAnnotationComposer,
    $$NotificationsTableCreateCompanionBuilder,
    $$NotificationsTableUpdateCompanionBuilder,
    (Notification, $$NotificationsTableReferences),
    Notification,
    PrefetchHooks Function({bool userId})>;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  required String id,
  Value<String?> userId,
  required String action,
  required String target,
  Value<DateTime> timestamp,
  Value<String?> details,
  Value<int> rowid,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<String> id,
  Value<String?> userId,
  Value<String> action,
  Value<String> target,
  Value<DateTime> timestamp,
  Value<String?> details,
  Value<int> rowid,
});

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get target => $composableBuilder(
      column: $table.target, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get details => $composableBuilder(
      column: $table.details, builder: (column) => ColumnFilters(column));
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get target => $composableBuilder(
      column: $table.target, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get details => $composableBuilder(
      column: $table.details, builder: (column) => ColumnOrderings(column));
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);
}

class $$AuditLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AuditLogsTable,
    AuditLog,
    $$AuditLogsTableFilterComposer,
    $$AuditLogsTableOrderingComposer,
    $$AuditLogsTableAnnotationComposer,
    $$AuditLogsTableCreateCompanionBuilder,
    $$AuditLogsTableUpdateCompanionBuilder,
    (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
    AuditLog,
    PrefetchHooks Function()> {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> userId = const Value.absent(),
            Value<String> action = const Value.absent(),
            Value<String> target = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<String?> details = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AuditLogsCompanion(
            id: id,
            userId: userId,
            action: action,
            target: target,
            timestamp: timestamp,
            details: details,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> userId = const Value.absent(),
            required String action,
            required String target,
            Value<DateTime> timestamp = const Value.absent(),
            Value<String?> details = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AuditLogsCompanion.insert(
            id: id,
            userId: userId,
            action: action,
            target: target,
            timestamp: timestamp,
            details: details,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AuditLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AuditLogsTable,
    AuditLog,
    $$AuditLogsTableFilterComposer,
    $$AuditLogsTableOrderingComposer,
    $$AuditLogsTableAnnotationComposer,
    $$AuditLogsTableCreateCompanionBuilder,
    $$AuditLogsTableUpdateCompanionBuilder,
    (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
    AuditLog,
    PrefetchHooks Function()>;
typedef $$AppSettingsTableCreateCompanionBuilder = AppSettingsCompanion
    Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$AppSettingsTableUpdateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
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
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));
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
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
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
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
    AppSetting,
    PrefetchHooks Function()> {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppSettingsCompanion(
            key: key,
            value: value,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) =>
              AppSettingsCompanion.insert(
            key: key,
            value: value,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppSettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
    AppSetting,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$PatientProfilesTableTableManager get patientProfiles =>
      $$PatientProfilesTableTableManager(_db, _db.patientProfiles);
  $$DoctorProfilesTableTableManager get doctorProfiles =>
      $$DoctorProfilesTableTableManager(_db, _db.doctorProfiles);
  $$DeliveryPartnerProfilesTableTableManager get deliveryPartnerProfiles =>
      $$DeliveryPartnerProfilesTableTableManager(
          _db, _db.deliveryPartnerProfiles);
  $$DoctorSchedulesTableTableManager get doctorSchedules =>
      $$DoctorSchedulesTableTableManager(_db, _db.doctorSchedules);
  $$DoctorBlockedDatesTableTableManager get doctorBlockedDates =>
      $$DoctorBlockedDatesTableTableManager(_db, _db.doctorBlockedDates);
  $$AppointmentsTableTableManager get appointments =>
      $$AppointmentsTableTableManager(_db, _db.appointments);
  $$PrescriptionsTableTableManager get prescriptions =>
      $$PrescriptionsTableTableManager(_db, _db.prescriptions);
  $$PrescriptionItemsTableTableManager get prescriptionItems =>
      $$PrescriptionItemsTableTableManager(_db, _db.prescriptionItems);
  $$MedicinesTableTableManager get medicines =>
      $$MedicinesTableTableManager(_db, _db.medicines);
  $$PharmacyOrdersTableTableManager get pharmacyOrders =>
      $$PharmacyOrdersTableTableManager(_db, _db.pharmacyOrders);
  $$PharmacyOrderItemsTableTableManager get pharmacyOrderItems =>
      $$PharmacyOrderItemsTableTableManager(_db, _db.pharmacyOrderItems);
  $$DeliveriesTableTableManager get deliveries =>
      $$DeliveriesTableTableManager(_db, _db.deliveries);
  $$DeliveryStatusLogsTableTableManager get deliveryStatusLogs =>
      $$DeliveryStatusLogsTableTableManager(_db, _db.deliveryStatusLogs);
  $$LabsTableTableManager get labs => $$LabsTableTableManager(_db, _db.labs);
  $$LabTestsTableTableManager get labTests =>
      $$LabTestsTableTableManager(_db, _db.labTests);
  $$LabOrdersTableTableManager get labOrders =>
      $$LabOrdersTableTableManager(_db, _db.labOrders);
  $$LabOrderItemsTableTableManager get labOrderItems =>
      $$LabOrderItemsTableTableManager(_db, _db.labOrderItems);
  $$LabReportsTableTableManager get labReports =>
      $$LabReportsTableTableManager(_db, _db.labReports);
  $$AmbulanceRequestsTableTableManager get ambulanceRequests =>
      $$AmbulanceRequestsTableTableManager(_db, _db.ambulanceRequests);
  $$ChatThreadsTableTableManager get chatThreads =>
      $$ChatThreadsTableTableManager(_db, _db.chatThreads);
  $$ChatMessagesTableTableManager get chatMessages =>
      $$ChatMessagesTableTableManager(_db, _db.chatMessages);
  $$SubscriptionPlansTableTableManager get subscriptionPlans =>
      $$SubscriptionPlansTableTableManager(_db, _db.subscriptionPlans);
  $$UserSubscriptionsTableTableManager get userSubscriptions =>
      $$UserSubscriptionsTableTableManager(_db, _db.userSubscriptions);
  $$NotificationsTableTableManager get notifications =>
      $$NotificationsTableTableManager(_db, _db.notifications);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
