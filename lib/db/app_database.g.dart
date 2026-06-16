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
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _telefoneMeta = const VerificationMeta(
    'telefone',
  );
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
    'telefone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'UNIQUE NOT NULL',
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('admin'),
  );
  static const VerificationMeta _gestorIdMeta = const VerificationMeta(
    'gestorId',
  );
  @override
  late final GeneratedColumn<int> gestorId = GeneratedColumn<int>(
    'gestor_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<int> ativo = GeneratedColumn<int>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    telefone,
    email,
    password,
    tipo,
    gestorId,
    ativo,
    createdAt,
    syncStatus,
    serverId,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('telefone')) {
      context.handle(
        _telefoneMeta,
        telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    }
    if (data.containsKey('gestor_id')) {
      context.handle(
        _gestorIdMeta,
        gestorId.isAcceptableOrUnknown(data['gestor_id']!, _gestorIdMeta),
      );
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      telefone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefone'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      ),
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      gestorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gestor_id'],
      ),
      ativo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ativo'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final int id;
  final String nome;
  final String? telefone;
  final String email;
  final String? password;
  final String tipo;
  final int? gestorId;
  final int ativo;
  final String? createdAt;
  final int syncStatus;
  final int? serverId;
  final String? updatedAt;
  const User({
    required this.id,
    required this.nome,
    this.telefone,
    required this.email,
    this.password,
    required this.tipo,
    this.gestorId,
    required this.ativo,
    this.createdAt,
    required this.syncStatus,
    this.serverId,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || telefone != null) {
      map['telefone'] = Variable<String>(telefone);
    }
    map['email'] = Variable<String>(email);
    if (!nullToAbsent || password != null) {
      map['password'] = Variable<String>(password);
    }
    map['tipo'] = Variable<String>(tipo);
    if (!nullToAbsent || gestorId != null) {
      map['gestor_id'] = Variable<int>(gestorId);
    }
    map['ativo'] = Variable<int>(ativo);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    map['sync_status'] = Variable<int>(syncStatus);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      nome: Value(nome),
      telefone: telefone == null && nullToAbsent
          ? const Value.absent()
          : Value(telefone),
      email: Value(email),
      password: password == null && nullToAbsent
          ? const Value.absent()
          : Value(password),
      tipo: Value(tipo),
      gestorId: gestorId == null && nullToAbsent
          ? const Value.absent()
          : Value(gestorId),
      ativo: Value(ativo),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      syncStatus: Value(syncStatus),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      telefone: serializer.fromJson<String?>(json['telefone']),
      email: serializer.fromJson<String>(json['email']),
      password: serializer.fromJson<String?>(json['password']),
      tipo: serializer.fromJson<String>(json['tipo']),
      gestorId: serializer.fromJson<int?>(json['gestorId']),
      ativo: serializer.fromJson<int>(json['ativo']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'telefone': serializer.toJson<String?>(telefone),
      'email': serializer.toJson<String>(email),
      'password': serializer.toJson<String?>(password),
      'tipo': serializer.toJson<String>(tipo),
      'gestorId': serializer.toJson<int?>(gestorId),
      'ativo': serializer.toJson<int>(ativo),
      'createdAt': serializer.toJson<String?>(createdAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'serverId': serializer.toJson<int?>(serverId),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  User copyWith({
    int? id,
    String? nome,
    Value<String?> telefone = const Value.absent(),
    String? email,
    Value<String?> password = const Value.absent(),
    String? tipo,
    Value<int?> gestorId = const Value.absent(),
    int? ativo,
    Value<String?> createdAt = const Value.absent(),
    int? syncStatus,
    Value<int?> serverId = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
  }) => User(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    telefone: telefone.present ? telefone.value : this.telefone,
    email: email ?? this.email,
    password: password.present ? password.value : this.password,
    tipo: tipo ?? this.tipo,
    gestorId: gestorId.present ? gestorId.value : this.gestorId,
    ativo: ativo ?? this.ativo,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    syncStatus: syncStatus ?? this.syncStatus,
    serverId: serverId.present ? serverId.value : this.serverId,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      telefone: data.telefone.present ? data.telefone.value : this.telefone,
      email: data.email.present ? data.email.value : this.email,
      password: data.password.present ? data.password.value : this.password,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      gestorId: data.gestorId.present ? data.gestorId.value : this.gestorId,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('telefone: $telefone, ')
          ..write('email: $email, ')
          ..write('password: $password, ')
          ..write('tipo: $tipo, ')
          ..write('gestorId: $gestorId, ')
          ..write('ativo: $ativo, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverId: $serverId, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nome,
    telefone,
    email,
    password,
    tipo,
    gestorId,
    ativo,
    createdAt,
    syncStatus,
    serverId,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.telefone == this.telefone &&
          other.email == this.email &&
          other.password == this.password &&
          other.tipo == this.tipo &&
          other.gestorId == this.gestorId &&
          other.ativo == this.ativo &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus &&
          other.serverId == this.serverId &&
          other.updatedAt == this.updatedAt);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<int> id;
  final Value<String> nome;
  final Value<String?> telefone;
  final Value<String> email;
  final Value<String?> password;
  final Value<String> tipo;
  final Value<int?> gestorId;
  final Value<int> ativo;
  final Value<String?> createdAt;
  final Value<int> syncStatus;
  final Value<int?> serverId;
  final Value<String?> updatedAt;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.telefone = const Value.absent(),
    this.email = const Value.absent(),
    this.password = const Value.absent(),
    this.tipo = const Value.absent(),
    this.gestorId = const Value.absent(),
    this.ativo = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.serverId = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UsersCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    this.telefone = const Value.absent(),
    required String email,
    this.password = const Value.absent(),
    this.tipo = const Value.absent(),
    this.gestorId = const Value.absent(),
    this.ativo = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.serverId = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : nome = Value(nome),
       email = Value(email);
  static Insertable<User> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? telefone,
    Expression<String>? email,
    Expression<String>? password,
    Expression<String>? tipo,
    Expression<int>? gestorId,
    Expression<int>? ativo,
    Expression<String>? createdAt,
    Expression<int>? syncStatus,
    Expression<int>? serverId,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (telefone != null) 'telefone': telefone,
      if (email != null) 'email': email,
      if (password != null) 'password': password,
      if (tipo != null) 'tipo': tipo,
      if (gestorId != null) 'gestor_id': gestorId,
      if (ativo != null) 'ativo': ativo,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverId != null) 'server_id': serverId,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UsersCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<String?>? telefone,
    Value<String>? email,
    Value<String?>? password,
    Value<String>? tipo,
    Value<int?>? gestorId,
    Value<int>? ativo,
    Value<String?>? createdAt,
    Value<int>? syncStatus,
    Value<int?>? serverId,
    Value<String?>? updatedAt,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      telefone: telefone ?? this.telefone,
      email: email ?? this.email,
      password: password ?? this.password,
      tipo: tipo ?? this.tipo,
      gestorId: gestorId ?? this.gestorId,
      ativo: ativo ?? this.ativo,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      serverId: serverId ?? this.serverId,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (gestorId.present) {
      map['gestor_id'] = Variable<int>(gestorId.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<int>(ativo.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('telefone: $telefone, ')
          ..write('email: $email, ')
          ..write('password: $password, ')
          ..write('tipo: $tipo, ')
          ..write('gestorId: $gestorId, ')
          ..write('ativo: $ativo, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverId: $serverId, ')
          ..write('updatedAt: $updatedAt')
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
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precoVendaMeta = const VerificationMeta(
    'precoVenda',
  );
  @override
  late final GeneratedColumn<double> precoVenda = GeneratedColumn<double>(
    'preco_venda',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gestorIdMeta = const VerificationMeta(
    'gestorId',
  );
  @override
  late final GeneratedColumn<int> gestorId = GeneratedColumn<int>(
    'gestor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<int> ativo = GeneratedColumn<int>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    tipo,
    precoVenda,
    gestorId,
    ativo,
    syncStatus,
    serverId,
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
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('preco_venda')) {
      context.handle(
        _precoVendaMeta,
        precoVenda.isAcceptableOrUnknown(data['preco_venda']!, _precoVendaMeta),
      );
    } else if (isInserting) {
      context.missing(_precoVendaMeta);
    }
    if (data.containsKey('gestor_id')) {
      context.handle(
        _gestorIdMeta,
        gestorId.isAcceptableOrUnknown(data['gestor_id']!, _gestorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gestorIdMeta);
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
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
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      precoVenda: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}preco_venda'],
      )!,
      gestorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gestor_id'],
      )!,
      ativo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ativo'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final int id;
  final String nome;
  final String tipo;
  final double precoVenda;
  final int gestorId;
  final int ativo;
  final int syncStatus;
  final int? serverId;
  final String? createdAt;
  final String? updatedAt;
  const Product({
    required this.id,
    required this.nome,
    required this.tipo,
    required this.precoVenda,
    required this.gestorId,
    required this.ativo,
    required this.syncStatus,
    this.serverId,
    this.createdAt,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['tipo'] = Variable<String>(tipo);
    map['preco_venda'] = Variable<double>(precoVenda);
    map['gestor_id'] = Variable<int>(gestorId);
    map['ativo'] = Variable<int>(ativo);
    map['sync_status'] = Variable<int>(syncStatus);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      nome: Value(nome),
      tipo: Value(tipo),
      precoVenda: Value(precoVenda),
      gestorId: Value(gestorId),
      ativo: Value(ativo),
      syncStatus: Value(syncStatus),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory Product.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      tipo: serializer.fromJson<String>(json['tipo']),
      precoVenda: serializer.fromJson<double>(json['precoVenda']),
      gestorId: serializer.fromJson<int>(json['gestorId']),
      ativo: serializer.fromJson<int>(json['ativo']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'tipo': serializer.toJson<String>(tipo),
      'precoVenda': serializer.toJson<double>(precoVenda),
      'gestorId': serializer.toJson<int>(gestorId),
      'ativo': serializer.toJson<int>(ativo),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'serverId': serializer.toJson<int?>(serverId),
      'createdAt': serializer.toJson<String?>(createdAt),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  Product copyWith({
    int? id,
    String? nome,
    String? tipo,
    double? precoVenda,
    int? gestorId,
    int? ativo,
    int? syncStatus,
    Value<int?> serverId = const Value.absent(),
    Value<String?> createdAt = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
  }) => Product(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    tipo: tipo ?? this.tipo,
    precoVenda: precoVenda ?? this.precoVenda,
    gestorId: gestorId ?? this.gestorId,
    ativo: ativo ?? this.ativo,
    syncStatus: syncStatus ?? this.syncStatus,
    serverId: serverId.present ? serverId.value : this.serverId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      precoVenda: data.precoVenda.present
          ? data.precoVenda.value
          : this.precoVenda,
      gestorId: data.gestorId.present ? data.gestorId.value : this.gestorId,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('tipo: $tipo, ')
          ..write('precoVenda: $precoVenda, ')
          ..write('gestorId: $gestorId, ')
          ..write('ativo: $ativo, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverId: $serverId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nome,
    tipo,
    precoVenda,
    gestorId,
    ativo,
    syncStatus,
    serverId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.tipo == this.tipo &&
          other.precoVenda == this.precoVenda &&
          other.gestorId == this.gestorId &&
          other.ativo == this.ativo &&
          other.syncStatus == this.syncStatus &&
          other.serverId == this.serverId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<int> id;
  final Value<String> nome;
  final Value<String> tipo;
  final Value<double> precoVenda;
  final Value<int> gestorId;
  final Value<int> ativo;
  final Value<int> syncStatus;
  final Value<int?> serverId;
  final Value<String?> createdAt;
  final Value<String?> updatedAt;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.tipo = const Value.absent(),
    this.precoVenda = const Value.absent(),
    this.gestorId = const Value.absent(),
    this.ativo = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.serverId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProductsCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required String tipo,
    required double precoVenda,
    required int gestorId,
    this.ativo = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.serverId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : nome = Value(nome),
       tipo = Value(tipo),
       precoVenda = Value(precoVenda),
       gestorId = Value(gestorId);
  static Insertable<Product> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? tipo,
    Expression<double>? precoVenda,
    Expression<int>? gestorId,
    Expression<int>? ativo,
    Expression<int>? syncStatus,
    Expression<int>? serverId,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (tipo != null) 'tipo': tipo,
      if (precoVenda != null) 'preco_venda': precoVenda,
      if (gestorId != null) 'gestor_id': gestorId,
      if (ativo != null) 'ativo': ativo,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverId != null) 'server_id': serverId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProductsCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<String>? tipo,
    Value<double>? precoVenda,
    Value<int>? gestorId,
    Value<int>? ativo,
    Value<int>? syncStatus,
    Value<int?>? serverId,
    Value<String?>? createdAt,
    Value<String?>? updatedAt,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      tipo: tipo ?? this.tipo,
      precoVenda: precoVenda ?? this.precoVenda,
      gestorId: gestorId ?? this.gestorId,
      ativo: ativo ?? this.ativo,
      syncStatus: syncStatus ?? this.syncStatus,
      serverId: serverId ?? this.serverId,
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
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (precoVenda.present) {
      map['preco_venda'] = Variable<double>(precoVenda.value);
    }
    if (gestorId.present) {
      map['gestor_id'] = Variable<int>(gestorId.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<int>(ativo.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('tipo: $tipo, ')
          ..write('precoVenda: $precoVenda, ')
          ..write('gestorId: $gestorId, ')
          ..write('ativo: $ativo, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverId: $serverId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ReportsTable extends Reports with TableInfo<$ReportsTable, Report> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gestorIdMeta = const VerificationMeta(
    'gestorId',
  );
  @override
  late final GeneratedColumn<int> gestorId = GeneratedColumn<int>(
    'gestor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vendedorIdMeta = const VerificationMeta(
    'vendedorId',
  );
  @override
  late final GeneratedColumn<int> vendedorId = GeneratedColumn<int>(
    'vendedor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataRelatorioMeta = const VerificationMeta(
    'dataRelatorio',
  );
  @override
  late final GeneratedColumn<String> dataRelatorio = GeneratedColumn<String>(
    'data_relatorio',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalVendasMeta = const VerificationMeta(
    'totalVendas',
  );
  @override
  late final GeneratedColumn<double> totalVendas = GeneratedColumn<double>(
    'total_vendas',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalLucroMeta = const VerificationMeta(
    'totalLucro',
  );
  @override
  late final GeneratedColumn<double> totalLucro = GeneratedColumn<double>(
    'total_lucro',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalCaixaMeta = const VerificationMeta(
    'totalCaixa',
  );
  @override
  late final GeneratedColumn<double> totalCaixa = GeneratedColumn<double>(
    'total_caixa',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dinheiroMaoMeta = const VerificationMeta(
    'dinheiroMao',
  );
  @override
  late final GeneratedColumn<double> dinheiroMao = GeneratedColumn<double>(
    'dinheiro_mao',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fechoTpaMeta = const VerificationMeta(
    'fechoTpa',
  );
  @override
  late final GeneratedColumn<double> fechoTpa = GeneratedColumn<double>(
    'fecho_tpa',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _observacoesGeraisMeta = const VerificationMeta(
    'observacoesGerais',
  );
  @override
  late final GeneratedColumn<String> observacoesGerais =
      GeneratedColumn<String>(
        'observacoes_gerais',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _validadoPorMeta = const VerificationMeta(
    'validadoPor',
  );
  @override
  late final GeneratedColumn<int> validadoPor = GeneratedColumn<int>(
    'validado_por',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataValidacaoMeta = const VerificationMeta(
    'dataValidacao',
  );
  @override
  late final GeneratedColumn<String> dataValidacao = GeneratedColumn<String>(
    'data_validacao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _comentarioValidacaoMeta =
      const VerificationMeta('comentarioValidacao');
  @override
  late final GeneratedColumn<String> comentarioValidacao =
      GeneratedColumn<String>(
        'comentario_validacao',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gestorId,
    vendedorId,
    dataRelatorio,
    status,
    totalVendas,
    totalLucro,
    totalCaixa,
    dinheiroMao,
    fechoTpa,
    observacoesGerais,
    validadoPor,
    dataValidacao,
    comentarioValidacao,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reports';
  @override
  VerificationContext validateIntegrity(
    Insertable<Report> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('gestor_id')) {
      context.handle(
        _gestorIdMeta,
        gestorId.isAcceptableOrUnknown(data['gestor_id']!, _gestorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gestorIdMeta);
    }
    if (data.containsKey('vendedor_id')) {
      context.handle(
        _vendedorIdMeta,
        vendedorId.isAcceptableOrUnknown(data['vendedor_id']!, _vendedorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vendedorIdMeta);
    }
    if (data.containsKey('data_relatorio')) {
      context.handle(
        _dataRelatorioMeta,
        dataRelatorio.isAcceptableOrUnknown(
          data['data_relatorio']!,
          _dataRelatorioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataRelatorioMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('total_vendas')) {
      context.handle(
        _totalVendasMeta,
        totalVendas.isAcceptableOrUnknown(
          data['total_vendas']!,
          _totalVendasMeta,
        ),
      );
    }
    if (data.containsKey('total_lucro')) {
      context.handle(
        _totalLucroMeta,
        totalLucro.isAcceptableOrUnknown(data['total_lucro']!, _totalLucroMeta),
      );
    }
    if (data.containsKey('total_caixa')) {
      context.handle(
        _totalCaixaMeta,
        totalCaixa.isAcceptableOrUnknown(data['total_caixa']!, _totalCaixaMeta),
      );
    }
    if (data.containsKey('dinheiro_mao')) {
      context.handle(
        _dinheiroMaoMeta,
        dinheiroMao.isAcceptableOrUnknown(
          data['dinheiro_mao']!,
          _dinheiroMaoMeta,
        ),
      );
    }
    if (data.containsKey('fecho_tpa')) {
      context.handle(
        _fechoTpaMeta,
        fechoTpa.isAcceptableOrUnknown(data['fecho_tpa']!, _fechoTpaMeta),
      );
    }
    if (data.containsKey('observacoes_gerais')) {
      context.handle(
        _observacoesGeraisMeta,
        observacoesGerais.isAcceptableOrUnknown(
          data['observacoes_gerais']!,
          _observacoesGeraisMeta,
        ),
      );
    }
    if (data.containsKey('validado_por')) {
      context.handle(
        _validadoPorMeta,
        validadoPor.isAcceptableOrUnknown(
          data['validado_por']!,
          _validadoPorMeta,
        ),
      );
    }
    if (data.containsKey('data_validacao')) {
      context.handle(
        _dataValidacaoMeta,
        dataValidacao.isAcceptableOrUnknown(
          data['data_validacao']!,
          _dataValidacaoMeta,
        ),
      );
    }
    if (data.containsKey('comentario_validacao')) {
      context.handle(
        _comentarioValidacaoMeta,
        comentarioValidacao.isAcceptableOrUnknown(
          data['comentario_validacao']!,
          _comentarioValidacaoMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Report map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Report(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gestorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gestor_id'],
      )!,
      vendedorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vendedor_id'],
      )!,
      dataRelatorio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_relatorio'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      totalVendas: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_vendas'],
      )!,
      totalLucro: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_lucro'],
      )!,
      totalCaixa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_caixa'],
      )!,
      dinheiroMao: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dinheiro_mao'],
      )!,
      fechoTpa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fecho_tpa'],
      )!,
      observacoesGerais: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes_gerais'],
      ),
      validadoPor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}validado_por'],
      ),
      dataValidacao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_validacao'],
      ),
      comentarioValidacao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comentario_validacao'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $ReportsTable createAlias(String alias) {
    return $ReportsTable(attachedDatabase, alias);
  }
}

class Report extends DataClass implements Insertable<Report> {
  final int id;
  final int gestorId;
  final int vendedorId;
  final String dataRelatorio;
  final int status;
  final double totalVendas;
  final double totalLucro;
  final double totalCaixa;
  final double dinheiroMao;
  final double fechoTpa;
  final String? observacoesGerais;
  final int? validadoPor;
  final String? dataValidacao;
  final String? comentarioValidacao;
  final String? createdAt;
  final String? updatedAt;
  const Report({
    required this.id,
    required this.gestorId,
    required this.vendedorId,
    required this.dataRelatorio,
    required this.status,
    required this.totalVendas,
    required this.totalLucro,
    required this.totalCaixa,
    required this.dinheiroMao,
    required this.fechoTpa,
    this.observacoesGerais,
    this.validadoPor,
    this.dataValidacao,
    this.comentarioValidacao,
    this.createdAt,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['gestor_id'] = Variable<int>(gestorId);
    map['vendedor_id'] = Variable<int>(vendedorId);
    map['data_relatorio'] = Variable<String>(dataRelatorio);
    map['status'] = Variable<int>(status);
    map['total_vendas'] = Variable<double>(totalVendas);
    map['total_lucro'] = Variable<double>(totalLucro);
    map['total_caixa'] = Variable<double>(totalCaixa);
    map['dinheiro_mao'] = Variable<double>(dinheiroMao);
    map['fecho_tpa'] = Variable<double>(fechoTpa);
    if (!nullToAbsent || observacoesGerais != null) {
      map['observacoes_gerais'] = Variable<String>(observacoesGerais);
    }
    if (!nullToAbsent || validadoPor != null) {
      map['validado_por'] = Variable<int>(validadoPor);
    }
    if (!nullToAbsent || dataValidacao != null) {
      map['data_validacao'] = Variable<String>(dataValidacao);
    }
    if (!nullToAbsent || comentarioValidacao != null) {
      map['comentario_validacao'] = Variable<String>(comentarioValidacao);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  ReportsCompanion toCompanion(bool nullToAbsent) {
    return ReportsCompanion(
      id: Value(id),
      gestorId: Value(gestorId),
      vendedorId: Value(vendedorId),
      dataRelatorio: Value(dataRelatorio),
      status: Value(status),
      totalVendas: Value(totalVendas),
      totalLucro: Value(totalLucro),
      totalCaixa: Value(totalCaixa),
      dinheiroMao: Value(dinheiroMao),
      fechoTpa: Value(fechoTpa),
      observacoesGerais: observacoesGerais == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoesGerais),
      validadoPor: validadoPor == null && nullToAbsent
          ? const Value.absent()
          : Value(validadoPor),
      dataValidacao: dataValidacao == null && nullToAbsent
          ? const Value.absent()
          : Value(dataValidacao),
      comentarioValidacao: comentarioValidacao == null && nullToAbsent
          ? const Value.absent()
          : Value(comentarioValidacao),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory Report.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Report(
      id: serializer.fromJson<int>(json['id']),
      gestorId: serializer.fromJson<int>(json['gestorId']),
      vendedorId: serializer.fromJson<int>(json['vendedorId']),
      dataRelatorio: serializer.fromJson<String>(json['dataRelatorio']),
      status: serializer.fromJson<int>(json['status']),
      totalVendas: serializer.fromJson<double>(json['totalVendas']),
      totalLucro: serializer.fromJson<double>(json['totalLucro']),
      totalCaixa: serializer.fromJson<double>(json['totalCaixa']),
      dinheiroMao: serializer.fromJson<double>(json['dinheiroMao']),
      fechoTpa: serializer.fromJson<double>(json['fechoTpa']),
      observacoesGerais: serializer.fromJson<String?>(
        json['observacoesGerais'],
      ),
      validadoPor: serializer.fromJson<int?>(json['validadoPor']),
      dataValidacao: serializer.fromJson<String?>(json['dataValidacao']),
      comentarioValidacao: serializer.fromJson<String?>(
        json['comentarioValidacao'],
      ),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gestorId': serializer.toJson<int>(gestorId),
      'vendedorId': serializer.toJson<int>(vendedorId),
      'dataRelatorio': serializer.toJson<String>(dataRelatorio),
      'status': serializer.toJson<int>(status),
      'totalVendas': serializer.toJson<double>(totalVendas),
      'totalLucro': serializer.toJson<double>(totalLucro),
      'totalCaixa': serializer.toJson<double>(totalCaixa),
      'dinheiroMao': serializer.toJson<double>(dinheiroMao),
      'fechoTpa': serializer.toJson<double>(fechoTpa),
      'observacoesGerais': serializer.toJson<String?>(observacoesGerais),
      'validadoPor': serializer.toJson<int?>(validadoPor),
      'dataValidacao': serializer.toJson<String?>(dataValidacao),
      'comentarioValidacao': serializer.toJson<String?>(comentarioValidacao),
      'createdAt': serializer.toJson<String?>(createdAt),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  Report copyWith({
    int? id,
    int? gestorId,
    int? vendedorId,
    String? dataRelatorio,
    int? status,
    double? totalVendas,
    double? totalLucro,
    double? totalCaixa,
    double? dinheiroMao,
    double? fechoTpa,
    Value<String?> observacoesGerais = const Value.absent(),
    Value<int?> validadoPor = const Value.absent(),
    Value<String?> dataValidacao = const Value.absent(),
    Value<String?> comentarioValidacao = const Value.absent(),
    Value<String?> createdAt = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
  }) => Report(
    id: id ?? this.id,
    gestorId: gestorId ?? this.gestorId,
    vendedorId: vendedorId ?? this.vendedorId,
    dataRelatorio: dataRelatorio ?? this.dataRelatorio,
    status: status ?? this.status,
    totalVendas: totalVendas ?? this.totalVendas,
    totalLucro: totalLucro ?? this.totalLucro,
    totalCaixa: totalCaixa ?? this.totalCaixa,
    dinheiroMao: dinheiroMao ?? this.dinheiroMao,
    fechoTpa: fechoTpa ?? this.fechoTpa,
    observacoesGerais: observacoesGerais.present
        ? observacoesGerais.value
        : this.observacoesGerais,
    validadoPor: validadoPor.present ? validadoPor.value : this.validadoPor,
    dataValidacao: dataValidacao.present
        ? dataValidacao.value
        : this.dataValidacao,
    comentarioValidacao: comentarioValidacao.present
        ? comentarioValidacao.value
        : this.comentarioValidacao,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  Report copyWithCompanion(ReportsCompanion data) {
    return Report(
      id: data.id.present ? data.id.value : this.id,
      gestorId: data.gestorId.present ? data.gestorId.value : this.gestorId,
      vendedorId: data.vendedorId.present
          ? data.vendedorId.value
          : this.vendedorId,
      dataRelatorio: data.dataRelatorio.present
          ? data.dataRelatorio.value
          : this.dataRelatorio,
      status: data.status.present ? data.status.value : this.status,
      totalVendas: data.totalVendas.present
          ? data.totalVendas.value
          : this.totalVendas,
      totalLucro: data.totalLucro.present
          ? data.totalLucro.value
          : this.totalLucro,
      totalCaixa: data.totalCaixa.present
          ? data.totalCaixa.value
          : this.totalCaixa,
      dinheiroMao: data.dinheiroMao.present
          ? data.dinheiroMao.value
          : this.dinheiroMao,
      fechoTpa: data.fechoTpa.present ? data.fechoTpa.value : this.fechoTpa,
      observacoesGerais: data.observacoesGerais.present
          ? data.observacoesGerais.value
          : this.observacoesGerais,
      validadoPor: data.validadoPor.present
          ? data.validadoPor.value
          : this.validadoPor,
      dataValidacao: data.dataValidacao.present
          ? data.dataValidacao.value
          : this.dataValidacao,
      comentarioValidacao: data.comentarioValidacao.present
          ? data.comentarioValidacao.value
          : this.comentarioValidacao,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Report(')
          ..write('id: $id, ')
          ..write('gestorId: $gestorId, ')
          ..write('vendedorId: $vendedorId, ')
          ..write('dataRelatorio: $dataRelatorio, ')
          ..write('status: $status, ')
          ..write('totalVendas: $totalVendas, ')
          ..write('totalLucro: $totalLucro, ')
          ..write('totalCaixa: $totalCaixa, ')
          ..write('dinheiroMao: $dinheiroMao, ')
          ..write('fechoTpa: $fechoTpa, ')
          ..write('observacoesGerais: $observacoesGerais, ')
          ..write('validadoPor: $validadoPor, ')
          ..write('dataValidacao: $dataValidacao, ')
          ..write('comentarioValidacao: $comentarioValidacao, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gestorId,
    vendedorId,
    dataRelatorio,
    status,
    totalVendas,
    totalLucro,
    totalCaixa,
    dinheiroMao,
    fechoTpa,
    observacoesGerais,
    validadoPor,
    dataValidacao,
    comentarioValidacao,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Report &&
          other.id == this.id &&
          other.gestorId == this.gestorId &&
          other.vendedorId == this.vendedorId &&
          other.dataRelatorio == this.dataRelatorio &&
          other.status == this.status &&
          other.totalVendas == this.totalVendas &&
          other.totalLucro == this.totalLucro &&
          other.totalCaixa == this.totalCaixa &&
          other.dinheiroMao == this.dinheiroMao &&
          other.fechoTpa == this.fechoTpa &&
          other.observacoesGerais == this.observacoesGerais &&
          other.validadoPor == this.validadoPor &&
          other.dataValidacao == this.dataValidacao &&
          other.comentarioValidacao == this.comentarioValidacao &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ReportsCompanion extends UpdateCompanion<Report> {
  final Value<int> id;
  final Value<int> gestorId;
  final Value<int> vendedorId;
  final Value<String> dataRelatorio;
  final Value<int> status;
  final Value<double> totalVendas;
  final Value<double> totalLucro;
  final Value<double> totalCaixa;
  final Value<double> dinheiroMao;
  final Value<double> fechoTpa;
  final Value<String?> observacoesGerais;
  final Value<int?> validadoPor;
  final Value<String?> dataValidacao;
  final Value<String?> comentarioValidacao;
  final Value<String?> createdAt;
  final Value<String?> updatedAt;
  const ReportsCompanion({
    this.id = const Value.absent(),
    this.gestorId = const Value.absent(),
    this.vendedorId = const Value.absent(),
    this.dataRelatorio = const Value.absent(),
    this.status = const Value.absent(),
    this.totalVendas = const Value.absent(),
    this.totalLucro = const Value.absent(),
    this.totalCaixa = const Value.absent(),
    this.dinheiroMao = const Value.absent(),
    this.fechoTpa = const Value.absent(),
    this.observacoesGerais = const Value.absent(),
    this.validadoPor = const Value.absent(),
    this.dataValidacao = const Value.absent(),
    this.comentarioValidacao = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ReportsCompanion.insert({
    this.id = const Value.absent(),
    required int gestorId,
    required int vendedorId,
    required String dataRelatorio,
    this.status = const Value.absent(),
    this.totalVendas = const Value.absent(),
    this.totalLucro = const Value.absent(),
    this.totalCaixa = const Value.absent(),
    this.dinheiroMao = const Value.absent(),
    this.fechoTpa = const Value.absent(),
    this.observacoesGerais = const Value.absent(),
    this.validadoPor = const Value.absent(),
    this.dataValidacao = const Value.absent(),
    this.comentarioValidacao = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : gestorId = Value(gestorId),
       vendedorId = Value(vendedorId),
       dataRelatorio = Value(dataRelatorio);
  static Insertable<Report> custom({
    Expression<int>? id,
    Expression<int>? gestorId,
    Expression<int>? vendedorId,
    Expression<String>? dataRelatorio,
    Expression<int>? status,
    Expression<double>? totalVendas,
    Expression<double>? totalLucro,
    Expression<double>? totalCaixa,
    Expression<double>? dinheiroMao,
    Expression<double>? fechoTpa,
    Expression<String>? observacoesGerais,
    Expression<int>? validadoPor,
    Expression<String>? dataValidacao,
    Expression<String>? comentarioValidacao,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gestorId != null) 'gestor_id': gestorId,
      if (vendedorId != null) 'vendedor_id': vendedorId,
      if (dataRelatorio != null) 'data_relatorio': dataRelatorio,
      if (status != null) 'status': status,
      if (totalVendas != null) 'total_vendas': totalVendas,
      if (totalLucro != null) 'total_lucro': totalLucro,
      if (totalCaixa != null) 'total_caixa': totalCaixa,
      if (dinheiroMao != null) 'dinheiro_mao': dinheiroMao,
      if (fechoTpa != null) 'fecho_tpa': fechoTpa,
      if (observacoesGerais != null) 'observacoes_gerais': observacoesGerais,
      if (validadoPor != null) 'validado_por': validadoPor,
      if (dataValidacao != null) 'data_validacao': dataValidacao,
      if (comentarioValidacao != null)
        'comentario_validacao': comentarioValidacao,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ReportsCompanion copyWith({
    Value<int>? id,
    Value<int>? gestorId,
    Value<int>? vendedorId,
    Value<String>? dataRelatorio,
    Value<int>? status,
    Value<double>? totalVendas,
    Value<double>? totalLucro,
    Value<double>? totalCaixa,
    Value<double>? dinheiroMao,
    Value<double>? fechoTpa,
    Value<String?>? observacoesGerais,
    Value<int?>? validadoPor,
    Value<String?>? dataValidacao,
    Value<String?>? comentarioValidacao,
    Value<String?>? createdAt,
    Value<String?>? updatedAt,
  }) {
    return ReportsCompanion(
      id: id ?? this.id,
      gestorId: gestorId ?? this.gestorId,
      vendedorId: vendedorId ?? this.vendedorId,
      dataRelatorio: dataRelatorio ?? this.dataRelatorio,
      status: status ?? this.status,
      totalVendas: totalVendas ?? this.totalVendas,
      totalLucro: totalLucro ?? this.totalLucro,
      totalCaixa: totalCaixa ?? this.totalCaixa,
      dinheiroMao: dinheiroMao ?? this.dinheiroMao,
      fechoTpa: fechoTpa ?? this.fechoTpa,
      observacoesGerais: observacoesGerais ?? this.observacoesGerais,
      validadoPor: validadoPor ?? this.validadoPor,
      dataValidacao: dataValidacao ?? this.dataValidacao,
      comentarioValidacao: comentarioValidacao ?? this.comentarioValidacao,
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
    if (gestorId.present) {
      map['gestor_id'] = Variable<int>(gestorId.value);
    }
    if (vendedorId.present) {
      map['vendedor_id'] = Variable<int>(vendedorId.value);
    }
    if (dataRelatorio.present) {
      map['data_relatorio'] = Variable<String>(dataRelatorio.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (totalVendas.present) {
      map['total_vendas'] = Variable<double>(totalVendas.value);
    }
    if (totalLucro.present) {
      map['total_lucro'] = Variable<double>(totalLucro.value);
    }
    if (totalCaixa.present) {
      map['total_caixa'] = Variable<double>(totalCaixa.value);
    }
    if (dinheiroMao.present) {
      map['dinheiro_mao'] = Variable<double>(dinheiroMao.value);
    }
    if (fechoTpa.present) {
      map['fecho_tpa'] = Variable<double>(fechoTpa.value);
    }
    if (observacoesGerais.present) {
      map['observacoes_gerais'] = Variable<String>(observacoesGerais.value);
    }
    if (validadoPor.present) {
      map['validado_por'] = Variable<int>(validadoPor.value);
    }
    if (dataValidacao.present) {
      map['data_validacao'] = Variable<String>(dataValidacao.value);
    }
    if (comentarioValidacao.present) {
      map['comentario_validacao'] = Variable<String>(comentarioValidacao.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportsCompanion(')
          ..write('id: $id, ')
          ..write('gestorId: $gestorId, ')
          ..write('vendedorId: $vendedorId, ')
          ..write('dataRelatorio: $dataRelatorio, ')
          ..write('status: $status, ')
          ..write('totalVendas: $totalVendas, ')
          ..write('totalLucro: $totalLucro, ')
          ..write('totalCaixa: $totalCaixa, ')
          ..write('dinheiroMao: $dinheiroMao, ')
          ..write('fechoTpa: $fechoTpa, ')
          ..write('observacoesGerais: $observacoesGerais, ')
          ..write('validadoPor: $validadoPor, ')
          ..write('dataValidacao: $dataValidacao, ')
          ..write('comentarioValidacao: $comentarioValidacao, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ReportProductsTable extends ReportProducts
    with TableInfo<$ReportProductsTable, ReportProduct> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportProductsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _reportIdMeta = const VerificationMeta(
    'reportId',
  );
  @override
  late final GeneratedColumn<int> reportId = GeneratedColumn<int>(
    'report_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  );
  static const VerificationMeta _entradaMeta = const VerificationMeta(
    'entrada',
  );
  @override
  late final GeneratedColumn<int> entrada = GeneratedColumn<int>(
    'entrada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _restoMeta = const VerificationMeta('resto');
  @override
  late final GeneratedColumn<int> resto = GeneratedColumn<int>(
    'resto',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _saidaMeta = const VerificationMeta('saida');
  @override
  late final GeneratedColumn<int> saida = GeneratedColumn<int>(
    'saida',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _quantidadeVendidaMeta = const VerificationMeta(
    'quantidadeVendida',
  );
  @override
  late final GeneratedColumn<int> quantidadeVendida = GeneratedColumn<int>(
    'quantidade_vendida',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _precoUnitarioMeta = const VerificationMeta(
    'precoUnitario',
  );
  @override
  late final GeneratedColumn<double> precoUnitario = GeneratedColumn<double>(
    'preco_unitario',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lucroUnitarioMeta = const VerificationMeta(
    'lucroUnitario',
  );
  @override
  late final GeneratedColumn<double> lucroUnitario = GeneratedColumn<double>(
    'lucro_unitario',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalVendidoMeta = const VerificationMeta(
    'totalVendido',
  );
  @override
  late final GeneratedColumn<double> totalVendido = GeneratedColumn<double>(
    'total_vendido',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalLucroMeta = const VerificationMeta(
    'totalLucro',
  );
  @override
  late final GeneratedColumn<double> totalLucro = GeneratedColumn<double>(
    'total_lucro',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    reportId,
    productId,
    entrada,
    resto,
    saida,
    quantidadeVendida,
    precoUnitario,
    lucroUnitario,
    totalVendido,
    totalLucro,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'report_products';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportProduct> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('report_id')) {
      context.handle(
        _reportIdMeta,
        reportId.isAcceptableOrUnknown(data['report_id']!, _reportIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reportIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('entrada')) {
      context.handle(
        _entradaMeta,
        entrada.isAcceptableOrUnknown(data['entrada']!, _entradaMeta),
      );
    }
    if (data.containsKey('resto')) {
      context.handle(
        _restoMeta,
        resto.isAcceptableOrUnknown(data['resto']!, _restoMeta),
      );
    }
    if (data.containsKey('saida')) {
      context.handle(
        _saidaMeta,
        saida.isAcceptableOrUnknown(data['saida']!, _saidaMeta),
      );
    }
    if (data.containsKey('quantidade_vendida')) {
      context.handle(
        _quantidadeVendidaMeta,
        quantidadeVendida.isAcceptableOrUnknown(
          data['quantidade_vendida']!,
          _quantidadeVendidaMeta,
        ),
      );
    }
    if (data.containsKey('preco_unitario')) {
      context.handle(
        _precoUnitarioMeta,
        precoUnitario.isAcceptableOrUnknown(
          data['preco_unitario']!,
          _precoUnitarioMeta,
        ),
      );
    }
    if (data.containsKey('lucro_unitario')) {
      context.handle(
        _lucroUnitarioMeta,
        lucroUnitario.isAcceptableOrUnknown(
          data['lucro_unitario']!,
          _lucroUnitarioMeta,
        ),
      );
    }
    if (data.containsKey('total_vendido')) {
      context.handle(
        _totalVendidoMeta,
        totalVendido.isAcceptableOrUnknown(
          data['total_vendido']!,
          _totalVendidoMeta,
        ),
      );
    }
    if (data.containsKey('total_lucro')) {
      context.handle(
        _totalLucroMeta,
        totalLucro.isAcceptableOrUnknown(data['total_lucro']!, _totalLucroMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReportProduct map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportProduct(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reportId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}report_id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      entrada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entrada'],
      )!,
      resto: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}resto'],
      )!,
      saida: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}saida'],
      )!,
      quantidadeVendida: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantidade_vendida'],
      )!,
      precoUnitario: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}preco_unitario'],
      )!,
      lucroUnitario: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lucro_unitario'],
      )!,
      totalVendido: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_vendido'],
      )!,
      totalLucro: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_lucro'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $ReportProductsTable createAlias(String alias) {
    return $ReportProductsTable(attachedDatabase, alias);
  }
}

class ReportProduct extends DataClass implements Insertable<ReportProduct> {
  final int id;
  final int reportId;
  final int productId;
  final int entrada;
  final int resto;
  final int saida;
  final int quantidadeVendida;
  final double precoUnitario;
  final double lucroUnitario;
  final double totalVendido;
  final double totalLucro;
  final String? createdAt;
  final String? updatedAt;
  const ReportProduct({
    required this.id,
    required this.reportId,
    required this.productId,
    required this.entrada,
    required this.resto,
    required this.saida,
    required this.quantidadeVendida,
    required this.precoUnitario,
    required this.lucroUnitario,
    required this.totalVendido,
    required this.totalLucro,
    this.createdAt,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['report_id'] = Variable<int>(reportId);
    map['product_id'] = Variable<int>(productId);
    map['entrada'] = Variable<int>(entrada);
    map['resto'] = Variable<int>(resto);
    map['saida'] = Variable<int>(saida);
    map['quantidade_vendida'] = Variable<int>(quantidadeVendida);
    map['preco_unitario'] = Variable<double>(precoUnitario);
    map['lucro_unitario'] = Variable<double>(lucroUnitario);
    map['total_vendido'] = Variable<double>(totalVendido);
    map['total_lucro'] = Variable<double>(totalLucro);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  ReportProductsCompanion toCompanion(bool nullToAbsent) {
    return ReportProductsCompanion(
      id: Value(id),
      reportId: Value(reportId),
      productId: Value(productId),
      entrada: Value(entrada),
      resto: Value(resto),
      saida: Value(saida),
      quantidadeVendida: Value(quantidadeVendida),
      precoUnitario: Value(precoUnitario),
      lucroUnitario: Value(lucroUnitario),
      totalVendido: Value(totalVendido),
      totalLucro: Value(totalLucro),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory ReportProduct.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportProduct(
      id: serializer.fromJson<int>(json['id']),
      reportId: serializer.fromJson<int>(json['reportId']),
      productId: serializer.fromJson<int>(json['productId']),
      entrada: serializer.fromJson<int>(json['entrada']),
      resto: serializer.fromJson<int>(json['resto']),
      saida: serializer.fromJson<int>(json['saida']),
      quantidadeVendida: serializer.fromJson<int>(json['quantidadeVendida']),
      precoUnitario: serializer.fromJson<double>(json['precoUnitario']),
      lucroUnitario: serializer.fromJson<double>(json['lucroUnitario']),
      totalVendido: serializer.fromJson<double>(json['totalVendido']),
      totalLucro: serializer.fromJson<double>(json['totalLucro']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reportId': serializer.toJson<int>(reportId),
      'productId': serializer.toJson<int>(productId),
      'entrada': serializer.toJson<int>(entrada),
      'resto': serializer.toJson<int>(resto),
      'saida': serializer.toJson<int>(saida),
      'quantidadeVendida': serializer.toJson<int>(quantidadeVendida),
      'precoUnitario': serializer.toJson<double>(precoUnitario),
      'lucroUnitario': serializer.toJson<double>(lucroUnitario),
      'totalVendido': serializer.toJson<double>(totalVendido),
      'totalLucro': serializer.toJson<double>(totalLucro),
      'createdAt': serializer.toJson<String?>(createdAt),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  ReportProduct copyWith({
    int? id,
    int? reportId,
    int? productId,
    int? entrada,
    int? resto,
    int? saida,
    int? quantidadeVendida,
    double? precoUnitario,
    double? lucroUnitario,
    double? totalVendido,
    double? totalLucro,
    Value<String?> createdAt = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
  }) => ReportProduct(
    id: id ?? this.id,
    reportId: reportId ?? this.reportId,
    productId: productId ?? this.productId,
    entrada: entrada ?? this.entrada,
    resto: resto ?? this.resto,
    saida: saida ?? this.saida,
    quantidadeVendida: quantidadeVendida ?? this.quantidadeVendida,
    precoUnitario: precoUnitario ?? this.precoUnitario,
    lucroUnitario: lucroUnitario ?? this.lucroUnitario,
    totalVendido: totalVendido ?? this.totalVendido,
    totalLucro: totalLucro ?? this.totalLucro,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  ReportProduct copyWithCompanion(ReportProductsCompanion data) {
    return ReportProduct(
      id: data.id.present ? data.id.value : this.id,
      reportId: data.reportId.present ? data.reportId.value : this.reportId,
      productId: data.productId.present ? data.productId.value : this.productId,
      entrada: data.entrada.present ? data.entrada.value : this.entrada,
      resto: data.resto.present ? data.resto.value : this.resto,
      saida: data.saida.present ? data.saida.value : this.saida,
      quantidadeVendida: data.quantidadeVendida.present
          ? data.quantidadeVendida.value
          : this.quantidadeVendida,
      precoUnitario: data.precoUnitario.present
          ? data.precoUnitario.value
          : this.precoUnitario,
      lucroUnitario: data.lucroUnitario.present
          ? data.lucroUnitario.value
          : this.lucroUnitario,
      totalVendido: data.totalVendido.present
          ? data.totalVendido.value
          : this.totalVendido,
      totalLucro: data.totalLucro.present
          ? data.totalLucro.value
          : this.totalLucro,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportProduct(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('productId: $productId, ')
          ..write('entrada: $entrada, ')
          ..write('resto: $resto, ')
          ..write('saida: $saida, ')
          ..write('quantidadeVendida: $quantidadeVendida, ')
          ..write('precoUnitario: $precoUnitario, ')
          ..write('lucroUnitario: $lucroUnitario, ')
          ..write('totalVendido: $totalVendido, ')
          ..write('totalLucro: $totalLucro, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    reportId,
    productId,
    entrada,
    resto,
    saida,
    quantidadeVendida,
    precoUnitario,
    lucroUnitario,
    totalVendido,
    totalLucro,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportProduct &&
          other.id == this.id &&
          other.reportId == this.reportId &&
          other.productId == this.productId &&
          other.entrada == this.entrada &&
          other.resto == this.resto &&
          other.saida == this.saida &&
          other.quantidadeVendida == this.quantidadeVendida &&
          other.precoUnitario == this.precoUnitario &&
          other.lucroUnitario == this.lucroUnitario &&
          other.totalVendido == this.totalVendido &&
          other.totalLucro == this.totalLucro &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ReportProductsCompanion extends UpdateCompanion<ReportProduct> {
  final Value<int> id;
  final Value<int> reportId;
  final Value<int> productId;
  final Value<int> entrada;
  final Value<int> resto;
  final Value<int> saida;
  final Value<int> quantidadeVendida;
  final Value<double> precoUnitario;
  final Value<double> lucroUnitario;
  final Value<double> totalVendido;
  final Value<double> totalLucro;
  final Value<String?> createdAt;
  final Value<String?> updatedAt;
  const ReportProductsCompanion({
    this.id = const Value.absent(),
    this.reportId = const Value.absent(),
    this.productId = const Value.absent(),
    this.entrada = const Value.absent(),
    this.resto = const Value.absent(),
    this.saida = const Value.absent(),
    this.quantidadeVendida = const Value.absent(),
    this.precoUnitario = const Value.absent(),
    this.lucroUnitario = const Value.absent(),
    this.totalVendido = const Value.absent(),
    this.totalLucro = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ReportProductsCompanion.insert({
    this.id = const Value.absent(),
    required int reportId,
    required int productId,
    this.entrada = const Value.absent(),
    this.resto = const Value.absent(),
    this.saida = const Value.absent(),
    this.quantidadeVendida = const Value.absent(),
    this.precoUnitario = const Value.absent(),
    this.lucroUnitario = const Value.absent(),
    this.totalVendido = const Value.absent(),
    this.totalLucro = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : reportId = Value(reportId),
       productId = Value(productId);
  static Insertable<ReportProduct> custom({
    Expression<int>? id,
    Expression<int>? reportId,
    Expression<int>? productId,
    Expression<int>? entrada,
    Expression<int>? resto,
    Expression<int>? saida,
    Expression<int>? quantidadeVendida,
    Expression<double>? precoUnitario,
    Expression<double>? lucroUnitario,
    Expression<double>? totalVendido,
    Expression<double>? totalLucro,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reportId != null) 'report_id': reportId,
      if (productId != null) 'product_id': productId,
      if (entrada != null) 'entrada': entrada,
      if (resto != null) 'resto': resto,
      if (saida != null) 'saida': saida,
      if (quantidadeVendida != null) 'quantidade_vendida': quantidadeVendida,
      if (precoUnitario != null) 'preco_unitario': precoUnitario,
      if (lucroUnitario != null) 'lucro_unitario': lucroUnitario,
      if (totalVendido != null) 'total_vendido': totalVendido,
      if (totalLucro != null) 'total_lucro': totalLucro,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ReportProductsCompanion copyWith({
    Value<int>? id,
    Value<int>? reportId,
    Value<int>? productId,
    Value<int>? entrada,
    Value<int>? resto,
    Value<int>? saida,
    Value<int>? quantidadeVendida,
    Value<double>? precoUnitario,
    Value<double>? lucroUnitario,
    Value<double>? totalVendido,
    Value<double>? totalLucro,
    Value<String?>? createdAt,
    Value<String?>? updatedAt,
  }) {
    return ReportProductsCompanion(
      id: id ?? this.id,
      reportId: reportId ?? this.reportId,
      productId: productId ?? this.productId,
      entrada: entrada ?? this.entrada,
      resto: resto ?? this.resto,
      saida: saida ?? this.saida,
      quantidadeVendida: quantidadeVendida ?? this.quantidadeVendida,
      precoUnitario: precoUnitario ?? this.precoUnitario,
      lucroUnitario: lucroUnitario ?? this.lucroUnitario,
      totalVendido: totalVendido ?? this.totalVendido,
      totalLucro: totalLucro ?? this.totalLucro,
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
    if (reportId.present) {
      map['report_id'] = Variable<int>(reportId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (entrada.present) {
      map['entrada'] = Variable<int>(entrada.value);
    }
    if (resto.present) {
      map['resto'] = Variable<int>(resto.value);
    }
    if (saida.present) {
      map['saida'] = Variable<int>(saida.value);
    }
    if (quantidadeVendida.present) {
      map['quantidade_vendida'] = Variable<int>(quantidadeVendida.value);
    }
    if (precoUnitario.present) {
      map['preco_unitario'] = Variable<double>(precoUnitario.value);
    }
    if (lucroUnitario.present) {
      map['lucro_unitario'] = Variable<double>(lucroUnitario.value);
    }
    if (totalVendido.present) {
      map['total_vendido'] = Variable<double>(totalVendido.value);
    }
    if (totalLucro.present) {
      map['total_lucro'] = Variable<double>(totalLucro.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportProductsCompanion(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('productId: $productId, ')
          ..write('entrada: $entrada, ')
          ..write('resto: $resto, ')
          ..write('saida: $saida, ')
          ..write('quantidadeVendida: $quantidadeVendida, ')
          ..write('precoUnitario: $precoUnitario, ')
          ..write('lucroUnitario: $lucroUnitario, ')
          ..write('totalVendido: $totalVendido, ')
          ..write('totalLucro: $totalLucro, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ReportCategoriesTable extends ReportCategories
    with TableInfo<$ReportCategoriesTable, ReportCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportCategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconeMeta = const VerificationMeta('icone');
  @override
  late final GeneratedColumn<String> icone = GeneratedColumn<String>(
    'icone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _corMeta = const VerificationMeta('cor');
  @override
  late final GeneratedColumn<String> cor = GeneratedColumn<String>(
    'cor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<int> ativo = GeneratedColumn<int>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [id, nome, icone, cor, ativo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'report_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('icone')) {
      context.handle(
        _iconeMeta,
        icone.isAcceptableOrUnknown(data['icone']!, _iconeMeta),
      );
    }
    if (data.containsKey('cor')) {
      context.handle(
        _corMeta,
        cor.isAcceptableOrUnknown(data['cor']!, _corMeta),
      );
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReportCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      icone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icone'],
      ),
      cor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cor'],
      ),
      ativo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ativo'],
      )!,
    );
  }

  @override
  $ReportCategoriesTable createAlias(String alias) {
    return $ReportCategoriesTable(attachedDatabase, alias);
  }
}

class ReportCategory extends DataClass implements Insertable<ReportCategory> {
  final int id;
  final String nome;
  final String? icone;
  final String? cor;
  final int ativo;
  const ReportCategory({
    required this.id,
    required this.nome,
    this.icone,
    this.cor,
    required this.ativo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || icone != null) {
      map['icone'] = Variable<String>(icone);
    }
    if (!nullToAbsent || cor != null) {
      map['cor'] = Variable<String>(cor);
    }
    map['ativo'] = Variable<int>(ativo);
    return map;
  }

  ReportCategoriesCompanion toCompanion(bool nullToAbsent) {
    return ReportCategoriesCompanion(
      id: Value(id),
      nome: Value(nome),
      icone: icone == null && nullToAbsent
          ? const Value.absent()
          : Value(icone),
      cor: cor == null && nullToAbsent ? const Value.absent() : Value(cor),
      ativo: Value(ativo),
    );
  }

  factory ReportCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportCategory(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      icone: serializer.fromJson<String?>(json['icone']),
      cor: serializer.fromJson<String?>(json['cor']),
      ativo: serializer.fromJson<int>(json['ativo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'icone': serializer.toJson<String?>(icone),
      'cor': serializer.toJson<String?>(cor),
      'ativo': serializer.toJson<int>(ativo),
    };
  }

  ReportCategory copyWith({
    int? id,
    String? nome,
    Value<String?> icone = const Value.absent(),
    Value<String?> cor = const Value.absent(),
    int? ativo,
  }) => ReportCategory(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    icone: icone.present ? icone.value : this.icone,
    cor: cor.present ? cor.value : this.cor,
    ativo: ativo ?? this.ativo,
  );
  ReportCategory copyWithCompanion(ReportCategoriesCompanion data) {
    return ReportCategory(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      icone: data.icone.present ? data.icone.value : this.icone,
      cor: data.cor.present ? data.cor.value : this.cor,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportCategory(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('icone: $icone, ')
          ..write('cor: $cor, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, icone, cor, ativo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportCategory &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.icone == this.icone &&
          other.cor == this.cor &&
          other.ativo == this.ativo);
}

class ReportCategoriesCompanion extends UpdateCompanion<ReportCategory> {
  final Value<int> id;
  final Value<String> nome;
  final Value<String?> icone;
  final Value<String?> cor;
  final Value<int> ativo;
  const ReportCategoriesCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.icone = const Value.absent(),
    this.cor = const Value.absent(),
    this.ativo = const Value.absent(),
  });
  ReportCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    this.icone = const Value.absent(),
    this.cor = const Value.absent(),
    this.ativo = const Value.absent(),
  }) : nome = Value(nome);
  static Insertable<ReportCategory> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? icone,
    Expression<String>? cor,
    Expression<int>? ativo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (icone != null) 'icone': icone,
      if (cor != null) 'cor': cor,
      if (ativo != null) 'ativo': ativo,
    });
  }

  ReportCategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<String?>? icone,
    Value<String?>? cor,
    Value<int>? ativo,
  }) {
    return ReportCategoriesCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      icone: icone ?? this.icone,
      cor: cor ?? this.cor,
      ativo: ativo ?? this.ativo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (icone.present) {
      map['icone'] = Variable<String>(icone.value);
    }
    if (cor.present) {
      map['cor'] = Variable<String>(cor.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<int>(ativo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('icone: $icone, ')
          ..write('cor: $cor, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }
}

class $ReportEntriesTable extends ReportEntries
    with TableInfo<$ReportEntriesTable, ReportEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _reportIdMeta = const VerificationMeta(
    'reportId',
  );
  @override
  late final GeneratedColumn<int> reportId = GeneratedColumn<int>(
    'report_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<int> categoriaId = GeneratedColumn<int>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta(
    'descricao',
  );
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    reportId,
    categoriaId,
    descricao,
    valor,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'report_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('report_id')) {
      context.handle(
        _reportIdMeta,
        reportId.isAcceptableOrUnknown(data['report_id']!, _reportIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reportIdMeta);
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReportEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reportId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}report_id'],
      )!,
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}categoria_id'],
      )!,
      descricao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descricao'],
      ),
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $ReportEntriesTable createAlias(String alias) {
    return $ReportEntriesTable(attachedDatabase, alias);
  }
}

class ReportEntry extends DataClass implements Insertable<ReportEntry> {
  final int id;
  final int reportId;
  final int categoriaId;
  final String? descricao;
  final double valor;
  final String? createdAt;
  const ReportEntry({
    required this.id,
    required this.reportId,
    required this.categoriaId,
    this.descricao,
    required this.valor,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['report_id'] = Variable<int>(reportId);
    map['categoria_id'] = Variable<int>(categoriaId);
    if (!nullToAbsent || descricao != null) {
      map['descricao'] = Variable<String>(descricao);
    }
    map['valor'] = Variable<double>(valor);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    return map;
  }

  ReportEntriesCompanion toCompanion(bool nullToAbsent) {
    return ReportEntriesCompanion(
      id: Value(id),
      reportId: Value(reportId),
      categoriaId: Value(categoriaId),
      descricao: descricao == null && nullToAbsent
          ? const Value.absent()
          : Value(descricao),
      valor: Value(valor),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory ReportEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportEntry(
      id: serializer.fromJson<int>(json['id']),
      reportId: serializer.fromJson<int>(json['reportId']),
      categoriaId: serializer.fromJson<int>(json['categoriaId']),
      descricao: serializer.fromJson<String?>(json['descricao']),
      valor: serializer.fromJson<double>(json['valor']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reportId': serializer.toJson<int>(reportId),
      'categoriaId': serializer.toJson<int>(categoriaId),
      'descricao': serializer.toJson<String?>(descricao),
      'valor': serializer.toJson<double>(valor),
      'createdAt': serializer.toJson<String?>(createdAt),
    };
  }

  ReportEntry copyWith({
    int? id,
    int? reportId,
    int? categoriaId,
    Value<String?> descricao = const Value.absent(),
    double? valor,
    Value<String?> createdAt = const Value.absent(),
  }) => ReportEntry(
    id: id ?? this.id,
    reportId: reportId ?? this.reportId,
    categoriaId: categoriaId ?? this.categoriaId,
    descricao: descricao.present ? descricao.value : this.descricao,
    valor: valor ?? this.valor,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  ReportEntry copyWithCompanion(ReportEntriesCompanion data) {
    return ReportEntry(
      id: data.id.present ? data.id.value : this.id,
      reportId: data.reportId.present ? data.reportId.value : this.reportId,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      valor: data.valor.present ? data.valor.value : this.valor,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportEntry(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('descricao: $descricao, ')
          ..write('valor: $valor, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, reportId, categoriaId, descricao, valor, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportEntry &&
          other.id == this.id &&
          other.reportId == this.reportId &&
          other.categoriaId == this.categoriaId &&
          other.descricao == this.descricao &&
          other.valor == this.valor &&
          other.createdAt == this.createdAt);
}

class ReportEntriesCompanion extends UpdateCompanion<ReportEntry> {
  final Value<int> id;
  final Value<int> reportId;
  final Value<int> categoriaId;
  final Value<String?> descricao;
  final Value<double> valor;
  final Value<String?> createdAt;
  const ReportEntriesCompanion({
    this.id = const Value.absent(),
    this.reportId = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.descricao = const Value.absent(),
    this.valor = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ReportEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int reportId,
    required int categoriaId,
    this.descricao = const Value.absent(),
    this.valor = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : reportId = Value(reportId),
       categoriaId = Value(categoriaId);
  static Insertable<ReportEntry> custom({
    Expression<int>? id,
    Expression<int>? reportId,
    Expression<int>? categoriaId,
    Expression<String>? descricao,
    Expression<double>? valor,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reportId != null) 'report_id': reportId,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (descricao != null) 'descricao': descricao,
      if (valor != null) 'valor': valor,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ReportEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? reportId,
    Value<int>? categoriaId,
    Value<String?>? descricao,
    Value<double>? valor,
    Value<String?>? createdAt,
  }) {
    return ReportEntriesCompanion(
      id: id ?? this.id,
      reportId: reportId ?? this.reportId,
      categoriaId: categoriaId ?? this.categoriaId,
      descricao: descricao ?? this.descricao,
      valor: valor ?? this.valor,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reportId.present) {
      map['report_id'] = Variable<int>(reportId.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<int>(categoriaId.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportEntriesCompanion(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('descricao: $descricao, ')
          ..write('valor: $valor, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ReportAttachmentsTable extends ReportAttachments
    with TableInfo<$ReportAttachmentsTable, ReportAttachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportAttachmentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _reportIdMeta = const VerificationMeta(
    'reportId',
  );
  @override
  late final GeneratedColumn<int> reportId = GeneratedColumn<int>(
    'report_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _caminhoFicheiroMeta = const VerificationMeta(
    'caminhoFicheiro',
  );
  @override
  late final GeneratedColumn<String> caminhoFicheiro = GeneratedColumn<String>(
    'caminho_ficheiro',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    reportId,
    caminhoFicheiro,
    tipo,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'report_attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportAttachment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('report_id')) {
      context.handle(
        _reportIdMeta,
        reportId.isAcceptableOrUnknown(data['report_id']!, _reportIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reportIdMeta);
    }
    if (data.containsKey('caminho_ficheiro')) {
      context.handle(
        _caminhoFicheiroMeta,
        caminhoFicheiro.isAcceptableOrUnknown(
          data['caminho_ficheiro']!,
          _caminhoFicheiroMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_caminhoFicheiroMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReportAttachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportAttachment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reportId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}report_id'],
      )!,
      caminhoFicheiro: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caminho_ficheiro'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $ReportAttachmentsTable createAlias(String alias) {
    return $ReportAttachmentsTable(attachedDatabase, alias);
  }
}

class ReportAttachment extends DataClass
    implements Insertable<ReportAttachment> {
  final int id;
  final int reportId;
  final String caminhoFicheiro;
  final String? tipo;
  final String? createdAt;
  const ReportAttachment({
    required this.id,
    required this.reportId,
    required this.caminhoFicheiro,
    this.tipo,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['report_id'] = Variable<int>(reportId);
    map['caminho_ficheiro'] = Variable<String>(caminhoFicheiro);
    if (!nullToAbsent || tipo != null) {
      map['tipo'] = Variable<String>(tipo);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    return map;
  }

  ReportAttachmentsCompanion toCompanion(bool nullToAbsent) {
    return ReportAttachmentsCompanion(
      id: Value(id),
      reportId: Value(reportId),
      caminhoFicheiro: Value(caminhoFicheiro),
      tipo: tipo == null && nullToAbsent ? const Value.absent() : Value(tipo),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory ReportAttachment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportAttachment(
      id: serializer.fromJson<int>(json['id']),
      reportId: serializer.fromJson<int>(json['reportId']),
      caminhoFicheiro: serializer.fromJson<String>(json['caminhoFicheiro']),
      tipo: serializer.fromJson<String?>(json['tipo']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reportId': serializer.toJson<int>(reportId),
      'caminhoFicheiro': serializer.toJson<String>(caminhoFicheiro),
      'tipo': serializer.toJson<String?>(tipo),
      'createdAt': serializer.toJson<String?>(createdAt),
    };
  }

  ReportAttachment copyWith({
    int? id,
    int? reportId,
    String? caminhoFicheiro,
    Value<String?> tipo = const Value.absent(),
    Value<String?> createdAt = const Value.absent(),
  }) => ReportAttachment(
    id: id ?? this.id,
    reportId: reportId ?? this.reportId,
    caminhoFicheiro: caminhoFicheiro ?? this.caminhoFicheiro,
    tipo: tipo.present ? tipo.value : this.tipo,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  ReportAttachment copyWithCompanion(ReportAttachmentsCompanion data) {
    return ReportAttachment(
      id: data.id.present ? data.id.value : this.id,
      reportId: data.reportId.present ? data.reportId.value : this.reportId,
      caminhoFicheiro: data.caminhoFicheiro.present
          ? data.caminhoFicheiro.value
          : this.caminhoFicheiro,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportAttachment(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('caminhoFicheiro: $caminhoFicheiro, ')
          ..write('tipo: $tipo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, reportId, caminhoFicheiro, tipo, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportAttachment &&
          other.id == this.id &&
          other.reportId == this.reportId &&
          other.caminhoFicheiro == this.caminhoFicheiro &&
          other.tipo == this.tipo &&
          other.createdAt == this.createdAt);
}

class ReportAttachmentsCompanion extends UpdateCompanion<ReportAttachment> {
  final Value<int> id;
  final Value<int> reportId;
  final Value<String> caminhoFicheiro;
  final Value<String?> tipo;
  final Value<String?> createdAt;
  const ReportAttachmentsCompanion({
    this.id = const Value.absent(),
    this.reportId = const Value.absent(),
    this.caminhoFicheiro = const Value.absent(),
    this.tipo = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ReportAttachmentsCompanion.insert({
    this.id = const Value.absent(),
    required int reportId,
    required String caminhoFicheiro,
    this.tipo = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : reportId = Value(reportId),
       caminhoFicheiro = Value(caminhoFicheiro);
  static Insertable<ReportAttachment> custom({
    Expression<int>? id,
    Expression<int>? reportId,
    Expression<String>? caminhoFicheiro,
    Expression<String>? tipo,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reportId != null) 'report_id': reportId,
      if (caminhoFicheiro != null) 'caminho_ficheiro': caminhoFicheiro,
      if (tipo != null) 'tipo': tipo,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ReportAttachmentsCompanion copyWith({
    Value<int>? id,
    Value<int>? reportId,
    Value<String>? caminhoFicheiro,
    Value<String?>? tipo,
    Value<String?>? createdAt,
  }) {
    return ReportAttachmentsCompanion(
      id: id ?? this.id,
      reportId: reportId ?? this.reportId,
      caminhoFicheiro: caminhoFicheiro ?? this.caminhoFicheiro,
      tipo: tipo ?? this.tipo,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reportId.present) {
      map['report_id'] = Variable<int>(reportId.value);
    }
    if (caminhoFicheiro.present) {
      map['caminho_ficheiro'] = Variable<String>(caminhoFicheiro.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportAttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('caminhoFicheiro: $caminhoFicheiro, ')
          ..write('tipo: $tipo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ReportRemaindersTable extends ReportRemainders
    with TableInfo<$ReportRemaindersTable, ReportRemainder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportRemaindersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _reportIdMeta = const VerificationMeta(
    'reportId',
  );
  @override
  late final GeneratedColumn<int> reportId = GeneratedColumn<int>(
    'report_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _origemReportIdMeta = const VerificationMeta(
    'origemReportId',
  );
  @override
  late final GeneratedColumn<int> origemReportId = GeneratedColumn<int>(
    'origem_report_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    reportId,
    origemReportId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'report_remainders';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportRemainder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('report_id')) {
      context.handle(
        _reportIdMeta,
        reportId.isAcceptableOrUnknown(data['report_id']!, _reportIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reportIdMeta);
    }
    if (data.containsKey('origem_report_id')) {
      context.handle(
        _origemReportIdMeta,
        origemReportId.isAcceptableOrUnknown(
          data['origem_report_id']!,
          _origemReportIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_origemReportIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReportRemainder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportRemainder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reportId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}report_id'],
      )!,
      origemReportId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}origem_report_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $ReportRemaindersTable createAlias(String alias) {
    return $ReportRemaindersTable(attachedDatabase, alias);
  }
}

class ReportRemainder extends DataClass implements Insertable<ReportRemainder> {
  final int id;
  final int reportId;
  final int origemReportId;
  final String? createdAt;
  const ReportRemainder({
    required this.id,
    required this.reportId,
    required this.origemReportId,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['report_id'] = Variable<int>(reportId);
    map['origem_report_id'] = Variable<int>(origemReportId);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    return map;
  }

  ReportRemaindersCompanion toCompanion(bool nullToAbsent) {
    return ReportRemaindersCompanion(
      id: Value(id),
      reportId: Value(reportId),
      origemReportId: Value(origemReportId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory ReportRemainder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportRemainder(
      id: serializer.fromJson<int>(json['id']),
      reportId: serializer.fromJson<int>(json['reportId']),
      origemReportId: serializer.fromJson<int>(json['origemReportId']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reportId': serializer.toJson<int>(reportId),
      'origemReportId': serializer.toJson<int>(origemReportId),
      'createdAt': serializer.toJson<String?>(createdAt),
    };
  }

  ReportRemainder copyWith({
    int? id,
    int? reportId,
    int? origemReportId,
    Value<String?> createdAt = const Value.absent(),
  }) => ReportRemainder(
    id: id ?? this.id,
    reportId: reportId ?? this.reportId,
    origemReportId: origemReportId ?? this.origemReportId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  ReportRemainder copyWithCompanion(ReportRemaindersCompanion data) {
    return ReportRemainder(
      id: data.id.present ? data.id.value : this.id,
      reportId: data.reportId.present ? data.reportId.value : this.reportId,
      origemReportId: data.origemReportId.present
          ? data.origemReportId.value
          : this.origemReportId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportRemainder(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('origemReportId: $origemReportId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, reportId, origemReportId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportRemainder &&
          other.id == this.id &&
          other.reportId == this.reportId &&
          other.origemReportId == this.origemReportId &&
          other.createdAt == this.createdAt);
}

class ReportRemaindersCompanion extends UpdateCompanion<ReportRemainder> {
  final Value<int> id;
  final Value<int> reportId;
  final Value<int> origemReportId;
  final Value<String?> createdAt;
  const ReportRemaindersCompanion({
    this.id = const Value.absent(),
    this.reportId = const Value.absent(),
    this.origemReportId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ReportRemaindersCompanion.insert({
    this.id = const Value.absent(),
    required int reportId,
    required int origemReportId,
    this.createdAt = const Value.absent(),
  }) : reportId = Value(reportId),
       origemReportId = Value(origemReportId);
  static Insertable<ReportRemainder> custom({
    Expression<int>? id,
    Expression<int>? reportId,
    Expression<int>? origemReportId,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reportId != null) 'report_id': reportId,
      if (origemReportId != null) 'origem_report_id': origemReportId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ReportRemaindersCompanion copyWith({
    Value<int>? id,
    Value<int>? reportId,
    Value<int>? origemReportId,
    Value<String?>? createdAt,
  }) {
    return ReportRemaindersCompanion(
      id: id ?? this.id,
      reportId: reportId ?? this.reportId,
      origemReportId: origemReportId ?? this.origemReportId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reportId.present) {
      map['report_id'] = Variable<int>(reportId.value);
    }
    if (origemReportId.present) {
      map['origem_report_id'] = Variable<int>(origemReportId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportRemaindersCompanion(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('origemReportId: $origemReportId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ReportStatusHistoryTable extends ReportStatusHistory
    with TableInfo<$ReportStatusHistoryTable, ReportStatusHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportStatusHistoryTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _reportIdMeta = const VerificationMeta(
    'reportId',
  );
  @override
  late final GeneratedColumn<int> reportId = GeneratedColumn<int>(
    'report_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _utilizadorIdMeta = const VerificationMeta(
    'utilizadorId',
  );
  @override
  late final GeneratedColumn<int> utilizadorId = GeneratedColumn<int>(
    'utilizador_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _comentarioMeta = const VerificationMeta(
    'comentario',
  );
  @override
  late final GeneratedColumn<String> comentario = GeneratedColumn<String>(
    'comentario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    reportId,
    utilizadorId,
    status,
    comentario,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'report_status_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportStatusHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('report_id')) {
      context.handle(
        _reportIdMeta,
        reportId.isAcceptableOrUnknown(data['report_id']!, _reportIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reportIdMeta);
    }
    if (data.containsKey('utilizador_id')) {
      context.handle(
        _utilizadorIdMeta,
        utilizadorId.isAcceptableOrUnknown(
          data['utilizador_id']!,
          _utilizadorIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_utilizadorIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('comentario')) {
      context.handle(
        _comentarioMeta,
        comentario.isAcceptableOrUnknown(data['comentario']!, _comentarioMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReportStatusHistoryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportStatusHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reportId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}report_id'],
      )!,
      utilizadorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}utilizador_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      comentario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comentario'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $ReportStatusHistoryTable createAlias(String alias) {
    return $ReportStatusHistoryTable(attachedDatabase, alias);
  }
}

class ReportStatusHistoryData extends DataClass
    implements Insertable<ReportStatusHistoryData> {
  final int id;
  final int reportId;
  final int utilizadorId;
  final int status;
  final String? comentario;
  final String? createdAt;
  const ReportStatusHistoryData({
    required this.id,
    required this.reportId,
    required this.utilizadorId,
    required this.status,
    this.comentario,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['report_id'] = Variable<int>(reportId);
    map['utilizador_id'] = Variable<int>(utilizadorId);
    map['status'] = Variable<int>(status);
    if (!nullToAbsent || comentario != null) {
      map['comentario'] = Variable<String>(comentario);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    return map;
  }

  ReportStatusHistoryCompanion toCompanion(bool nullToAbsent) {
    return ReportStatusHistoryCompanion(
      id: Value(id),
      reportId: Value(reportId),
      utilizadorId: Value(utilizadorId),
      status: Value(status),
      comentario: comentario == null && nullToAbsent
          ? const Value.absent()
          : Value(comentario),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory ReportStatusHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportStatusHistoryData(
      id: serializer.fromJson<int>(json['id']),
      reportId: serializer.fromJson<int>(json['reportId']),
      utilizadorId: serializer.fromJson<int>(json['utilizadorId']),
      status: serializer.fromJson<int>(json['status']),
      comentario: serializer.fromJson<String?>(json['comentario']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reportId': serializer.toJson<int>(reportId),
      'utilizadorId': serializer.toJson<int>(utilizadorId),
      'status': serializer.toJson<int>(status),
      'comentario': serializer.toJson<String?>(comentario),
      'createdAt': serializer.toJson<String?>(createdAt),
    };
  }

  ReportStatusHistoryData copyWith({
    int? id,
    int? reportId,
    int? utilizadorId,
    int? status,
    Value<String?> comentario = const Value.absent(),
    Value<String?> createdAt = const Value.absent(),
  }) => ReportStatusHistoryData(
    id: id ?? this.id,
    reportId: reportId ?? this.reportId,
    utilizadorId: utilizadorId ?? this.utilizadorId,
    status: status ?? this.status,
    comentario: comentario.present ? comentario.value : this.comentario,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  ReportStatusHistoryData copyWithCompanion(ReportStatusHistoryCompanion data) {
    return ReportStatusHistoryData(
      id: data.id.present ? data.id.value : this.id,
      reportId: data.reportId.present ? data.reportId.value : this.reportId,
      utilizadorId: data.utilizadorId.present
          ? data.utilizadorId.value
          : this.utilizadorId,
      status: data.status.present ? data.status.value : this.status,
      comentario: data.comentario.present
          ? data.comentario.value
          : this.comentario,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportStatusHistoryData(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('utilizadorId: $utilizadorId, ')
          ..write('status: $status, ')
          ..write('comentario: $comentario, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, reportId, utilizadorId, status, comentario, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportStatusHistoryData &&
          other.id == this.id &&
          other.reportId == this.reportId &&
          other.utilizadorId == this.utilizadorId &&
          other.status == this.status &&
          other.comentario == this.comentario &&
          other.createdAt == this.createdAt);
}

class ReportStatusHistoryCompanion
    extends UpdateCompanion<ReportStatusHistoryData> {
  final Value<int> id;
  final Value<int> reportId;
  final Value<int> utilizadorId;
  final Value<int> status;
  final Value<String?> comentario;
  final Value<String?> createdAt;
  const ReportStatusHistoryCompanion({
    this.id = const Value.absent(),
    this.reportId = const Value.absent(),
    this.utilizadorId = const Value.absent(),
    this.status = const Value.absent(),
    this.comentario = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ReportStatusHistoryCompanion.insert({
    this.id = const Value.absent(),
    required int reportId,
    required int utilizadorId,
    required int status,
    this.comentario = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : reportId = Value(reportId),
       utilizadorId = Value(utilizadorId),
       status = Value(status);
  static Insertable<ReportStatusHistoryData> custom({
    Expression<int>? id,
    Expression<int>? reportId,
    Expression<int>? utilizadorId,
    Expression<int>? status,
    Expression<String>? comentario,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reportId != null) 'report_id': reportId,
      if (utilizadorId != null) 'utilizador_id': utilizadorId,
      if (status != null) 'status': status,
      if (comentario != null) 'comentario': comentario,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ReportStatusHistoryCompanion copyWith({
    Value<int>? id,
    Value<int>? reportId,
    Value<int>? utilizadorId,
    Value<int>? status,
    Value<String?>? comentario,
    Value<String?>? createdAt,
  }) {
    return ReportStatusHistoryCompanion(
      id: id ?? this.id,
      reportId: reportId ?? this.reportId,
      utilizadorId: utilizadorId ?? this.utilizadorId,
      status: status ?? this.status,
      comentario: comentario ?? this.comentario,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reportId.present) {
      map['report_id'] = Variable<int>(reportId.value);
    }
    if (utilizadorId.present) {
      map['utilizador_id'] = Variable<int>(utilizadorId.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (comentario.present) {
      map['comentario'] = Variable<String>(comentario.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportStatusHistoryCompanion(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('utilizadorId: $utilizadorId, ')
          ..write('status: $status, ')
          ..write('comentario: $comentario, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ProductVendorsTable extends ProductVendors
    with TableInfo<$ProductVendorsTable, ProductVendor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductVendorsTable(this.attachedDatabase, [this._alias]);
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
  );
  static const VerificationMeta _vendedorIdMeta = const VerificationMeta(
    'vendedorId',
  );
  @override
  late final GeneratedColumn<int> vendedorId = GeneratedColumn<int>(
    'vendedor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, productId, vendedorId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_vendors';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductVendor> instance, {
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
    if (data.containsKey('vendedor_id')) {
      context.handle(
        _vendedorIdMeta,
        vendedorId.isAcceptableOrUnknown(data['vendedor_id']!, _vendedorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vendedorIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductVendor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductVendor(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      vendedorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vendedor_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $ProductVendorsTable createAlias(String alias) {
    return $ProductVendorsTable(attachedDatabase, alias);
  }
}

class ProductVendor extends DataClass implements Insertable<ProductVendor> {
  final int id;
  final int productId;
  final int vendedorId;
  final String? createdAt;
  const ProductVendor({
    required this.id,
    required this.productId,
    required this.vendedorId,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['product_id'] = Variable<int>(productId);
    map['vendedor_id'] = Variable<int>(vendedorId);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    return map;
  }

  ProductVendorsCompanion toCompanion(bool nullToAbsent) {
    return ProductVendorsCompanion(
      id: Value(id),
      productId: Value(productId),
      vendedorId: Value(vendedorId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory ProductVendor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductVendor(
      id: serializer.fromJson<int>(json['id']),
      productId: serializer.fromJson<int>(json['productId']),
      vendedorId: serializer.fromJson<int>(json['vendedorId']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'productId': serializer.toJson<int>(productId),
      'vendedorId': serializer.toJson<int>(vendedorId),
      'createdAt': serializer.toJson<String?>(createdAt),
    };
  }

  ProductVendor copyWith({
    int? id,
    int? productId,
    int? vendedorId,
    Value<String?> createdAt = const Value.absent(),
  }) => ProductVendor(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    vendedorId: vendedorId ?? this.vendedorId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  ProductVendor copyWithCompanion(ProductVendorsCompanion data) {
    return ProductVendor(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      vendedorId: data.vendedorId.present
          ? data.vendedorId.value
          : this.vendedorId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductVendor(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('vendedorId: $vendedorId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, productId, vendedorId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductVendor &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.vendedorId == this.vendedorId &&
          other.createdAt == this.createdAt);
}

class ProductVendorsCompanion extends UpdateCompanion<ProductVendor> {
  final Value<int> id;
  final Value<int> productId;
  final Value<int> vendedorId;
  final Value<String?> createdAt;
  const ProductVendorsCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.vendedorId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ProductVendorsCompanion.insert({
    this.id = const Value.absent(),
    required int productId,
    required int vendedorId,
    this.createdAt = const Value.absent(),
  }) : productId = Value(productId),
       vendedorId = Value(vendedorId);
  static Insertable<ProductVendor> custom({
    Expression<int>? id,
    Expression<int>? productId,
    Expression<int>? vendedorId,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'product_id': productId,
      if (vendedorId != null) 'vendedor_id': vendedorId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ProductVendorsCompanion copyWith({
    Value<int>? id,
    Value<int>? productId,
    Value<int>? vendedorId,
    Value<String?>? createdAt,
  }) {
    return ProductVendorsCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      vendedorId: vendedorId ?? this.vendedorId,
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
    if (vendedorId.present) {
      map['vendedor_id'] = Variable<int>(vendedorId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductVendorsCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('vendedorId: $vendedorId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SolicitationTypesTable extends SolicitationTypes
    with TableInfo<$SolicitationTypesTable, SolicitationType> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SolicitationTypesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ativo" IN (0, 1))',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nome, ativo, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'solicitation_types';
  @override
  VerificationContext validateIntegrity(
    Insertable<SolicitationType> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SolicitationType map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SolicitationType(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      ativo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ativo'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SolicitationTypesTable createAlias(String alias) {
    return $SolicitationTypesTable(attachedDatabase, alias);
  }
}

class SolicitationType extends DataClass
    implements Insertable<SolicitationType> {
  final int id;
  final String nome;
  final bool ativo;
  final DateTime createdAt;
  const SolicitationType({
    required this.id,
    required this.nome,
    required this.ativo,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['ativo'] = Variable<bool>(ativo);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SolicitationTypesCompanion toCompanion(bool nullToAbsent) {
    return SolicitationTypesCompanion(
      id: Value(id),
      nome: Value(nome),
      ativo: Value(ativo),
      createdAt: Value(createdAt),
    );
  }

  factory SolicitationType.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SolicitationType(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      ativo: serializer.fromJson<bool>(json['ativo']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'ativo': serializer.toJson<bool>(ativo),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SolicitationType copyWith({
    int? id,
    String? nome,
    bool? ativo,
    DateTime? createdAt,
  }) => SolicitationType(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    ativo: ativo ?? this.ativo,
    createdAt: createdAt ?? this.createdAt,
  );
  SolicitationType copyWithCompanion(SolicitationTypesCompanion data) {
    return SolicitationType(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SolicitationType(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('ativo: $ativo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, ativo, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SolicitationType &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.ativo == this.ativo &&
          other.createdAt == this.createdAt);
}

class SolicitationTypesCompanion extends UpdateCompanion<SolicitationType> {
  final Value<int> id;
  final Value<String> nome;
  final Value<bool> ativo;
  final Value<DateTime> createdAt;
  const SolicitationTypesCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.ativo = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SolicitationTypesCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    this.ativo = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : nome = Value(nome);
  static Insertable<SolicitationType> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<bool>? ativo,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (ativo != null) 'ativo': ativo,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SolicitationTypesCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<bool>? ativo,
    Value<DateTime>? createdAt,
  }) {
    return SolicitationTypesCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      ativo: ativo ?? this.ativo,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SolicitationTypesCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('ativo: $ativo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SolicitationSubtypesTable extends SolicitationSubtypes
    with TableInfo<$SolicitationSubtypesTable, SolicitationSubtype> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SolicitationSubtypesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeIdMeta = const VerificationMeta('typeId');
  @override
  late final GeneratedColumn<int> typeId = GeneratedColumn<int>(
    'type_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES solicitation_types (id)',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ativo" IN (0, 1))',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, typeId, nome, ativo, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'solicitation_subtypes';
  @override
  VerificationContext validateIntegrity(
    Insertable<SolicitationSubtype> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type_id')) {
      context.handle(
        _typeIdMeta,
        typeId.isAcceptableOrUnknown(data['type_id']!, _typeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_typeIdMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SolicitationSubtype map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SolicitationSubtype(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      typeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}type_id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      ativo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ativo'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SolicitationSubtypesTable createAlias(String alias) {
    return $SolicitationSubtypesTable(attachedDatabase, alias);
  }
}

class SolicitationSubtype extends DataClass
    implements Insertable<SolicitationSubtype> {
  final int id;
  final int typeId;
  final String nome;
  final bool ativo;
  final DateTime createdAt;
  const SolicitationSubtype({
    required this.id,
    required this.typeId,
    required this.nome,
    required this.ativo,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type_id'] = Variable<int>(typeId);
    map['nome'] = Variable<String>(nome);
    map['ativo'] = Variable<bool>(ativo);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SolicitationSubtypesCompanion toCompanion(bool nullToAbsent) {
    return SolicitationSubtypesCompanion(
      id: Value(id),
      typeId: Value(typeId),
      nome: Value(nome),
      ativo: Value(ativo),
      createdAt: Value(createdAt),
    );
  }

  factory SolicitationSubtype.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SolicitationSubtype(
      id: serializer.fromJson<int>(json['id']),
      typeId: serializer.fromJson<int>(json['typeId']),
      nome: serializer.fromJson<String>(json['nome']),
      ativo: serializer.fromJson<bool>(json['ativo']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'typeId': serializer.toJson<int>(typeId),
      'nome': serializer.toJson<String>(nome),
      'ativo': serializer.toJson<bool>(ativo),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SolicitationSubtype copyWith({
    int? id,
    int? typeId,
    String? nome,
    bool? ativo,
    DateTime? createdAt,
  }) => SolicitationSubtype(
    id: id ?? this.id,
    typeId: typeId ?? this.typeId,
    nome: nome ?? this.nome,
    ativo: ativo ?? this.ativo,
    createdAt: createdAt ?? this.createdAt,
  );
  SolicitationSubtype copyWithCompanion(SolicitationSubtypesCompanion data) {
    return SolicitationSubtype(
      id: data.id.present ? data.id.value : this.id,
      typeId: data.typeId.present ? data.typeId.value : this.typeId,
      nome: data.nome.present ? data.nome.value : this.nome,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SolicitationSubtype(')
          ..write('id: $id, ')
          ..write('typeId: $typeId, ')
          ..write('nome: $nome, ')
          ..write('ativo: $ativo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, typeId, nome, ativo, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SolicitationSubtype &&
          other.id == this.id &&
          other.typeId == this.typeId &&
          other.nome == this.nome &&
          other.ativo == this.ativo &&
          other.createdAt == this.createdAt);
}

class SolicitationSubtypesCompanion
    extends UpdateCompanion<SolicitationSubtype> {
  final Value<int> id;
  final Value<int> typeId;
  final Value<String> nome;
  final Value<bool> ativo;
  final Value<DateTime> createdAt;
  const SolicitationSubtypesCompanion({
    this.id = const Value.absent(),
    this.typeId = const Value.absent(),
    this.nome = const Value.absent(),
    this.ativo = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SolicitationSubtypesCompanion.insert({
    this.id = const Value.absent(),
    required int typeId,
    required String nome,
    this.ativo = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : typeId = Value(typeId),
       nome = Value(nome);
  static Insertable<SolicitationSubtype> custom({
    Expression<int>? id,
    Expression<int>? typeId,
    Expression<String>? nome,
    Expression<bool>? ativo,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (typeId != null) 'type_id': typeId,
      if (nome != null) 'nome': nome,
      if (ativo != null) 'ativo': ativo,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SolicitationSubtypesCompanion copyWith({
    Value<int>? id,
    Value<int>? typeId,
    Value<String>? nome,
    Value<bool>? ativo,
    Value<DateTime>? createdAt,
  }) {
    return SolicitationSubtypesCompanion(
      id: id ?? this.id,
      typeId: typeId ?? this.typeId,
      nome: nome ?? this.nome,
      ativo: ativo ?? this.ativo,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (typeId.present) {
      map['type_id'] = Variable<int>(typeId.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SolicitationSubtypesCompanion(')
          ..write('id: $id, ')
          ..write('typeId: $typeId, ')
          ..write('nome: $nome, ')
          ..write('ativo: $ativo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SolicitationPermissionsTable extends SolicitationPermissions
    with TableInfo<$SolicitationPermissionsTable, SolicitationPermission> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SolicitationPermissionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _vendedorIdMeta = const VerificationMeta(
    'vendedorId',
  );
  @override
  late final GeneratedColumn<int> vendedorId = GeneratedColumn<int>(
    'vendedor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _subtypeIdMeta = const VerificationMeta(
    'subtypeId',
  );
  @override
  late final GeneratedColumn<int> subtypeId = GeneratedColumn<int>(
    'subtype_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES solicitation_subtypes (id)',
    ),
  );
  static const VerificationMeta _permitidoMeta = const VerificationMeta(
    'permitido',
  );
  @override
  late final GeneratedColumn<bool> permitido = GeneratedColumn<bool>(
    'permitido',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("permitido" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [id, vendedorId, subtypeId, permitido];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'solicitation_permissions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SolicitationPermission> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vendedor_id')) {
      context.handle(
        _vendedorIdMeta,
        vendedorId.isAcceptableOrUnknown(data['vendedor_id']!, _vendedorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vendedorIdMeta);
    }
    if (data.containsKey('subtype_id')) {
      context.handle(
        _subtypeIdMeta,
        subtypeId.isAcceptableOrUnknown(data['subtype_id']!, _subtypeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subtypeIdMeta);
    }
    if (data.containsKey('permitido')) {
      context.handle(
        _permitidoMeta,
        permitido.isAcceptableOrUnknown(data['permitido']!, _permitidoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SolicitationPermission map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SolicitationPermission(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      vendedorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vendedor_id'],
      )!,
      subtypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtype_id'],
      )!,
      permitido: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}permitido'],
      )!,
    );
  }

  @override
  $SolicitationPermissionsTable createAlias(String alias) {
    return $SolicitationPermissionsTable(attachedDatabase, alias);
  }
}

class SolicitationPermission extends DataClass
    implements Insertable<SolicitationPermission> {
  final int id;
  final int vendedorId;
  final int subtypeId;
  final bool permitido;
  const SolicitationPermission({
    required this.id,
    required this.vendedorId,
    required this.subtypeId,
    required this.permitido,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vendedor_id'] = Variable<int>(vendedorId);
    map['subtype_id'] = Variable<int>(subtypeId);
    map['permitido'] = Variable<bool>(permitido);
    return map;
  }

  SolicitationPermissionsCompanion toCompanion(bool nullToAbsent) {
    return SolicitationPermissionsCompanion(
      id: Value(id),
      vendedorId: Value(vendedorId),
      subtypeId: Value(subtypeId),
      permitido: Value(permitido),
    );
  }

  factory SolicitationPermission.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SolicitationPermission(
      id: serializer.fromJson<int>(json['id']),
      vendedorId: serializer.fromJson<int>(json['vendedorId']),
      subtypeId: serializer.fromJson<int>(json['subtypeId']),
      permitido: serializer.fromJson<bool>(json['permitido']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vendedorId': serializer.toJson<int>(vendedorId),
      'subtypeId': serializer.toJson<int>(subtypeId),
      'permitido': serializer.toJson<bool>(permitido),
    };
  }

  SolicitationPermission copyWith({
    int? id,
    int? vendedorId,
    int? subtypeId,
    bool? permitido,
  }) => SolicitationPermission(
    id: id ?? this.id,
    vendedorId: vendedorId ?? this.vendedorId,
    subtypeId: subtypeId ?? this.subtypeId,
    permitido: permitido ?? this.permitido,
  );
  SolicitationPermission copyWithCompanion(
    SolicitationPermissionsCompanion data,
  ) {
    return SolicitationPermission(
      id: data.id.present ? data.id.value : this.id,
      vendedorId: data.vendedorId.present
          ? data.vendedorId.value
          : this.vendedorId,
      subtypeId: data.subtypeId.present ? data.subtypeId.value : this.subtypeId,
      permitido: data.permitido.present ? data.permitido.value : this.permitido,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SolicitationPermission(')
          ..write('id: $id, ')
          ..write('vendedorId: $vendedorId, ')
          ..write('subtypeId: $subtypeId, ')
          ..write('permitido: $permitido')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vendedorId, subtypeId, permitido);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SolicitationPermission &&
          other.id == this.id &&
          other.vendedorId == this.vendedorId &&
          other.subtypeId == this.subtypeId &&
          other.permitido == this.permitido);
}

class SolicitationPermissionsCompanion
    extends UpdateCompanion<SolicitationPermission> {
  final Value<int> id;
  final Value<int> vendedorId;
  final Value<int> subtypeId;
  final Value<bool> permitido;
  const SolicitationPermissionsCompanion({
    this.id = const Value.absent(),
    this.vendedorId = const Value.absent(),
    this.subtypeId = const Value.absent(),
    this.permitido = const Value.absent(),
  });
  SolicitationPermissionsCompanion.insert({
    this.id = const Value.absent(),
    required int vendedorId,
    required int subtypeId,
    this.permitido = const Value.absent(),
  }) : vendedorId = Value(vendedorId),
       subtypeId = Value(subtypeId);
  static Insertable<SolicitationPermission> custom({
    Expression<int>? id,
    Expression<int>? vendedorId,
    Expression<int>? subtypeId,
    Expression<bool>? permitido,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vendedorId != null) 'vendedor_id': vendedorId,
      if (subtypeId != null) 'subtype_id': subtypeId,
      if (permitido != null) 'permitido': permitido,
    });
  }

  SolicitationPermissionsCompanion copyWith({
    Value<int>? id,
    Value<int>? vendedorId,
    Value<int>? subtypeId,
    Value<bool>? permitido,
  }) {
    return SolicitationPermissionsCompanion(
      id: id ?? this.id,
      vendedorId: vendedorId ?? this.vendedorId,
      subtypeId: subtypeId ?? this.subtypeId,
      permitido: permitido ?? this.permitido,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vendedorId.present) {
      map['vendedor_id'] = Variable<int>(vendedorId.value);
    }
    if (subtypeId.present) {
      map['subtype_id'] = Variable<int>(subtypeId.value);
    }
    if (permitido.present) {
      map['permitido'] = Variable<bool>(permitido.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SolicitationPermissionsCompanion(')
          ..write('id: $id, ')
          ..write('vendedorId: $vendedorId, ')
          ..write('subtypeId: $subtypeId, ')
          ..write('permitido: $permitido')
          ..write(')'))
        .toString();
  }
}

class $SolicitationsTable extends Solicitations
    with TableInfo<$SolicitationsTable, Solicitation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SolicitationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _vendedorIdMeta = const VerificationMeta(
    'vendedorId',
  );
  @override
  late final GeneratedColumn<int> vendedorId = GeneratedColumn<int>(
    'vendedor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _typeIdMeta = const VerificationMeta('typeId');
  @override
  late final GeneratedColumn<int> typeId = GeneratedColumn<int>(
    'type_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES solicitation_types (id)',
    ),
  );
  static const VerificationMeta _subtypeIdMeta = const VerificationMeta(
    'subtypeId',
  );
  @override
  late final GeneratedColumn<int> subtypeId = GeneratedColumn<int>(
    'subtype_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES solicitation_subtypes (id)',
    ),
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _observacaoMeta = const VerificationMeta(
    'observacao',
  );
  @override
  late final GeneratedColumn<String> observacao = GeneratedColumn<String>(
    'observacao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _notaAdminMeta = const VerificationMeta(
    'notaAdmin',
  );
  @override
  late final GeneratedColumn<String> notaAdmin = GeneratedColumn<String>(
    'nota_admin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _adminIdMeta = const VerificationMeta(
    'adminId',
  );
  @override
  late final GeneratedColumn<int> adminId = GeneratedColumn<int>(
    'admin_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _approvedAtMeta = const VerificationMeta(
    'approvedAt',
  );
  @override
  late final GeneratedColumn<DateTime> approvedAt = GeneratedColumn<DateTime>(
    'approved_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rejectedAtMeta = const VerificationMeta(
    'rejectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> rejectedAt = GeneratedColumn<DateTime>(
    'rejected_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vendedorId,
    typeId,
    subtypeId,
    valor,
    observacao,
    status,
    notaAdmin,
    adminId,
    createdAt,
    updatedAt,
    approvedAt,
    rejectedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'solicitations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Solicitation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vendedor_id')) {
      context.handle(
        _vendedorIdMeta,
        vendedorId.isAcceptableOrUnknown(data['vendedor_id']!, _vendedorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vendedorIdMeta);
    }
    if (data.containsKey('type_id')) {
      context.handle(
        _typeIdMeta,
        typeId.isAcceptableOrUnknown(data['type_id']!, _typeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_typeIdMeta);
    }
    if (data.containsKey('subtype_id')) {
      context.handle(
        _subtypeIdMeta,
        subtypeId.isAcceptableOrUnknown(data['subtype_id']!, _subtypeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subtypeIdMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    if (data.containsKey('observacao')) {
      context.handle(
        _observacaoMeta,
        observacao.isAcceptableOrUnknown(data['observacao']!, _observacaoMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('nota_admin')) {
      context.handle(
        _notaAdminMeta,
        notaAdmin.isAcceptableOrUnknown(data['nota_admin']!, _notaAdminMeta),
      );
    }
    if (data.containsKey('admin_id')) {
      context.handle(
        _adminIdMeta,
        adminId.isAcceptableOrUnknown(data['admin_id']!, _adminIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('approved_at')) {
      context.handle(
        _approvedAtMeta,
        approvedAt.isAcceptableOrUnknown(data['approved_at']!, _approvedAtMeta),
      );
    }
    if (data.containsKey('rejected_at')) {
      context.handle(
        _rejectedAtMeta,
        rejectedAt.isAcceptableOrUnknown(data['rejected_at']!, _rejectedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Solicitation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Solicitation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      vendedorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vendedor_id'],
      )!,
      typeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}type_id'],
      )!,
      subtypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtype_id'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor'],
      )!,
      observacao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacao'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      notaAdmin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nota_admin'],
      ),
      adminId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}admin_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      approvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}approved_at'],
      ),
      rejectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}rejected_at'],
      ),
    );
  }

  @override
  $SolicitationsTable createAlias(String alias) {
    return $SolicitationsTable(attachedDatabase, alias);
  }
}

class Solicitation extends DataClass implements Insertable<Solicitation> {
  final int id;
  final int vendedorId;
  final int typeId;
  final int subtypeId;
  final double valor;
  final String? observacao;

  /// 1 = Pendente
  /// 2 = Aprovado
  /// 3 = Rejeitado
  final int status;

  /// Comentário do gestor/admin
  final String? notaAdmin;

  /// Admin que aprovou/rejeitou
  final int? adminId;

  /// Data de criação
  final DateTime createdAt;

  /// Última atualização
  final DateTime? updatedAt;

  /// Quando foi aprovado
  final DateTime? approvedAt;

  /// Quando foi rejeitado
  final DateTime? rejectedAt;
  const Solicitation({
    required this.id,
    required this.vendedorId,
    required this.typeId,
    required this.subtypeId,
    required this.valor,
    this.observacao,
    required this.status,
    this.notaAdmin,
    this.adminId,
    required this.createdAt,
    this.updatedAt,
    this.approvedAt,
    this.rejectedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vendedor_id'] = Variable<int>(vendedorId);
    map['type_id'] = Variable<int>(typeId);
    map['subtype_id'] = Variable<int>(subtypeId);
    map['valor'] = Variable<double>(valor);
    if (!nullToAbsent || observacao != null) {
      map['observacao'] = Variable<String>(observacao);
    }
    map['status'] = Variable<int>(status);
    if (!nullToAbsent || notaAdmin != null) {
      map['nota_admin'] = Variable<String>(notaAdmin);
    }
    if (!nullToAbsent || adminId != null) {
      map['admin_id'] = Variable<int>(adminId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || approvedAt != null) {
      map['approved_at'] = Variable<DateTime>(approvedAt);
    }
    if (!nullToAbsent || rejectedAt != null) {
      map['rejected_at'] = Variable<DateTime>(rejectedAt);
    }
    return map;
  }

  SolicitationsCompanion toCompanion(bool nullToAbsent) {
    return SolicitationsCompanion(
      id: Value(id),
      vendedorId: Value(vendedorId),
      typeId: Value(typeId),
      subtypeId: Value(subtypeId),
      valor: Value(valor),
      observacao: observacao == null && nullToAbsent
          ? const Value.absent()
          : Value(observacao),
      status: Value(status),
      notaAdmin: notaAdmin == null && nullToAbsent
          ? const Value.absent()
          : Value(notaAdmin),
      adminId: adminId == null && nullToAbsent
          ? const Value.absent()
          : Value(adminId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      approvedAt: approvedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(approvedAt),
      rejectedAt: rejectedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(rejectedAt),
    );
  }

  factory Solicitation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Solicitation(
      id: serializer.fromJson<int>(json['id']),
      vendedorId: serializer.fromJson<int>(json['vendedorId']),
      typeId: serializer.fromJson<int>(json['typeId']),
      subtypeId: serializer.fromJson<int>(json['subtypeId']),
      valor: serializer.fromJson<double>(json['valor']),
      observacao: serializer.fromJson<String?>(json['observacao']),
      status: serializer.fromJson<int>(json['status']),
      notaAdmin: serializer.fromJson<String?>(json['notaAdmin']),
      adminId: serializer.fromJson<int?>(json['adminId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      approvedAt: serializer.fromJson<DateTime?>(json['approvedAt']),
      rejectedAt: serializer.fromJson<DateTime?>(json['rejectedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vendedorId': serializer.toJson<int>(vendedorId),
      'typeId': serializer.toJson<int>(typeId),
      'subtypeId': serializer.toJson<int>(subtypeId),
      'valor': serializer.toJson<double>(valor),
      'observacao': serializer.toJson<String?>(observacao),
      'status': serializer.toJson<int>(status),
      'notaAdmin': serializer.toJson<String?>(notaAdmin),
      'adminId': serializer.toJson<int?>(adminId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'approvedAt': serializer.toJson<DateTime?>(approvedAt),
      'rejectedAt': serializer.toJson<DateTime?>(rejectedAt),
    };
  }

  Solicitation copyWith({
    int? id,
    int? vendedorId,
    int? typeId,
    int? subtypeId,
    double? valor,
    Value<String?> observacao = const Value.absent(),
    int? status,
    Value<String?> notaAdmin = const Value.absent(),
    Value<int?> adminId = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> approvedAt = const Value.absent(),
    Value<DateTime?> rejectedAt = const Value.absent(),
  }) => Solicitation(
    id: id ?? this.id,
    vendedorId: vendedorId ?? this.vendedorId,
    typeId: typeId ?? this.typeId,
    subtypeId: subtypeId ?? this.subtypeId,
    valor: valor ?? this.valor,
    observacao: observacao.present ? observacao.value : this.observacao,
    status: status ?? this.status,
    notaAdmin: notaAdmin.present ? notaAdmin.value : this.notaAdmin,
    adminId: adminId.present ? adminId.value : this.adminId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    approvedAt: approvedAt.present ? approvedAt.value : this.approvedAt,
    rejectedAt: rejectedAt.present ? rejectedAt.value : this.rejectedAt,
  );
  Solicitation copyWithCompanion(SolicitationsCompanion data) {
    return Solicitation(
      id: data.id.present ? data.id.value : this.id,
      vendedorId: data.vendedorId.present
          ? data.vendedorId.value
          : this.vendedorId,
      typeId: data.typeId.present ? data.typeId.value : this.typeId,
      subtypeId: data.subtypeId.present ? data.subtypeId.value : this.subtypeId,
      valor: data.valor.present ? data.valor.value : this.valor,
      observacao: data.observacao.present
          ? data.observacao.value
          : this.observacao,
      status: data.status.present ? data.status.value : this.status,
      notaAdmin: data.notaAdmin.present ? data.notaAdmin.value : this.notaAdmin,
      adminId: data.adminId.present ? data.adminId.value : this.adminId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      approvedAt: data.approvedAt.present
          ? data.approvedAt.value
          : this.approvedAt,
      rejectedAt: data.rejectedAt.present
          ? data.rejectedAt.value
          : this.rejectedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Solicitation(')
          ..write('id: $id, ')
          ..write('vendedorId: $vendedorId, ')
          ..write('typeId: $typeId, ')
          ..write('subtypeId: $subtypeId, ')
          ..write('valor: $valor, ')
          ..write('observacao: $observacao, ')
          ..write('status: $status, ')
          ..write('notaAdmin: $notaAdmin, ')
          ..write('adminId: $adminId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('approvedAt: $approvedAt, ')
          ..write('rejectedAt: $rejectedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vendedorId,
    typeId,
    subtypeId,
    valor,
    observacao,
    status,
    notaAdmin,
    adminId,
    createdAt,
    updatedAt,
    approvedAt,
    rejectedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Solicitation &&
          other.id == this.id &&
          other.vendedorId == this.vendedorId &&
          other.typeId == this.typeId &&
          other.subtypeId == this.subtypeId &&
          other.valor == this.valor &&
          other.observacao == this.observacao &&
          other.status == this.status &&
          other.notaAdmin == this.notaAdmin &&
          other.adminId == this.adminId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.approvedAt == this.approvedAt &&
          other.rejectedAt == this.rejectedAt);
}

class SolicitationsCompanion extends UpdateCompanion<Solicitation> {
  final Value<int> id;
  final Value<int> vendedorId;
  final Value<int> typeId;
  final Value<int> subtypeId;
  final Value<double> valor;
  final Value<String?> observacao;
  final Value<int> status;
  final Value<String?> notaAdmin;
  final Value<int?> adminId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> approvedAt;
  final Value<DateTime?> rejectedAt;
  const SolicitationsCompanion({
    this.id = const Value.absent(),
    this.vendedorId = const Value.absent(),
    this.typeId = const Value.absent(),
    this.subtypeId = const Value.absent(),
    this.valor = const Value.absent(),
    this.observacao = const Value.absent(),
    this.status = const Value.absent(),
    this.notaAdmin = const Value.absent(),
    this.adminId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.approvedAt = const Value.absent(),
    this.rejectedAt = const Value.absent(),
  });
  SolicitationsCompanion.insert({
    this.id = const Value.absent(),
    required int vendedorId,
    required int typeId,
    required int subtypeId,
    required double valor,
    this.observacao = const Value.absent(),
    this.status = const Value.absent(),
    this.notaAdmin = const Value.absent(),
    this.adminId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.approvedAt = const Value.absent(),
    this.rejectedAt = const Value.absent(),
  }) : vendedorId = Value(vendedorId),
       typeId = Value(typeId),
       subtypeId = Value(subtypeId),
       valor = Value(valor);
  static Insertable<Solicitation> custom({
    Expression<int>? id,
    Expression<int>? vendedorId,
    Expression<int>? typeId,
    Expression<int>? subtypeId,
    Expression<double>? valor,
    Expression<String>? observacao,
    Expression<int>? status,
    Expression<String>? notaAdmin,
    Expression<int>? adminId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? approvedAt,
    Expression<DateTime>? rejectedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vendedorId != null) 'vendedor_id': vendedorId,
      if (typeId != null) 'type_id': typeId,
      if (subtypeId != null) 'subtype_id': subtypeId,
      if (valor != null) 'valor': valor,
      if (observacao != null) 'observacao': observacao,
      if (status != null) 'status': status,
      if (notaAdmin != null) 'nota_admin': notaAdmin,
      if (adminId != null) 'admin_id': adminId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (approvedAt != null) 'approved_at': approvedAt,
      if (rejectedAt != null) 'rejected_at': rejectedAt,
    });
  }

  SolicitationsCompanion copyWith({
    Value<int>? id,
    Value<int>? vendedorId,
    Value<int>? typeId,
    Value<int>? subtypeId,
    Value<double>? valor,
    Value<String?>? observacao,
    Value<int>? status,
    Value<String?>? notaAdmin,
    Value<int?>? adminId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? approvedAt,
    Value<DateTime?>? rejectedAt,
  }) {
    return SolicitationsCompanion(
      id: id ?? this.id,
      vendedorId: vendedorId ?? this.vendedorId,
      typeId: typeId ?? this.typeId,
      subtypeId: subtypeId ?? this.subtypeId,
      valor: valor ?? this.valor,
      observacao: observacao ?? this.observacao,
      status: status ?? this.status,
      notaAdmin: notaAdmin ?? this.notaAdmin,
      adminId: adminId ?? this.adminId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      approvedAt: approvedAt ?? this.approvedAt,
      rejectedAt: rejectedAt ?? this.rejectedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vendedorId.present) {
      map['vendedor_id'] = Variable<int>(vendedorId.value);
    }
    if (typeId.present) {
      map['type_id'] = Variable<int>(typeId.value);
    }
    if (subtypeId.present) {
      map['subtype_id'] = Variable<int>(subtypeId.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (observacao.present) {
      map['observacao'] = Variable<String>(observacao.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (notaAdmin.present) {
      map['nota_admin'] = Variable<String>(notaAdmin.value);
    }
    if (adminId.present) {
      map['admin_id'] = Variable<int>(adminId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (approvedAt.present) {
      map['approved_at'] = Variable<DateTime>(approvedAt.value);
    }
    if (rejectedAt.present) {
      map['rejected_at'] = Variable<DateTime>(rejectedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SolicitationsCompanion(')
          ..write('id: $id, ')
          ..write('vendedorId: $vendedorId, ')
          ..write('typeId: $typeId, ')
          ..write('subtypeId: $subtypeId, ')
          ..write('valor: $valor, ')
          ..write('observacao: $observacao, ')
          ..write('status: $status, ')
          ..write('notaAdmin: $notaAdmin, ')
          ..write('adminId: $adminId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('approvedAt: $approvedAt, ')
          ..write('rejectedAt: $rejectedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $ReportsTable reports = $ReportsTable(this);
  late final $ReportProductsTable reportProducts = $ReportProductsTable(this);
  late final $ReportCategoriesTable reportCategories = $ReportCategoriesTable(
    this,
  );
  late final $ReportEntriesTable reportEntries = $ReportEntriesTable(this);
  late final $ReportAttachmentsTable reportAttachments =
      $ReportAttachmentsTable(this);
  late final $ReportRemaindersTable reportRemainders = $ReportRemaindersTable(
    this,
  );
  late final $ReportStatusHistoryTable reportStatusHistory =
      $ReportStatusHistoryTable(this);
  late final $ProductVendorsTable productVendors = $ProductVendorsTable(this);
  late final $SolicitationTypesTable solicitationTypes =
      $SolicitationTypesTable(this);
  late final $SolicitationSubtypesTable solicitationSubtypes =
      $SolicitationSubtypesTable(this);
  late final $SolicitationPermissionsTable solicitationPermissions =
      $SolicitationPermissionsTable(this);
  late final $SolicitationsTable solicitations = $SolicitationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    users,
    products,
    reports,
    reportProducts,
    reportCategories,
    reportEntries,
    reportAttachments,
    reportRemainders,
    reportStatusHistory,
    productVendors,
    solicitationTypes,
    solicitationSubtypes,
    solicitationPermissions,
    solicitations,
  ];
}

typedef $$UsersTableCreateCompanionBuilder =
    UsersCompanion Function({
      Value<int> id,
      required String nome,
      Value<String?> telefone,
      required String email,
      Value<String?> password,
      Value<String> tipo,
      Value<int?> gestorId,
      Value<int> ativo,
      Value<String?> createdAt,
      Value<int> syncStatus,
      Value<int?> serverId,
      Value<String?> updatedAt,
    });
typedef $$UsersTableUpdateCompanionBuilder =
    UsersCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<String?> telefone,
      Value<String> email,
      Value<String?> password,
      Value<String> tipo,
      Value<int?> gestorId,
      Value<int> ativo,
      Value<String?> createdAt,
      Value<int> syncStatus,
      Value<int?> serverId,
      Value<String?> updatedAt,
    });

final class $$UsersTableReferences
    extends BaseReferences<_$AppDatabase, $UsersTable, User> {
  $$UsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $SolicitationPermissionsTable,
    List<SolicitationPermission>
  >
  _solicitationPermissionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.solicitationPermissions,
        aliasName: $_aliasNameGenerator(
          db.users.id,
          db.solicitationPermissions.vendedorId,
        ),
      );

  $$SolicitationPermissionsTableProcessedTableManager
  get solicitationPermissionsRefs {
    final manager = $$SolicitationPermissionsTableTableManager(
      $_db,
      $_db.solicitationPermissions,
    ).filter((f) => f.vendedorId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _solicitationPermissionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SolicitationsTable, List<Solicitation>>
  _solicitationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.solicitations,
    aliasName: $_aliasNameGenerator(db.users.id, db.solicitations.vendedorId),
  );

  $$SolicitationsTableProcessedTableManager get solicitationsRefs {
    final manager = $$SolicitationsTableTableManager(
      $_db,
      $_db.solicitations,
    ).filter((f) => f.vendedorId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_solicitationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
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
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gestorId => $composableBuilder(
    column: $table.gestorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> solicitationPermissionsRefs(
    Expression<bool> Function($$SolicitationPermissionsTableFilterComposer f) f,
  ) {
    final $$SolicitationPermissionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.solicitationPermissions,
          getReferencedColumn: (t) => t.vendedorId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationPermissionsTableFilterComposer(
                $db: $db,
                $table: $db.solicitationPermissions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> solicitationsRefs(
    Expression<bool> Function($$SolicitationsTableFilterComposer f) f,
  ) {
    final $$SolicitationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.solicitations,
      getReferencedColumn: (t) => t.vendedorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationsTableFilterComposer(
            $db: $db,
            $table: $db.solicitations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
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
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gestorId => $composableBuilder(
    column: $table.gestorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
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
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<int> get gestorId =>
      $composableBuilder(column: $table.gestorId, builder: (column) => column);

  GeneratedColumn<int> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> solicitationPermissionsRefs<T extends Object>(
    Expression<T> Function($$SolicitationPermissionsTableAnnotationComposer a)
    f,
  ) {
    final $$SolicitationPermissionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.solicitationPermissions,
          getReferencedColumn: (t) => t.vendedorId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationPermissionsTableAnnotationComposer(
                $db: $db,
                $table: $db.solicitationPermissions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> solicitationsRefs<T extends Object>(
    Expression<T> Function($$SolicitationsTableAnnotationComposer a) f,
  ) {
    final $$SolicitationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.solicitations,
      getReferencedColumn: (t) => t.vendedorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationsTableAnnotationComposer(
            $db: $db,
            $table: $db.solicitations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsersTableTableManager
    extends
        RootTableManager<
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
          PrefetchHooks Function({
            bool solicitationPermissionsRefs,
            bool solicitationsRefs,
          })
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String?> telefone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String?> password = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<int?> gestorId = const Value.absent(),
                Value<int> ativo = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                nome: nome,
                telefone: telefone,
                email: email,
                password: password,
                tipo: tipo,
                gestorId: gestorId,
                ativo: ativo,
                createdAt: createdAt,
                syncStatus: syncStatus,
                serverId: serverId,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                Value<String?> telefone = const Value.absent(),
                required String email,
                Value<String?> password = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<int?> gestorId = const Value.absent(),
                Value<int> ativo = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                nome: nome,
                telefone: telefone,
                email: email,
                password: password,
                tipo: tipo,
                gestorId: gestorId,
                ativo: ativo,
                createdAt: createdAt,
                syncStatus: syncStatus,
                serverId: serverId,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$UsersTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                solicitationPermissionsRefs = false,
                solicitationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (solicitationPermissionsRefs) db.solicitationPermissions,
                    if (solicitationsRefs) db.solicitations,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (solicitationPermissionsRefs)
                        await $_getPrefetchedData<
                          User,
                          $UsersTable,
                          SolicitationPermission
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._solicitationPermissionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).solicitationPermissionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vendedorId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (solicitationsRefs)
                        await $_getPrefetchedData<
                          User,
                          $UsersTable,
                          Solicitation
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._solicitationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).solicitationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vendedorId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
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
      PrefetchHooks Function({
        bool solicitationPermissionsRefs,
        bool solicitationsRefs,
      })
    >;
typedef $$ProductsTableCreateCompanionBuilder =
    ProductsCompanion Function({
      Value<int> id,
      required String nome,
      required String tipo,
      required double precoVenda,
      required int gestorId,
      Value<int> ativo,
      Value<int> syncStatus,
      Value<int?> serverId,
      Value<String?> createdAt,
      Value<String?> updatedAt,
    });
typedef $$ProductsTableUpdateCompanionBuilder =
    ProductsCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<String> tipo,
      Value<double> precoVenda,
      Value<int> gestorId,
      Value<int> ativo,
      Value<int> syncStatus,
      Value<int?> serverId,
      Value<String?> createdAt,
      Value<String?> updatedAt,
    });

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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precoVenda => $composableBuilder(
    column: $table.precoVenda,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gestorId => $composableBuilder(
    column: $table.gestorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precoVenda => $composableBuilder(
    column: $table.precoVenda,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gestorId => $composableBuilder(
    column: $table.gestorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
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

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<double> get precoVenda => $composableBuilder(
    column: $table.precoVenda,
    builder: (column) => column,
  );

  GeneratedColumn<int> get gestorId =>
      $composableBuilder(column: $table.gestorId, builder: (column) => column);

  GeneratedColumn<int> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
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
          (Product, BaseReferences<_$AppDatabase, $ProductsTable, Product>),
          Product,
          PrefetchHooks Function()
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
                Value<String> nome = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<double> precoVenda = const Value.absent(),
                Value<int> gestorId = const Value.absent(),
                Value<int> ativo = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                nome: nome,
                tipo: tipo,
                precoVenda: precoVenda,
                gestorId: gestorId,
                ativo: ativo,
                syncStatus: syncStatus,
                serverId: serverId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                required String tipo,
                required double precoVenda,
                required int gestorId,
                Value<int> ativo = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => ProductsCompanion.insert(
                id: id,
                nome: nome,
                tipo: tipo,
                precoVenda: precoVenda,
                gestorId: gestorId,
                ativo: ativo,
                syncStatus: syncStatus,
                serverId: serverId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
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
      (Product, BaseReferences<_$AppDatabase, $ProductsTable, Product>),
      Product,
      PrefetchHooks Function()
    >;
typedef $$ReportsTableCreateCompanionBuilder =
    ReportsCompanion Function({
      Value<int> id,
      required int gestorId,
      required int vendedorId,
      required String dataRelatorio,
      Value<int> status,
      Value<double> totalVendas,
      Value<double> totalLucro,
      Value<double> totalCaixa,
      Value<double> dinheiroMao,
      Value<double> fechoTpa,
      Value<String?> observacoesGerais,
      Value<int?> validadoPor,
      Value<String?> dataValidacao,
      Value<String?> comentarioValidacao,
      Value<String?> createdAt,
      Value<String?> updatedAt,
    });
typedef $$ReportsTableUpdateCompanionBuilder =
    ReportsCompanion Function({
      Value<int> id,
      Value<int> gestorId,
      Value<int> vendedorId,
      Value<String> dataRelatorio,
      Value<int> status,
      Value<double> totalVendas,
      Value<double> totalLucro,
      Value<double> totalCaixa,
      Value<double> dinheiroMao,
      Value<double> fechoTpa,
      Value<String?> observacoesGerais,
      Value<int?> validadoPor,
      Value<String?> dataValidacao,
      Value<String?> comentarioValidacao,
      Value<String?> createdAt,
      Value<String?> updatedAt,
    });

class $$ReportsTableFilterComposer
    extends Composer<_$AppDatabase, $ReportsTable> {
  $$ReportsTableFilterComposer({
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

  ColumnFilters<int> get gestorId => $composableBuilder(
    column: $table.gestorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vendedorId => $composableBuilder(
    column: $table.vendedorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataRelatorio => $composableBuilder(
    column: $table.dataRelatorio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalVendas => $composableBuilder(
    column: $table.totalVendas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalLucro => $composableBuilder(
    column: $table.totalLucro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalCaixa => $composableBuilder(
    column: $table.totalCaixa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dinheiroMao => $composableBuilder(
    column: $table.dinheiroMao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fechoTpa => $composableBuilder(
    column: $table.fechoTpa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoesGerais => $composableBuilder(
    column: $table.observacoesGerais,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get validadoPor => $composableBuilder(
    column: $table.validadoPor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataValidacao => $composableBuilder(
    column: $table.dataValidacao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comentarioValidacao => $composableBuilder(
    column: $table.comentarioValidacao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReportsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportsTable> {
  $$ReportsTableOrderingComposer({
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

  ColumnOrderings<int> get gestorId => $composableBuilder(
    column: $table.gestorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vendedorId => $composableBuilder(
    column: $table.vendedorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataRelatorio => $composableBuilder(
    column: $table.dataRelatorio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalVendas => $composableBuilder(
    column: $table.totalVendas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalLucro => $composableBuilder(
    column: $table.totalLucro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalCaixa => $composableBuilder(
    column: $table.totalCaixa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dinheiroMao => $composableBuilder(
    column: $table.dinheiroMao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fechoTpa => $composableBuilder(
    column: $table.fechoTpa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoesGerais => $composableBuilder(
    column: $table.observacoesGerais,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get validadoPor => $composableBuilder(
    column: $table.validadoPor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataValidacao => $composableBuilder(
    column: $table.dataValidacao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comentarioValidacao => $composableBuilder(
    column: $table.comentarioValidacao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportsTable> {
  $$ReportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gestorId =>
      $composableBuilder(column: $table.gestorId, builder: (column) => column);

  GeneratedColumn<int> get vendedorId => $composableBuilder(
    column: $table.vendedorId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dataRelatorio => $composableBuilder(
    column: $table.dataRelatorio,
    builder: (column) => column,
  );

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get totalVendas => $composableBuilder(
    column: $table.totalVendas,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalLucro => $composableBuilder(
    column: $table.totalLucro,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalCaixa => $composableBuilder(
    column: $table.totalCaixa,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dinheiroMao => $composableBuilder(
    column: $table.dinheiroMao,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fechoTpa =>
      $composableBuilder(column: $table.fechoTpa, builder: (column) => column);

  GeneratedColumn<String> get observacoesGerais => $composableBuilder(
    column: $table.observacoesGerais,
    builder: (column) => column,
  );

  GeneratedColumn<int> get validadoPor => $composableBuilder(
    column: $table.validadoPor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dataValidacao => $composableBuilder(
    column: $table.dataValidacao,
    builder: (column) => column,
  );

  GeneratedColumn<String> get comentarioValidacao => $composableBuilder(
    column: $table.comentarioValidacao,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ReportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportsTable,
          Report,
          $$ReportsTableFilterComposer,
          $$ReportsTableOrderingComposer,
          $$ReportsTableAnnotationComposer,
          $$ReportsTableCreateCompanionBuilder,
          $$ReportsTableUpdateCompanionBuilder,
          (Report, BaseReferences<_$AppDatabase, $ReportsTable, Report>),
          Report,
          PrefetchHooks Function()
        > {
  $$ReportsTableTableManager(_$AppDatabase db, $ReportsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gestorId = const Value.absent(),
                Value<int> vendedorId = const Value.absent(),
                Value<String> dataRelatorio = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<double> totalVendas = const Value.absent(),
                Value<double> totalLucro = const Value.absent(),
                Value<double> totalCaixa = const Value.absent(),
                Value<double> dinheiroMao = const Value.absent(),
                Value<double> fechoTpa = const Value.absent(),
                Value<String?> observacoesGerais = const Value.absent(),
                Value<int?> validadoPor = const Value.absent(),
                Value<String?> dataValidacao = const Value.absent(),
                Value<String?> comentarioValidacao = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => ReportsCompanion(
                id: id,
                gestorId: gestorId,
                vendedorId: vendedorId,
                dataRelatorio: dataRelatorio,
                status: status,
                totalVendas: totalVendas,
                totalLucro: totalLucro,
                totalCaixa: totalCaixa,
                dinheiroMao: dinheiroMao,
                fechoTpa: fechoTpa,
                observacoesGerais: observacoesGerais,
                validadoPor: validadoPor,
                dataValidacao: dataValidacao,
                comentarioValidacao: comentarioValidacao,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gestorId,
                required int vendedorId,
                required String dataRelatorio,
                Value<int> status = const Value.absent(),
                Value<double> totalVendas = const Value.absent(),
                Value<double> totalLucro = const Value.absent(),
                Value<double> totalCaixa = const Value.absent(),
                Value<double> dinheiroMao = const Value.absent(),
                Value<double> fechoTpa = const Value.absent(),
                Value<String?> observacoesGerais = const Value.absent(),
                Value<int?> validadoPor = const Value.absent(),
                Value<String?> dataValidacao = const Value.absent(),
                Value<String?> comentarioValidacao = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => ReportsCompanion.insert(
                id: id,
                gestorId: gestorId,
                vendedorId: vendedorId,
                dataRelatorio: dataRelatorio,
                status: status,
                totalVendas: totalVendas,
                totalLucro: totalLucro,
                totalCaixa: totalCaixa,
                dinheiroMao: dinheiroMao,
                fechoTpa: fechoTpa,
                observacoesGerais: observacoesGerais,
                validadoPor: validadoPor,
                dataValidacao: dataValidacao,
                comentarioValidacao: comentarioValidacao,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportsTable,
      Report,
      $$ReportsTableFilterComposer,
      $$ReportsTableOrderingComposer,
      $$ReportsTableAnnotationComposer,
      $$ReportsTableCreateCompanionBuilder,
      $$ReportsTableUpdateCompanionBuilder,
      (Report, BaseReferences<_$AppDatabase, $ReportsTable, Report>),
      Report,
      PrefetchHooks Function()
    >;
typedef $$ReportProductsTableCreateCompanionBuilder =
    ReportProductsCompanion Function({
      Value<int> id,
      required int reportId,
      required int productId,
      Value<int> entrada,
      Value<int> resto,
      Value<int> saida,
      Value<int> quantidadeVendida,
      Value<double> precoUnitario,
      Value<double> lucroUnitario,
      Value<double> totalVendido,
      Value<double> totalLucro,
      Value<String?> createdAt,
      Value<String?> updatedAt,
    });
typedef $$ReportProductsTableUpdateCompanionBuilder =
    ReportProductsCompanion Function({
      Value<int> id,
      Value<int> reportId,
      Value<int> productId,
      Value<int> entrada,
      Value<int> resto,
      Value<int> saida,
      Value<int> quantidadeVendida,
      Value<double> precoUnitario,
      Value<double> lucroUnitario,
      Value<double> totalVendido,
      Value<double> totalLucro,
      Value<String?> createdAt,
      Value<String?> updatedAt,
    });

class $$ReportProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ReportProductsTable> {
  $$ReportProductsTableFilterComposer({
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

  ColumnFilters<int> get reportId => $composableBuilder(
    column: $table.reportId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get entrada => $composableBuilder(
    column: $table.entrada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get resto => $composableBuilder(
    column: $table.resto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get saida => $composableBuilder(
    column: $table.saida,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantidadeVendida => $composableBuilder(
    column: $table.quantidadeVendida,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precoUnitario => $composableBuilder(
    column: $table.precoUnitario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lucroUnitario => $composableBuilder(
    column: $table.lucroUnitario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalVendido => $composableBuilder(
    column: $table.totalVendido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalLucro => $composableBuilder(
    column: $table.totalLucro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReportProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportProductsTable> {
  $$ReportProductsTableOrderingComposer({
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

  ColumnOrderings<int> get reportId => $composableBuilder(
    column: $table.reportId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get entrada => $composableBuilder(
    column: $table.entrada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get resto => $composableBuilder(
    column: $table.resto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get saida => $composableBuilder(
    column: $table.saida,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantidadeVendida => $composableBuilder(
    column: $table.quantidadeVendida,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precoUnitario => $composableBuilder(
    column: $table.precoUnitario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lucroUnitario => $composableBuilder(
    column: $table.lucroUnitario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalVendido => $composableBuilder(
    column: $table.totalVendido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalLucro => $composableBuilder(
    column: $table.totalLucro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReportProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportProductsTable> {
  $$ReportProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get reportId =>
      $composableBuilder(column: $table.reportId, builder: (column) => column);

  GeneratedColumn<int> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<int> get entrada =>
      $composableBuilder(column: $table.entrada, builder: (column) => column);

  GeneratedColumn<int> get resto =>
      $composableBuilder(column: $table.resto, builder: (column) => column);

  GeneratedColumn<int> get saida =>
      $composableBuilder(column: $table.saida, builder: (column) => column);

  GeneratedColumn<int> get quantidadeVendida => $composableBuilder(
    column: $table.quantidadeVendida,
    builder: (column) => column,
  );

  GeneratedColumn<double> get precoUnitario => $composableBuilder(
    column: $table.precoUnitario,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lucroUnitario => $composableBuilder(
    column: $table.lucroUnitario,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalVendido => $composableBuilder(
    column: $table.totalVendido,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalLucro => $composableBuilder(
    column: $table.totalLucro,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ReportProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportProductsTable,
          ReportProduct,
          $$ReportProductsTableFilterComposer,
          $$ReportProductsTableOrderingComposer,
          $$ReportProductsTableAnnotationComposer,
          $$ReportProductsTableCreateCompanionBuilder,
          $$ReportProductsTableUpdateCompanionBuilder,
          (
            ReportProduct,
            BaseReferences<_$AppDatabase, $ReportProductsTable, ReportProduct>,
          ),
          ReportProduct,
          PrefetchHooks Function()
        > {
  $$ReportProductsTableTableManager(
    _$AppDatabase db,
    $ReportProductsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> reportId = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<int> entrada = const Value.absent(),
                Value<int> resto = const Value.absent(),
                Value<int> saida = const Value.absent(),
                Value<int> quantidadeVendida = const Value.absent(),
                Value<double> precoUnitario = const Value.absent(),
                Value<double> lucroUnitario = const Value.absent(),
                Value<double> totalVendido = const Value.absent(),
                Value<double> totalLucro = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => ReportProductsCompanion(
                id: id,
                reportId: reportId,
                productId: productId,
                entrada: entrada,
                resto: resto,
                saida: saida,
                quantidadeVendida: quantidadeVendida,
                precoUnitario: precoUnitario,
                lucroUnitario: lucroUnitario,
                totalVendido: totalVendido,
                totalLucro: totalLucro,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int reportId,
                required int productId,
                Value<int> entrada = const Value.absent(),
                Value<int> resto = const Value.absent(),
                Value<int> saida = const Value.absent(),
                Value<int> quantidadeVendida = const Value.absent(),
                Value<double> precoUnitario = const Value.absent(),
                Value<double> lucroUnitario = const Value.absent(),
                Value<double> totalVendido = const Value.absent(),
                Value<double> totalLucro = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => ReportProductsCompanion.insert(
                id: id,
                reportId: reportId,
                productId: productId,
                entrada: entrada,
                resto: resto,
                saida: saida,
                quantidadeVendida: quantidadeVendida,
                precoUnitario: precoUnitario,
                lucroUnitario: lucroUnitario,
                totalVendido: totalVendido,
                totalLucro: totalLucro,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReportProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportProductsTable,
      ReportProduct,
      $$ReportProductsTableFilterComposer,
      $$ReportProductsTableOrderingComposer,
      $$ReportProductsTableAnnotationComposer,
      $$ReportProductsTableCreateCompanionBuilder,
      $$ReportProductsTableUpdateCompanionBuilder,
      (
        ReportProduct,
        BaseReferences<_$AppDatabase, $ReportProductsTable, ReportProduct>,
      ),
      ReportProduct,
      PrefetchHooks Function()
    >;
typedef $$ReportCategoriesTableCreateCompanionBuilder =
    ReportCategoriesCompanion Function({
      Value<int> id,
      required String nome,
      Value<String?> icone,
      Value<String?> cor,
      Value<int> ativo,
    });
typedef $$ReportCategoriesTableUpdateCompanionBuilder =
    ReportCategoriesCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<String?> icone,
      Value<String?> cor,
      Value<int> ativo,
    });

class $$ReportCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $ReportCategoriesTable> {
  $$ReportCategoriesTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icone => $composableBuilder(
    column: $table.icone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cor => $composableBuilder(
    column: $table.cor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReportCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportCategoriesTable> {
  $$ReportCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icone => $composableBuilder(
    column: $table.icone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cor => $composableBuilder(
    column: $table.cor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReportCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportCategoriesTable> {
  $$ReportCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get icone =>
      $composableBuilder(column: $table.icone, builder: (column) => column);

  GeneratedColumn<String> get cor =>
      $composableBuilder(column: $table.cor, builder: (column) => column);

  GeneratedColumn<int> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);
}

class $$ReportCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportCategoriesTable,
          ReportCategory,
          $$ReportCategoriesTableFilterComposer,
          $$ReportCategoriesTableOrderingComposer,
          $$ReportCategoriesTableAnnotationComposer,
          $$ReportCategoriesTableCreateCompanionBuilder,
          $$ReportCategoriesTableUpdateCompanionBuilder,
          (
            ReportCategory,
            BaseReferences<
              _$AppDatabase,
              $ReportCategoriesTable,
              ReportCategory
            >,
          ),
          ReportCategory,
          PrefetchHooks Function()
        > {
  $$ReportCategoriesTableTableManager(
    _$AppDatabase db,
    $ReportCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String?> icone = const Value.absent(),
                Value<String?> cor = const Value.absent(),
                Value<int> ativo = const Value.absent(),
              }) => ReportCategoriesCompanion(
                id: id,
                nome: nome,
                icone: icone,
                cor: cor,
                ativo: ativo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                Value<String?> icone = const Value.absent(),
                Value<String?> cor = const Value.absent(),
                Value<int> ativo = const Value.absent(),
              }) => ReportCategoriesCompanion.insert(
                id: id,
                nome: nome,
                icone: icone,
                cor: cor,
                ativo: ativo,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReportCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportCategoriesTable,
      ReportCategory,
      $$ReportCategoriesTableFilterComposer,
      $$ReportCategoriesTableOrderingComposer,
      $$ReportCategoriesTableAnnotationComposer,
      $$ReportCategoriesTableCreateCompanionBuilder,
      $$ReportCategoriesTableUpdateCompanionBuilder,
      (
        ReportCategory,
        BaseReferences<_$AppDatabase, $ReportCategoriesTable, ReportCategory>,
      ),
      ReportCategory,
      PrefetchHooks Function()
    >;
typedef $$ReportEntriesTableCreateCompanionBuilder =
    ReportEntriesCompanion Function({
      Value<int> id,
      required int reportId,
      required int categoriaId,
      Value<String?> descricao,
      Value<double> valor,
      Value<String?> createdAt,
    });
typedef $$ReportEntriesTableUpdateCompanionBuilder =
    ReportEntriesCompanion Function({
      Value<int> id,
      Value<int> reportId,
      Value<int> categoriaId,
      Value<String?> descricao,
      Value<double> valor,
      Value<String?> createdAt,
    });

class $$ReportEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ReportEntriesTable> {
  $$ReportEntriesTableFilterComposer({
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

  ColumnFilters<int> get reportId => $composableBuilder(
    column: $table.reportId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get categoriaId => $composableBuilder(
    column: $table.categoriaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReportEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportEntriesTable> {
  $$ReportEntriesTableOrderingComposer({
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

  ColumnOrderings<int> get reportId => $composableBuilder(
    column: $table.reportId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get categoriaId => $composableBuilder(
    column: $table.categoriaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReportEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportEntriesTable> {
  $$ReportEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get reportId =>
      $composableBuilder(column: $table.reportId, builder: (column) => column);

  GeneratedColumn<int> get categoriaId => $composableBuilder(
    column: $table.categoriaId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ReportEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportEntriesTable,
          ReportEntry,
          $$ReportEntriesTableFilterComposer,
          $$ReportEntriesTableOrderingComposer,
          $$ReportEntriesTableAnnotationComposer,
          $$ReportEntriesTableCreateCompanionBuilder,
          $$ReportEntriesTableUpdateCompanionBuilder,
          (
            ReportEntry,
            BaseReferences<_$AppDatabase, $ReportEntriesTable, ReportEntry>,
          ),
          ReportEntry,
          PrefetchHooks Function()
        > {
  $$ReportEntriesTableTableManager(_$AppDatabase db, $ReportEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> reportId = const Value.absent(),
                Value<int> categoriaId = const Value.absent(),
                Value<String?> descricao = const Value.absent(),
                Value<double> valor = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
              }) => ReportEntriesCompanion(
                id: id,
                reportId: reportId,
                categoriaId: categoriaId,
                descricao: descricao,
                valor: valor,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int reportId,
                required int categoriaId,
                Value<String?> descricao = const Value.absent(),
                Value<double> valor = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
              }) => ReportEntriesCompanion.insert(
                id: id,
                reportId: reportId,
                categoriaId: categoriaId,
                descricao: descricao,
                valor: valor,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReportEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportEntriesTable,
      ReportEntry,
      $$ReportEntriesTableFilterComposer,
      $$ReportEntriesTableOrderingComposer,
      $$ReportEntriesTableAnnotationComposer,
      $$ReportEntriesTableCreateCompanionBuilder,
      $$ReportEntriesTableUpdateCompanionBuilder,
      (
        ReportEntry,
        BaseReferences<_$AppDatabase, $ReportEntriesTable, ReportEntry>,
      ),
      ReportEntry,
      PrefetchHooks Function()
    >;
typedef $$ReportAttachmentsTableCreateCompanionBuilder =
    ReportAttachmentsCompanion Function({
      Value<int> id,
      required int reportId,
      required String caminhoFicheiro,
      Value<String?> tipo,
      Value<String?> createdAt,
    });
typedef $$ReportAttachmentsTableUpdateCompanionBuilder =
    ReportAttachmentsCompanion Function({
      Value<int> id,
      Value<int> reportId,
      Value<String> caminhoFicheiro,
      Value<String?> tipo,
      Value<String?> createdAt,
    });

class $$ReportAttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $ReportAttachmentsTable> {
  $$ReportAttachmentsTableFilterComposer({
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

  ColumnFilters<int> get reportId => $composableBuilder(
    column: $table.reportId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caminhoFicheiro => $composableBuilder(
    column: $table.caminhoFicheiro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReportAttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportAttachmentsTable> {
  $$ReportAttachmentsTableOrderingComposer({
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

  ColumnOrderings<int> get reportId => $composableBuilder(
    column: $table.reportId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caminhoFicheiro => $composableBuilder(
    column: $table.caminhoFicheiro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReportAttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportAttachmentsTable> {
  $$ReportAttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get reportId =>
      $composableBuilder(column: $table.reportId, builder: (column) => column);

  GeneratedColumn<String> get caminhoFicheiro => $composableBuilder(
    column: $table.caminhoFicheiro,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ReportAttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportAttachmentsTable,
          ReportAttachment,
          $$ReportAttachmentsTableFilterComposer,
          $$ReportAttachmentsTableOrderingComposer,
          $$ReportAttachmentsTableAnnotationComposer,
          $$ReportAttachmentsTableCreateCompanionBuilder,
          $$ReportAttachmentsTableUpdateCompanionBuilder,
          (
            ReportAttachment,
            BaseReferences<
              _$AppDatabase,
              $ReportAttachmentsTable,
              ReportAttachment
            >,
          ),
          ReportAttachment,
          PrefetchHooks Function()
        > {
  $$ReportAttachmentsTableTableManager(
    _$AppDatabase db,
    $ReportAttachmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportAttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportAttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportAttachmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> reportId = const Value.absent(),
                Value<String> caminhoFicheiro = const Value.absent(),
                Value<String?> tipo = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
              }) => ReportAttachmentsCompanion(
                id: id,
                reportId: reportId,
                caminhoFicheiro: caminhoFicheiro,
                tipo: tipo,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int reportId,
                required String caminhoFicheiro,
                Value<String?> tipo = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
              }) => ReportAttachmentsCompanion.insert(
                id: id,
                reportId: reportId,
                caminhoFicheiro: caminhoFicheiro,
                tipo: tipo,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReportAttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportAttachmentsTable,
      ReportAttachment,
      $$ReportAttachmentsTableFilterComposer,
      $$ReportAttachmentsTableOrderingComposer,
      $$ReportAttachmentsTableAnnotationComposer,
      $$ReportAttachmentsTableCreateCompanionBuilder,
      $$ReportAttachmentsTableUpdateCompanionBuilder,
      (
        ReportAttachment,
        BaseReferences<
          _$AppDatabase,
          $ReportAttachmentsTable,
          ReportAttachment
        >,
      ),
      ReportAttachment,
      PrefetchHooks Function()
    >;
typedef $$ReportRemaindersTableCreateCompanionBuilder =
    ReportRemaindersCompanion Function({
      Value<int> id,
      required int reportId,
      required int origemReportId,
      Value<String?> createdAt,
    });
typedef $$ReportRemaindersTableUpdateCompanionBuilder =
    ReportRemaindersCompanion Function({
      Value<int> id,
      Value<int> reportId,
      Value<int> origemReportId,
      Value<String?> createdAt,
    });

class $$ReportRemaindersTableFilterComposer
    extends Composer<_$AppDatabase, $ReportRemaindersTable> {
  $$ReportRemaindersTableFilterComposer({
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

  ColumnFilters<int> get reportId => $composableBuilder(
    column: $table.reportId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get origemReportId => $composableBuilder(
    column: $table.origemReportId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReportRemaindersTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportRemaindersTable> {
  $$ReportRemaindersTableOrderingComposer({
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

  ColumnOrderings<int> get reportId => $composableBuilder(
    column: $table.reportId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get origemReportId => $composableBuilder(
    column: $table.origemReportId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReportRemaindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportRemaindersTable> {
  $$ReportRemaindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get reportId =>
      $composableBuilder(column: $table.reportId, builder: (column) => column);

  GeneratedColumn<int> get origemReportId => $composableBuilder(
    column: $table.origemReportId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ReportRemaindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportRemaindersTable,
          ReportRemainder,
          $$ReportRemaindersTableFilterComposer,
          $$ReportRemaindersTableOrderingComposer,
          $$ReportRemaindersTableAnnotationComposer,
          $$ReportRemaindersTableCreateCompanionBuilder,
          $$ReportRemaindersTableUpdateCompanionBuilder,
          (
            ReportRemainder,
            BaseReferences<
              _$AppDatabase,
              $ReportRemaindersTable,
              ReportRemainder
            >,
          ),
          ReportRemainder,
          PrefetchHooks Function()
        > {
  $$ReportRemaindersTableTableManager(
    _$AppDatabase db,
    $ReportRemaindersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportRemaindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportRemaindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportRemaindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> reportId = const Value.absent(),
                Value<int> origemReportId = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
              }) => ReportRemaindersCompanion(
                id: id,
                reportId: reportId,
                origemReportId: origemReportId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int reportId,
                required int origemReportId,
                Value<String?> createdAt = const Value.absent(),
              }) => ReportRemaindersCompanion.insert(
                id: id,
                reportId: reportId,
                origemReportId: origemReportId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReportRemaindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportRemaindersTable,
      ReportRemainder,
      $$ReportRemaindersTableFilterComposer,
      $$ReportRemaindersTableOrderingComposer,
      $$ReportRemaindersTableAnnotationComposer,
      $$ReportRemaindersTableCreateCompanionBuilder,
      $$ReportRemaindersTableUpdateCompanionBuilder,
      (
        ReportRemainder,
        BaseReferences<_$AppDatabase, $ReportRemaindersTable, ReportRemainder>,
      ),
      ReportRemainder,
      PrefetchHooks Function()
    >;
typedef $$ReportStatusHistoryTableCreateCompanionBuilder =
    ReportStatusHistoryCompanion Function({
      Value<int> id,
      required int reportId,
      required int utilizadorId,
      required int status,
      Value<String?> comentario,
      Value<String?> createdAt,
    });
typedef $$ReportStatusHistoryTableUpdateCompanionBuilder =
    ReportStatusHistoryCompanion Function({
      Value<int> id,
      Value<int> reportId,
      Value<int> utilizadorId,
      Value<int> status,
      Value<String?> comentario,
      Value<String?> createdAt,
    });

class $$ReportStatusHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $ReportStatusHistoryTable> {
  $$ReportStatusHistoryTableFilterComposer({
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

  ColumnFilters<int> get reportId => $composableBuilder(
    column: $table.reportId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get utilizadorId => $composableBuilder(
    column: $table.utilizadorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comentario => $composableBuilder(
    column: $table.comentario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReportStatusHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportStatusHistoryTable> {
  $$ReportStatusHistoryTableOrderingComposer({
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

  ColumnOrderings<int> get reportId => $composableBuilder(
    column: $table.reportId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get utilizadorId => $composableBuilder(
    column: $table.utilizadorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comentario => $composableBuilder(
    column: $table.comentario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReportStatusHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportStatusHistoryTable> {
  $$ReportStatusHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get reportId =>
      $composableBuilder(column: $table.reportId, builder: (column) => column);

  GeneratedColumn<int> get utilizadorId => $composableBuilder(
    column: $table.utilizadorId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get comentario => $composableBuilder(
    column: $table.comentario,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ReportStatusHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportStatusHistoryTable,
          ReportStatusHistoryData,
          $$ReportStatusHistoryTableFilterComposer,
          $$ReportStatusHistoryTableOrderingComposer,
          $$ReportStatusHistoryTableAnnotationComposer,
          $$ReportStatusHistoryTableCreateCompanionBuilder,
          $$ReportStatusHistoryTableUpdateCompanionBuilder,
          (
            ReportStatusHistoryData,
            BaseReferences<
              _$AppDatabase,
              $ReportStatusHistoryTable,
              ReportStatusHistoryData
            >,
          ),
          ReportStatusHistoryData,
          PrefetchHooks Function()
        > {
  $$ReportStatusHistoryTableTableManager(
    _$AppDatabase db,
    $ReportStatusHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportStatusHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportStatusHistoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ReportStatusHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> reportId = const Value.absent(),
                Value<int> utilizadorId = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<String?> comentario = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
              }) => ReportStatusHistoryCompanion(
                id: id,
                reportId: reportId,
                utilizadorId: utilizadorId,
                status: status,
                comentario: comentario,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int reportId,
                required int utilizadorId,
                required int status,
                Value<String?> comentario = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
              }) => ReportStatusHistoryCompanion.insert(
                id: id,
                reportId: reportId,
                utilizadorId: utilizadorId,
                status: status,
                comentario: comentario,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReportStatusHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportStatusHistoryTable,
      ReportStatusHistoryData,
      $$ReportStatusHistoryTableFilterComposer,
      $$ReportStatusHistoryTableOrderingComposer,
      $$ReportStatusHistoryTableAnnotationComposer,
      $$ReportStatusHistoryTableCreateCompanionBuilder,
      $$ReportStatusHistoryTableUpdateCompanionBuilder,
      (
        ReportStatusHistoryData,
        BaseReferences<
          _$AppDatabase,
          $ReportStatusHistoryTable,
          ReportStatusHistoryData
        >,
      ),
      ReportStatusHistoryData,
      PrefetchHooks Function()
    >;
typedef $$ProductVendorsTableCreateCompanionBuilder =
    ProductVendorsCompanion Function({
      Value<int> id,
      required int productId,
      required int vendedorId,
      Value<String?> createdAt,
    });
typedef $$ProductVendorsTableUpdateCompanionBuilder =
    ProductVendorsCompanion Function({
      Value<int> id,
      Value<int> productId,
      Value<int> vendedorId,
      Value<String?> createdAt,
    });

class $$ProductVendorsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductVendorsTable> {
  $$ProductVendorsTableFilterComposer({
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

  ColumnFilters<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vendedorId => $composableBuilder(
    column: $table.vendedorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProductVendorsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductVendorsTable> {
  $$ProductVendorsTableOrderingComposer({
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

  ColumnOrderings<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vendedorId => $composableBuilder(
    column: $table.vendedorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductVendorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductVendorsTable> {
  $$ProductVendorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<int> get vendedorId => $composableBuilder(
    column: $table.vendedorId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ProductVendorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductVendorsTable,
          ProductVendor,
          $$ProductVendorsTableFilterComposer,
          $$ProductVendorsTableOrderingComposer,
          $$ProductVendorsTableAnnotationComposer,
          $$ProductVendorsTableCreateCompanionBuilder,
          $$ProductVendorsTableUpdateCompanionBuilder,
          (
            ProductVendor,
            BaseReferences<_$AppDatabase, $ProductVendorsTable, ProductVendor>,
          ),
          ProductVendor,
          PrefetchHooks Function()
        > {
  $$ProductVendorsTableTableManager(
    _$AppDatabase db,
    $ProductVendorsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductVendorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductVendorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductVendorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<int> vendedorId = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
              }) => ProductVendorsCompanion(
                id: id,
                productId: productId,
                vendedorId: vendedorId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int productId,
                required int vendedorId,
                Value<String?> createdAt = const Value.absent(),
              }) => ProductVendorsCompanion.insert(
                id: id,
                productId: productId,
                vendedorId: vendedorId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProductVendorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductVendorsTable,
      ProductVendor,
      $$ProductVendorsTableFilterComposer,
      $$ProductVendorsTableOrderingComposer,
      $$ProductVendorsTableAnnotationComposer,
      $$ProductVendorsTableCreateCompanionBuilder,
      $$ProductVendorsTableUpdateCompanionBuilder,
      (
        ProductVendor,
        BaseReferences<_$AppDatabase, $ProductVendorsTable, ProductVendor>,
      ),
      ProductVendor,
      PrefetchHooks Function()
    >;
typedef $$SolicitationTypesTableCreateCompanionBuilder =
    SolicitationTypesCompanion Function({
      Value<int> id,
      required String nome,
      Value<bool> ativo,
      Value<DateTime> createdAt,
    });
typedef $$SolicitationTypesTableUpdateCompanionBuilder =
    SolicitationTypesCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<bool> ativo,
      Value<DateTime> createdAt,
    });

final class $$SolicitationTypesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SolicitationTypesTable,
          SolicitationType
        > {
  $$SolicitationTypesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $SolicitationSubtypesTable,
    List<SolicitationSubtype>
  >
  _solicitationSubtypesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.solicitationSubtypes,
        aliasName: $_aliasNameGenerator(
          db.solicitationTypes.id,
          db.solicitationSubtypes.typeId,
        ),
      );

  $$SolicitationSubtypesTableProcessedTableManager
  get solicitationSubtypesRefs {
    final manager = $$SolicitationSubtypesTableTableManager(
      $_db,
      $_db.solicitationSubtypes,
    ).filter((f) => f.typeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _solicitationSubtypesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SolicitationsTable, List<Solicitation>>
  _solicitationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.solicitations,
    aliasName: $_aliasNameGenerator(
      db.solicitationTypes.id,
      db.solicitations.typeId,
    ),
  );

  $$SolicitationsTableProcessedTableManager get solicitationsRefs {
    final manager = $$SolicitationsTableTableManager(
      $_db,
      $_db.solicitations,
    ).filter((f) => f.typeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_solicitationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SolicitationTypesTableFilterComposer
    extends Composer<_$AppDatabase, $SolicitationTypesTable> {
  $$SolicitationTypesTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> solicitationSubtypesRefs(
    Expression<bool> Function($$SolicitationSubtypesTableFilterComposer f) f,
  ) {
    final $$SolicitationSubtypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.solicitationSubtypes,
      getReferencedColumn: (t) => t.typeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationSubtypesTableFilterComposer(
            $db: $db,
            $table: $db.solicitationSubtypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> solicitationsRefs(
    Expression<bool> Function($$SolicitationsTableFilterComposer f) f,
  ) {
    final $$SolicitationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.solicitations,
      getReferencedColumn: (t) => t.typeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationsTableFilterComposer(
            $db: $db,
            $table: $db.solicitations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SolicitationTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $SolicitationTypesTable> {
  $$SolicitationTypesTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SolicitationTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SolicitationTypesTable> {
  $$SolicitationTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> solicitationSubtypesRefs<T extends Object>(
    Expression<T> Function($$SolicitationSubtypesTableAnnotationComposer a) f,
  ) {
    final $$SolicitationSubtypesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.solicitationSubtypes,
          getReferencedColumn: (t) => t.typeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationSubtypesTableAnnotationComposer(
                $db: $db,
                $table: $db.solicitationSubtypes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> solicitationsRefs<T extends Object>(
    Expression<T> Function($$SolicitationsTableAnnotationComposer a) f,
  ) {
    final $$SolicitationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.solicitations,
      getReferencedColumn: (t) => t.typeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationsTableAnnotationComposer(
            $db: $db,
            $table: $db.solicitations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SolicitationTypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SolicitationTypesTable,
          SolicitationType,
          $$SolicitationTypesTableFilterComposer,
          $$SolicitationTypesTableOrderingComposer,
          $$SolicitationTypesTableAnnotationComposer,
          $$SolicitationTypesTableCreateCompanionBuilder,
          $$SolicitationTypesTableUpdateCompanionBuilder,
          (SolicitationType, $$SolicitationTypesTableReferences),
          SolicitationType,
          PrefetchHooks Function({
            bool solicitationSubtypesRefs,
            bool solicitationsRefs,
          })
        > {
  $$SolicitationTypesTableTableManager(
    _$AppDatabase db,
    $SolicitationTypesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SolicitationTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SolicitationTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SolicitationTypesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SolicitationTypesCompanion(
                id: id,
                nome: nome,
                ativo: ativo,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SolicitationTypesCompanion.insert(
                id: id,
                nome: nome,
                ativo: ativo,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SolicitationTypesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({solicitationSubtypesRefs = false, solicitationsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (solicitationSubtypesRefs) db.solicitationSubtypes,
                    if (solicitationsRefs) db.solicitations,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (solicitationSubtypesRefs)
                        await $_getPrefetchedData<
                          SolicitationType,
                          $SolicitationTypesTable,
                          SolicitationSubtype
                        >(
                          currentTable: table,
                          referencedTable: $$SolicitationTypesTableReferences
                              ._solicitationSubtypesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SolicitationTypesTableReferences(
                                db,
                                table,
                                p0,
                              ).solicitationSubtypesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.typeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (solicitationsRefs)
                        await $_getPrefetchedData<
                          SolicitationType,
                          $SolicitationTypesTable,
                          Solicitation
                        >(
                          currentTable: table,
                          referencedTable: $$SolicitationTypesTableReferences
                              ._solicitationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SolicitationTypesTableReferences(
                                db,
                                table,
                                p0,
                              ).solicitationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.typeId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SolicitationTypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SolicitationTypesTable,
      SolicitationType,
      $$SolicitationTypesTableFilterComposer,
      $$SolicitationTypesTableOrderingComposer,
      $$SolicitationTypesTableAnnotationComposer,
      $$SolicitationTypesTableCreateCompanionBuilder,
      $$SolicitationTypesTableUpdateCompanionBuilder,
      (SolicitationType, $$SolicitationTypesTableReferences),
      SolicitationType,
      PrefetchHooks Function({
        bool solicitationSubtypesRefs,
        bool solicitationsRefs,
      })
    >;
typedef $$SolicitationSubtypesTableCreateCompanionBuilder =
    SolicitationSubtypesCompanion Function({
      Value<int> id,
      required int typeId,
      required String nome,
      Value<bool> ativo,
      Value<DateTime> createdAt,
    });
typedef $$SolicitationSubtypesTableUpdateCompanionBuilder =
    SolicitationSubtypesCompanion Function({
      Value<int> id,
      Value<int> typeId,
      Value<String> nome,
      Value<bool> ativo,
      Value<DateTime> createdAt,
    });

final class $$SolicitationSubtypesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SolicitationSubtypesTable,
          SolicitationSubtype
        > {
  $$SolicitationSubtypesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SolicitationTypesTable _typeIdTable(_$AppDatabase db) =>
      db.solicitationTypes.createAlias(
        $_aliasNameGenerator(
          db.solicitationSubtypes.typeId,
          db.solicitationTypes.id,
        ),
      );

  $$SolicitationTypesTableProcessedTableManager get typeId {
    final $_column = $_itemColumn<int>('type_id')!;

    final manager = $$SolicitationTypesTableTableManager(
      $_db,
      $_db.solicitationTypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_typeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $SolicitationPermissionsTable,
    List<SolicitationPermission>
  >
  _solicitationPermissionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.solicitationPermissions,
        aliasName: $_aliasNameGenerator(
          db.solicitationSubtypes.id,
          db.solicitationPermissions.subtypeId,
        ),
      );

  $$SolicitationPermissionsTableProcessedTableManager
  get solicitationPermissionsRefs {
    final manager = $$SolicitationPermissionsTableTableManager(
      $_db,
      $_db.solicitationPermissions,
    ).filter((f) => f.subtypeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _solicitationPermissionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SolicitationsTable, List<Solicitation>>
  _solicitationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.solicitations,
    aliasName: $_aliasNameGenerator(
      db.solicitationSubtypes.id,
      db.solicitations.subtypeId,
    ),
  );

  $$SolicitationsTableProcessedTableManager get solicitationsRefs {
    final manager = $$SolicitationsTableTableManager(
      $_db,
      $_db.solicitations,
    ).filter((f) => f.subtypeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_solicitationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SolicitationSubtypesTableFilterComposer
    extends Composer<_$AppDatabase, $SolicitationSubtypesTable> {
  $$SolicitationSubtypesTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SolicitationTypesTableFilterComposer get typeId {
    final $$SolicitationTypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.typeId,
      referencedTable: $db.solicitationTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationTypesTableFilterComposer(
            $db: $db,
            $table: $db.solicitationTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> solicitationPermissionsRefs(
    Expression<bool> Function($$SolicitationPermissionsTableFilterComposer f) f,
  ) {
    final $$SolicitationPermissionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.solicitationPermissions,
          getReferencedColumn: (t) => t.subtypeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationPermissionsTableFilterComposer(
                $db: $db,
                $table: $db.solicitationPermissions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> solicitationsRefs(
    Expression<bool> Function($$SolicitationsTableFilterComposer f) f,
  ) {
    final $$SolicitationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.solicitations,
      getReferencedColumn: (t) => t.subtypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationsTableFilterComposer(
            $db: $db,
            $table: $db.solicitations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SolicitationSubtypesTableOrderingComposer
    extends Composer<_$AppDatabase, $SolicitationSubtypesTable> {
  $$SolicitationSubtypesTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SolicitationTypesTableOrderingComposer get typeId {
    final $$SolicitationTypesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.typeId,
      referencedTable: $db.solicitationTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationTypesTableOrderingComposer(
            $db: $db,
            $table: $db.solicitationTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SolicitationSubtypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SolicitationSubtypesTable> {
  $$SolicitationSubtypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SolicitationTypesTableAnnotationComposer get typeId {
    final $$SolicitationTypesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.typeId,
          referencedTable: $db.solicitationTypes,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationTypesTableAnnotationComposer(
                $db: $db,
                $table: $db.solicitationTypes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> solicitationPermissionsRefs<T extends Object>(
    Expression<T> Function($$SolicitationPermissionsTableAnnotationComposer a)
    f,
  ) {
    final $$SolicitationPermissionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.solicitationPermissions,
          getReferencedColumn: (t) => t.subtypeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationPermissionsTableAnnotationComposer(
                $db: $db,
                $table: $db.solicitationPermissions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> solicitationsRefs<T extends Object>(
    Expression<T> Function($$SolicitationsTableAnnotationComposer a) f,
  ) {
    final $$SolicitationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.solicitations,
      getReferencedColumn: (t) => t.subtypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationsTableAnnotationComposer(
            $db: $db,
            $table: $db.solicitations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SolicitationSubtypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SolicitationSubtypesTable,
          SolicitationSubtype,
          $$SolicitationSubtypesTableFilterComposer,
          $$SolicitationSubtypesTableOrderingComposer,
          $$SolicitationSubtypesTableAnnotationComposer,
          $$SolicitationSubtypesTableCreateCompanionBuilder,
          $$SolicitationSubtypesTableUpdateCompanionBuilder,
          (SolicitationSubtype, $$SolicitationSubtypesTableReferences),
          SolicitationSubtype,
          PrefetchHooks Function({
            bool typeId,
            bool solicitationPermissionsRefs,
            bool solicitationsRefs,
          })
        > {
  $$SolicitationSubtypesTableTableManager(
    _$AppDatabase db,
    $SolicitationSubtypesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SolicitationSubtypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SolicitationSubtypesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SolicitationSubtypesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> typeId = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SolicitationSubtypesCompanion(
                id: id,
                typeId: typeId,
                nome: nome,
                ativo: ativo,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int typeId,
                required String nome,
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SolicitationSubtypesCompanion.insert(
                id: id,
                typeId: typeId,
                nome: nome,
                ativo: ativo,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SolicitationSubtypesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                typeId = false,
                solicitationPermissionsRefs = false,
                solicitationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (solicitationPermissionsRefs) db.solicitationPermissions,
                    if (solicitationsRefs) db.solicitations,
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
                        if (typeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.typeId,
                                    referencedTable:
                                        $$SolicitationSubtypesTableReferences
                                            ._typeIdTable(db),
                                    referencedColumn:
                                        $$SolicitationSubtypesTableReferences
                                            ._typeIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (solicitationPermissionsRefs)
                        await $_getPrefetchedData<
                          SolicitationSubtype,
                          $SolicitationSubtypesTable,
                          SolicitationPermission
                        >(
                          currentTable: table,
                          referencedTable: $$SolicitationSubtypesTableReferences
                              ._solicitationPermissionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SolicitationSubtypesTableReferences(
                                db,
                                table,
                                p0,
                              ).solicitationPermissionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.subtypeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (solicitationsRefs)
                        await $_getPrefetchedData<
                          SolicitationSubtype,
                          $SolicitationSubtypesTable,
                          Solicitation
                        >(
                          currentTable: table,
                          referencedTable: $$SolicitationSubtypesTableReferences
                              ._solicitationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SolicitationSubtypesTableReferences(
                                db,
                                table,
                                p0,
                              ).solicitationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.subtypeId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SolicitationSubtypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SolicitationSubtypesTable,
      SolicitationSubtype,
      $$SolicitationSubtypesTableFilterComposer,
      $$SolicitationSubtypesTableOrderingComposer,
      $$SolicitationSubtypesTableAnnotationComposer,
      $$SolicitationSubtypesTableCreateCompanionBuilder,
      $$SolicitationSubtypesTableUpdateCompanionBuilder,
      (SolicitationSubtype, $$SolicitationSubtypesTableReferences),
      SolicitationSubtype,
      PrefetchHooks Function({
        bool typeId,
        bool solicitationPermissionsRefs,
        bool solicitationsRefs,
      })
    >;
typedef $$SolicitationPermissionsTableCreateCompanionBuilder =
    SolicitationPermissionsCompanion Function({
      Value<int> id,
      required int vendedorId,
      required int subtypeId,
      Value<bool> permitido,
    });
typedef $$SolicitationPermissionsTableUpdateCompanionBuilder =
    SolicitationPermissionsCompanion Function({
      Value<int> id,
      Value<int> vendedorId,
      Value<int> subtypeId,
      Value<bool> permitido,
    });

final class $$SolicitationPermissionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SolicitationPermissionsTable,
          SolicitationPermission
        > {
  $$SolicitationPermissionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsersTable _vendedorIdTable(_$AppDatabase db) => db.users.createAlias(
    $_aliasNameGenerator(db.solicitationPermissions.vendedorId, db.users.id),
  );

  $$UsersTableProcessedTableManager get vendedorId {
    final $_column = $_itemColumn<int>('vendedor_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vendedorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SolicitationSubtypesTable _subtypeIdTable(_$AppDatabase db) =>
      db.solicitationSubtypes.createAlias(
        $_aliasNameGenerator(
          db.solicitationPermissions.subtypeId,
          db.solicitationSubtypes.id,
        ),
      );

  $$SolicitationSubtypesTableProcessedTableManager get subtypeId {
    final $_column = $_itemColumn<int>('subtype_id')!;

    final manager = $$SolicitationSubtypesTableTableManager(
      $_db,
      $_db.solicitationSubtypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subtypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SolicitationPermissionsTableFilterComposer
    extends Composer<_$AppDatabase, $SolicitationPermissionsTable> {
  $$SolicitationPermissionsTableFilterComposer({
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

  ColumnFilters<bool> get permitido => $composableBuilder(
    column: $table.permitido,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get vendedorId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendedorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SolicitationSubtypesTableFilterComposer get subtypeId {
    final $$SolicitationSubtypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtypeId,
      referencedTable: $db.solicitationSubtypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationSubtypesTableFilterComposer(
            $db: $db,
            $table: $db.solicitationSubtypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SolicitationPermissionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SolicitationPermissionsTable> {
  $$SolicitationPermissionsTableOrderingComposer({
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

  ColumnOrderings<bool> get permitido => $composableBuilder(
    column: $table.permitido,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get vendedorId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendedorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SolicitationSubtypesTableOrderingComposer get subtypeId {
    final $$SolicitationSubtypesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.subtypeId,
          referencedTable: $db.solicitationSubtypes,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationSubtypesTableOrderingComposer(
                $db: $db,
                $table: $db.solicitationSubtypes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$SolicitationPermissionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SolicitationPermissionsTable> {
  $$SolicitationPermissionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get permitido =>
      $composableBuilder(column: $table.permitido, builder: (column) => column);

  $$UsersTableAnnotationComposer get vendedorId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendedorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SolicitationSubtypesTableAnnotationComposer get subtypeId {
    final $$SolicitationSubtypesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.subtypeId,
          referencedTable: $db.solicitationSubtypes,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationSubtypesTableAnnotationComposer(
                $db: $db,
                $table: $db.solicitationSubtypes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$SolicitationPermissionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SolicitationPermissionsTable,
          SolicitationPermission,
          $$SolicitationPermissionsTableFilterComposer,
          $$SolicitationPermissionsTableOrderingComposer,
          $$SolicitationPermissionsTableAnnotationComposer,
          $$SolicitationPermissionsTableCreateCompanionBuilder,
          $$SolicitationPermissionsTableUpdateCompanionBuilder,
          (SolicitationPermission, $$SolicitationPermissionsTableReferences),
          SolicitationPermission,
          PrefetchHooks Function({bool vendedorId, bool subtypeId})
        > {
  $$SolicitationPermissionsTableTableManager(
    _$AppDatabase db,
    $SolicitationPermissionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SolicitationPermissionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SolicitationPermissionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SolicitationPermissionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vendedorId = const Value.absent(),
                Value<int> subtypeId = const Value.absent(),
                Value<bool> permitido = const Value.absent(),
              }) => SolicitationPermissionsCompanion(
                id: id,
                vendedorId: vendedorId,
                subtypeId: subtypeId,
                permitido: permitido,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vendedorId,
                required int subtypeId,
                Value<bool> permitido = const Value.absent(),
              }) => SolicitationPermissionsCompanion.insert(
                id: id,
                vendedorId: vendedorId,
                subtypeId: subtypeId,
                permitido: permitido,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SolicitationPermissionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vendedorId = false, subtypeId = false}) {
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
                    if (vendedorId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vendedorId,
                                referencedTable:
                                    $$SolicitationPermissionsTableReferences
                                        ._vendedorIdTable(db),
                                referencedColumn:
                                    $$SolicitationPermissionsTableReferences
                                        ._vendedorIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (subtypeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.subtypeId,
                                referencedTable:
                                    $$SolicitationPermissionsTableReferences
                                        ._subtypeIdTable(db),
                                referencedColumn:
                                    $$SolicitationPermissionsTableReferences
                                        ._subtypeIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$SolicitationPermissionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SolicitationPermissionsTable,
      SolicitationPermission,
      $$SolicitationPermissionsTableFilterComposer,
      $$SolicitationPermissionsTableOrderingComposer,
      $$SolicitationPermissionsTableAnnotationComposer,
      $$SolicitationPermissionsTableCreateCompanionBuilder,
      $$SolicitationPermissionsTableUpdateCompanionBuilder,
      (SolicitationPermission, $$SolicitationPermissionsTableReferences),
      SolicitationPermission,
      PrefetchHooks Function({bool vendedorId, bool subtypeId})
    >;
typedef $$SolicitationsTableCreateCompanionBuilder =
    SolicitationsCompanion Function({
      Value<int> id,
      required int vendedorId,
      required int typeId,
      required int subtypeId,
      required double valor,
      Value<String?> observacao,
      Value<int> status,
      Value<String?> notaAdmin,
      Value<int?> adminId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> approvedAt,
      Value<DateTime?> rejectedAt,
    });
typedef $$SolicitationsTableUpdateCompanionBuilder =
    SolicitationsCompanion Function({
      Value<int> id,
      Value<int> vendedorId,
      Value<int> typeId,
      Value<int> subtypeId,
      Value<double> valor,
      Value<String?> observacao,
      Value<int> status,
      Value<String?> notaAdmin,
      Value<int?> adminId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> approvedAt,
      Value<DateTime?> rejectedAt,
    });

final class $$SolicitationsTableReferences
    extends BaseReferences<_$AppDatabase, $SolicitationsTable, Solicitation> {
  $$SolicitationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsersTable _vendedorIdTable(_$AppDatabase db) => db.users.createAlias(
    $_aliasNameGenerator(db.solicitations.vendedorId, db.users.id),
  );

  $$UsersTableProcessedTableManager get vendedorId {
    final $_column = $_itemColumn<int>('vendedor_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vendedorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SolicitationTypesTable _typeIdTable(_$AppDatabase db) =>
      db.solicitationTypes.createAlias(
        $_aliasNameGenerator(db.solicitations.typeId, db.solicitationTypes.id),
      );

  $$SolicitationTypesTableProcessedTableManager get typeId {
    final $_column = $_itemColumn<int>('type_id')!;

    final manager = $$SolicitationTypesTableTableManager(
      $_db,
      $_db.solicitationTypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_typeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SolicitationSubtypesTable _subtypeIdTable(_$AppDatabase db) =>
      db.solicitationSubtypes.createAlias(
        $_aliasNameGenerator(
          db.solicitations.subtypeId,
          db.solicitationSubtypes.id,
        ),
      );

  $$SolicitationSubtypesTableProcessedTableManager get subtypeId {
    final $_column = $_itemColumn<int>('subtype_id')!;

    final manager = $$SolicitationSubtypesTableTableManager(
      $_db,
      $_db.solicitationSubtypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subtypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SolicitationsTableFilterComposer
    extends Composer<_$AppDatabase, $SolicitationsTable> {
  $$SolicitationsTableFilterComposer({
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

  ColumnFilters<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notaAdmin => $composableBuilder(
    column: $table.notaAdmin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get adminId => $composableBuilder(
    column: $table.adminId,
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

  ColumnFilters<DateTime> get approvedAt => $composableBuilder(
    column: $table.approvedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get rejectedAt => $composableBuilder(
    column: $table.rejectedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get vendedorId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendedorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SolicitationTypesTableFilterComposer get typeId {
    final $$SolicitationTypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.typeId,
      referencedTable: $db.solicitationTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationTypesTableFilterComposer(
            $db: $db,
            $table: $db.solicitationTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SolicitationSubtypesTableFilterComposer get subtypeId {
    final $$SolicitationSubtypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtypeId,
      referencedTable: $db.solicitationSubtypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationSubtypesTableFilterComposer(
            $db: $db,
            $table: $db.solicitationSubtypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SolicitationsTableOrderingComposer
    extends Composer<_$AppDatabase, $SolicitationsTable> {
  $$SolicitationsTableOrderingComposer({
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

  ColumnOrderings<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notaAdmin => $composableBuilder(
    column: $table.notaAdmin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get adminId => $composableBuilder(
    column: $table.adminId,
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

  ColumnOrderings<DateTime> get approvedAt => $composableBuilder(
    column: $table.approvedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get rejectedAt => $composableBuilder(
    column: $table.rejectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get vendedorId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendedorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SolicitationTypesTableOrderingComposer get typeId {
    final $$SolicitationTypesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.typeId,
      referencedTable: $db.solicitationTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SolicitationTypesTableOrderingComposer(
            $db: $db,
            $table: $db.solicitationTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SolicitationSubtypesTableOrderingComposer get subtypeId {
    final $$SolicitationSubtypesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.subtypeId,
          referencedTable: $db.solicitationSubtypes,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationSubtypesTableOrderingComposer(
                $db: $db,
                $table: $db.solicitationSubtypes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$SolicitationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SolicitationsTable> {
  $$SolicitationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => column,
  );

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notaAdmin =>
      $composableBuilder(column: $table.notaAdmin, builder: (column) => column);

  GeneratedColumn<int> get adminId =>
      $composableBuilder(column: $table.adminId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get approvedAt => $composableBuilder(
    column: $table.approvedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get rejectedAt => $composableBuilder(
    column: $table.rejectedAt,
    builder: (column) => column,
  );

  $$UsersTableAnnotationComposer get vendedorId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendedorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SolicitationTypesTableAnnotationComposer get typeId {
    final $$SolicitationTypesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.typeId,
          referencedTable: $db.solicitationTypes,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationTypesTableAnnotationComposer(
                $db: $db,
                $table: $db.solicitationTypes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SolicitationSubtypesTableAnnotationComposer get subtypeId {
    final $$SolicitationSubtypesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.subtypeId,
          referencedTable: $db.solicitationSubtypes,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SolicitationSubtypesTableAnnotationComposer(
                $db: $db,
                $table: $db.solicitationSubtypes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$SolicitationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SolicitationsTable,
          Solicitation,
          $$SolicitationsTableFilterComposer,
          $$SolicitationsTableOrderingComposer,
          $$SolicitationsTableAnnotationComposer,
          $$SolicitationsTableCreateCompanionBuilder,
          $$SolicitationsTableUpdateCompanionBuilder,
          (Solicitation, $$SolicitationsTableReferences),
          Solicitation,
          PrefetchHooks Function({bool vendedorId, bool typeId, bool subtypeId})
        > {
  $$SolicitationsTableTableManager(_$AppDatabase db, $SolicitationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SolicitationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SolicitationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SolicitationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vendedorId = const Value.absent(),
                Value<int> typeId = const Value.absent(),
                Value<int> subtypeId = const Value.absent(),
                Value<double> valor = const Value.absent(),
                Value<String?> observacao = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<String?> notaAdmin = const Value.absent(),
                Value<int?> adminId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> approvedAt = const Value.absent(),
                Value<DateTime?> rejectedAt = const Value.absent(),
              }) => SolicitationsCompanion(
                id: id,
                vendedorId: vendedorId,
                typeId: typeId,
                subtypeId: subtypeId,
                valor: valor,
                observacao: observacao,
                status: status,
                notaAdmin: notaAdmin,
                adminId: adminId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                approvedAt: approvedAt,
                rejectedAt: rejectedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vendedorId,
                required int typeId,
                required int subtypeId,
                required double valor,
                Value<String?> observacao = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<String?> notaAdmin = const Value.absent(),
                Value<int?> adminId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> approvedAt = const Value.absent(),
                Value<DateTime?> rejectedAt = const Value.absent(),
              }) => SolicitationsCompanion.insert(
                id: id,
                vendedorId: vendedorId,
                typeId: typeId,
                subtypeId: subtypeId,
                valor: valor,
                observacao: observacao,
                status: status,
                notaAdmin: notaAdmin,
                adminId: adminId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                approvedAt: approvedAt,
                rejectedAt: rejectedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SolicitationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({vendedorId = false, typeId = false, subtypeId = false}) {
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
                        if (vendedorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vendedorId,
                                    referencedTable:
                                        $$SolicitationsTableReferences
                                            ._vendedorIdTable(db),
                                    referencedColumn:
                                        $$SolicitationsTableReferences
                                            ._vendedorIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (typeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.typeId,
                                    referencedTable:
                                        $$SolicitationsTableReferences
                                            ._typeIdTable(db),
                                    referencedColumn:
                                        $$SolicitationsTableReferences
                                            ._typeIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (subtypeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.subtypeId,
                                    referencedTable:
                                        $$SolicitationsTableReferences
                                            ._subtypeIdTable(db),
                                    referencedColumn:
                                        $$SolicitationsTableReferences
                                            ._subtypeIdTable(db)
                                            .id,
                                  )
                                  as T;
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

typedef $$SolicitationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SolicitationsTable,
      Solicitation,
      $$SolicitationsTableFilterComposer,
      $$SolicitationsTableOrderingComposer,
      $$SolicitationsTableAnnotationComposer,
      $$SolicitationsTableCreateCompanionBuilder,
      $$SolicitationsTableUpdateCompanionBuilder,
      (Solicitation, $$SolicitationsTableReferences),
      Solicitation,
      PrefetchHooks Function({bool vendedorId, bool typeId, bool subtypeId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$ReportsTableTableManager get reports =>
      $$ReportsTableTableManager(_db, _db.reports);
  $$ReportProductsTableTableManager get reportProducts =>
      $$ReportProductsTableTableManager(_db, _db.reportProducts);
  $$ReportCategoriesTableTableManager get reportCategories =>
      $$ReportCategoriesTableTableManager(_db, _db.reportCategories);
  $$ReportEntriesTableTableManager get reportEntries =>
      $$ReportEntriesTableTableManager(_db, _db.reportEntries);
  $$ReportAttachmentsTableTableManager get reportAttachments =>
      $$ReportAttachmentsTableTableManager(_db, _db.reportAttachments);
  $$ReportRemaindersTableTableManager get reportRemainders =>
      $$ReportRemaindersTableTableManager(_db, _db.reportRemainders);
  $$ReportStatusHistoryTableTableManager get reportStatusHistory =>
      $$ReportStatusHistoryTableTableManager(_db, _db.reportStatusHistory);
  $$ProductVendorsTableTableManager get productVendors =>
      $$ProductVendorsTableTableManager(_db, _db.productVendors);
  $$SolicitationTypesTableTableManager get solicitationTypes =>
      $$SolicitationTypesTableTableManager(_db, _db.solicitationTypes);
  $$SolicitationSubtypesTableTableManager get solicitationSubtypes =>
      $$SolicitationSubtypesTableTableManager(_db, _db.solicitationSubtypes);
  $$SolicitationPermissionsTableTableManager get solicitationPermissions =>
      $$SolicitationPermissionsTableTableManager(
        _db,
        _db.solicitationPermissions,
      );
  $$SolicitationsTableTableManager get solicitations =>
      $$SolicitationsTableTableManager(_db, _db.solicitations);
}
