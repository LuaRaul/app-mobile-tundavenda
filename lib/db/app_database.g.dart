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
  static const VerificationMeta _vendedorIdMeta = const VerificationMeta(
    'vendedorId',
  );
  @override
  late final GeneratedColumn<int> vendedorId = GeneratedColumn<int>(
    'vendedor_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dinheiroMaoMeta = const VerificationMeta(
    'dinheiroMao',
  );
  @override
  late final GeneratedColumn<double> dinheiroMao = GeneratedColumn<double>(
    'dinheiro_mao',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tpaMeta = const VerificationMeta('tpa');
  @override
  late final GeneratedColumn<double> tpa = GeneratedColumn<double>(
    'tpa',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalCaixaMeta = const VerificationMeta(
    'totalCaixa',
  );
  @override
  late final GeneratedColumn<double> totalCaixa = GeneratedColumn<double>(
    'total_caixa',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalVendasMeta = const VerificationMeta(
    'totalVendas',
  );
  @override
  late final GeneratedColumn<double> totalVendas = GeneratedColumn<double>(
    'total_vendas',
    aliasedName,
    true,
    type: DriftSqlType.double,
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
    serverId,
    vendedorId,
    data,
    dinheiroMao,
    tpa,
    totalCaixa,
    totalVendas,
    syncStatus,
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
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('vendedor_id')) {
      context.handle(
        _vendedorIdMeta,
        vendedorId.isAcceptableOrUnknown(data['vendedor_id']!, _vendedorIdMeta),
      );
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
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
    if (data.containsKey('tpa')) {
      context.handle(
        _tpaMeta,
        tpa.isAcceptableOrUnknown(data['tpa']!, _tpaMeta),
      );
    }
    if (data.containsKey('total_caixa')) {
      context.handle(
        _totalCaixaMeta,
        totalCaixa.isAcceptableOrUnknown(data['total_caixa']!, _totalCaixaMeta),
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
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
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
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      vendedorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vendedor_id'],
      ),
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      ),
      dinheiroMao: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dinheiro_mao'],
      ),
      tpa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tpa'],
      ),
      totalCaixa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_caixa'],
      ),
      totalVendas: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_vendas'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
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
  final int? serverId;
  final int? vendedorId;
  final String? data;
  final double? dinheiroMao;
  final double? tpa;
  final double? totalCaixa;
  final double? totalVendas;
  final int syncStatus;
  final String? updatedAt;
  const Report({
    required this.id,
    this.serverId,
    this.vendedorId,
    this.data,
    this.dinheiroMao,
    this.tpa,
    this.totalCaixa,
    this.totalVendas,
    required this.syncStatus,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || vendedorId != null) {
      map['vendedor_id'] = Variable<int>(vendedorId);
    }
    if (!nullToAbsent || data != null) {
      map['data'] = Variable<String>(data);
    }
    if (!nullToAbsent || dinheiroMao != null) {
      map['dinheiro_mao'] = Variable<double>(dinheiroMao);
    }
    if (!nullToAbsent || tpa != null) {
      map['tpa'] = Variable<double>(tpa);
    }
    if (!nullToAbsent || totalCaixa != null) {
      map['total_caixa'] = Variable<double>(totalCaixa);
    }
    if (!nullToAbsent || totalVendas != null) {
      map['total_vendas'] = Variable<double>(totalVendas);
    }
    map['sync_status'] = Variable<int>(syncStatus);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  ReportsCompanion toCompanion(bool nullToAbsent) {
    return ReportsCompanion(
      id: Value(id),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      vendedorId: vendedorId == null && nullToAbsent
          ? const Value.absent()
          : Value(vendedorId),
      data: data == null && nullToAbsent ? const Value.absent() : Value(data),
      dinheiroMao: dinheiroMao == null && nullToAbsent
          ? const Value.absent()
          : Value(dinheiroMao),
      tpa: tpa == null && nullToAbsent ? const Value.absent() : Value(tpa),
      totalCaixa: totalCaixa == null && nullToAbsent
          ? const Value.absent()
          : Value(totalCaixa),
      totalVendas: totalVendas == null && nullToAbsent
          ? const Value.absent()
          : Value(totalVendas),
      syncStatus: Value(syncStatus),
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
      serverId: serializer.fromJson<int?>(json['serverId']),
      vendedorId: serializer.fromJson<int?>(json['vendedorId']),
      data: serializer.fromJson<String?>(json['data']),
      dinheiroMao: serializer.fromJson<double?>(json['dinheiroMao']),
      tpa: serializer.fromJson<double?>(json['tpa']),
      totalCaixa: serializer.fromJson<double?>(json['totalCaixa']),
      totalVendas: serializer.fromJson<double?>(json['totalVendas']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'serverId': serializer.toJson<int?>(serverId),
      'vendedorId': serializer.toJson<int?>(vendedorId),
      'data': serializer.toJson<String?>(data),
      'dinheiroMao': serializer.toJson<double?>(dinheiroMao),
      'tpa': serializer.toJson<double?>(tpa),
      'totalCaixa': serializer.toJson<double?>(totalCaixa),
      'totalVendas': serializer.toJson<double?>(totalVendas),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  Report copyWith({
    int? id,
    Value<int?> serverId = const Value.absent(),
    Value<int?> vendedorId = const Value.absent(),
    Value<String?> data = const Value.absent(),
    Value<double?> dinheiroMao = const Value.absent(),
    Value<double?> tpa = const Value.absent(),
    Value<double?> totalCaixa = const Value.absent(),
    Value<double?> totalVendas = const Value.absent(),
    int? syncStatus,
    Value<String?> updatedAt = const Value.absent(),
  }) => Report(
    id: id ?? this.id,
    serverId: serverId.present ? serverId.value : this.serverId,
    vendedorId: vendedorId.present ? vendedorId.value : this.vendedorId,
    data: data.present ? data.value : this.data,
    dinheiroMao: dinheiroMao.present ? dinheiroMao.value : this.dinheiroMao,
    tpa: tpa.present ? tpa.value : this.tpa,
    totalCaixa: totalCaixa.present ? totalCaixa.value : this.totalCaixa,
    totalVendas: totalVendas.present ? totalVendas.value : this.totalVendas,
    syncStatus: syncStatus ?? this.syncStatus,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  Report copyWithCompanion(ReportsCompanion data) {
    return Report(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      vendedorId: data.vendedorId.present
          ? data.vendedorId.value
          : this.vendedorId,
      data: data.data.present ? data.data.value : this.data,
      dinheiroMao: data.dinheiroMao.present
          ? data.dinheiroMao.value
          : this.dinheiroMao,
      tpa: data.tpa.present ? data.tpa.value : this.tpa,
      totalCaixa: data.totalCaixa.present
          ? data.totalCaixa.value
          : this.totalCaixa,
      totalVendas: data.totalVendas.present
          ? data.totalVendas.value
          : this.totalVendas,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Report(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('vendedorId: $vendedorId, ')
          ..write('data: $data, ')
          ..write('dinheiroMao: $dinheiroMao, ')
          ..write('tpa: $tpa, ')
          ..write('totalCaixa: $totalCaixa, ')
          ..write('totalVendas: $totalVendas, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverId,
    vendedorId,
    data,
    dinheiroMao,
    tpa,
    totalCaixa,
    totalVendas,
    syncStatus,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Report &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.vendedorId == this.vendedorId &&
          other.data == this.data &&
          other.dinheiroMao == this.dinheiroMao &&
          other.tpa == this.tpa &&
          other.totalCaixa == this.totalCaixa &&
          other.totalVendas == this.totalVendas &&
          other.syncStatus == this.syncStatus &&
          other.updatedAt == this.updatedAt);
}

class ReportsCompanion extends UpdateCompanion<Report> {
  final Value<int> id;
  final Value<int?> serverId;
  final Value<int?> vendedorId;
  final Value<String?> data;
  final Value<double?> dinheiroMao;
  final Value<double?> tpa;
  final Value<double?> totalCaixa;
  final Value<double?> totalVendas;
  final Value<int> syncStatus;
  final Value<String?> updatedAt;
  const ReportsCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.vendedorId = const Value.absent(),
    this.data = const Value.absent(),
    this.dinheiroMao = const Value.absent(),
    this.tpa = const Value.absent(),
    this.totalCaixa = const Value.absent(),
    this.totalVendas = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ReportsCompanion.insert({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.vendedorId = const Value.absent(),
    this.data = const Value.absent(),
    this.dinheiroMao = const Value.absent(),
    this.tpa = const Value.absent(),
    this.totalCaixa = const Value.absent(),
    this.totalVendas = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<Report> custom({
    Expression<int>? id,
    Expression<int>? serverId,
    Expression<int>? vendedorId,
    Expression<String>? data,
    Expression<double>? dinheiroMao,
    Expression<double>? tpa,
    Expression<double>? totalCaixa,
    Expression<double>? totalVendas,
    Expression<int>? syncStatus,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (vendedorId != null) 'vendedor_id': vendedorId,
      if (data != null) 'data': data,
      if (dinheiroMao != null) 'dinheiro_mao': dinheiroMao,
      if (tpa != null) 'tpa': tpa,
      if (totalCaixa != null) 'total_caixa': totalCaixa,
      if (totalVendas != null) 'total_vendas': totalVendas,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ReportsCompanion copyWith({
    Value<int>? id,
    Value<int?>? serverId,
    Value<int?>? vendedorId,
    Value<String?>? data,
    Value<double?>? dinheiroMao,
    Value<double?>? tpa,
    Value<double?>? totalCaixa,
    Value<double?>? totalVendas,
    Value<int>? syncStatus,
    Value<String?>? updatedAt,
  }) {
    return ReportsCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      vendedorId: vendedorId ?? this.vendedorId,
      data: data ?? this.data,
      dinheiroMao: dinheiroMao ?? this.dinheiroMao,
      tpa: tpa ?? this.tpa,
      totalCaixa: totalCaixa ?? this.totalCaixa,
      totalVendas: totalVendas ?? this.totalVendas,
      syncStatus: syncStatus ?? this.syncStatus,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (vendedorId.present) {
      map['vendedor_id'] = Variable<int>(vendedorId.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (dinheiroMao.present) {
      map['dinheiro_mao'] = Variable<double>(dinheiroMao.value);
    }
    if (tpa.present) {
      map['tpa'] = Variable<double>(tpa.value);
    }
    if (totalCaixa.present) {
      map['total_caixa'] = Variable<double>(totalCaixa.value);
    }
    if (totalVendas.present) {
      map['total_vendas'] = Variable<double>(totalVendas.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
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
          ..write('serverId: $serverId, ')
          ..write('vendedorId: $vendedorId, ')
          ..write('data: $data, ')
          ..write('dinheiroMao: $dinheiroMao, ')
          ..write('tpa: $tpa, ')
          ..write('totalCaixa: $totalCaixa, ')
          ..write('totalVendas: $totalVendas, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ReportItemsTable extends ReportItems
    with TableInfo<$ReportItemsTable, ReportItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportItemsTable(this.attachedDatabase, [this._alias]);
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
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _produtoIdMeta = const VerificationMeta(
    'produtoId',
  );
  @override
  late final GeneratedColumn<int> produtoId = GeneratedColumn<int>(
    'produto_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _valorVendidoMeta = const VerificationMeta(
    'valorVendido',
  );
  @override
  late final GeneratedColumn<double> valorVendido = GeneratedColumn<double>(
    'valor_vendido',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lucroMeta = const VerificationMeta('lucro');
  @override
  late final GeneratedColumn<double> lucro = GeneratedColumn<double>(
    'lucro',
    aliasedName,
    true,
    type: DriftSqlType.double,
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
    reportId,
    produtoId,
    entrada,
    resto,
    saida,
    valorVendido,
    lucro,
    syncStatus,
    serverId,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'report_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportItem> instance, {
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
    }
    if (data.containsKey('produto_id')) {
      context.handle(
        _produtoIdMeta,
        produtoId.isAcceptableOrUnknown(data['produto_id']!, _produtoIdMeta),
      );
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
    if (data.containsKey('valor_vendido')) {
      context.handle(
        _valorVendidoMeta,
        valorVendido.isAcceptableOrUnknown(
          data['valor_vendido']!,
          _valorVendidoMeta,
        ),
      );
    }
    if (data.containsKey('lucro')) {
      context.handle(
        _lucroMeta,
        lucro.isAcceptableOrUnknown(data['lucro']!, _lucroMeta),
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
  ReportItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reportId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}report_id'],
      ),
      produtoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}produto_id'],
      ),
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
      valorVendido: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor_vendido'],
      ),
      lucro: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lucro'],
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
  $ReportItemsTable createAlias(String alias) {
    return $ReportItemsTable(attachedDatabase, alias);
  }
}

class ReportItem extends DataClass implements Insertable<ReportItem> {
  final int id;
  final int? reportId;
  final int? produtoId;
  final int entrada;
  final int resto;
  final int saida;
  final double? valorVendido;
  final double? lucro;
  final int syncStatus;
  final int? serverId;
  final String? updatedAt;
  const ReportItem({
    required this.id,
    this.reportId,
    this.produtoId,
    required this.entrada,
    required this.resto,
    required this.saida,
    this.valorVendido,
    this.lucro,
    required this.syncStatus,
    this.serverId,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || reportId != null) {
      map['report_id'] = Variable<int>(reportId);
    }
    if (!nullToAbsent || produtoId != null) {
      map['produto_id'] = Variable<int>(produtoId);
    }
    map['entrada'] = Variable<int>(entrada);
    map['resto'] = Variable<int>(resto);
    map['saida'] = Variable<int>(saida);
    if (!nullToAbsent || valorVendido != null) {
      map['valor_vendido'] = Variable<double>(valorVendido);
    }
    if (!nullToAbsent || lucro != null) {
      map['lucro'] = Variable<double>(lucro);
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

  ReportItemsCompanion toCompanion(bool nullToAbsent) {
    return ReportItemsCompanion(
      id: Value(id),
      reportId: reportId == null && nullToAbsent
          ? const Value.absent()
          : Value(reportId),
      produtoId: produtoId == null && nullToAbsent
          ? const Value.absent()
          : Value(produtoId),
      entrada: Value(entrada),
      resto: Value(resto),
      saida: Value(saida),
      valorVendido: valorVendido == null && nullToAbsent
          ? const Value.absent()
          : Value(valorVendido),
      lucro: lucro == null && nullToAbsent
          ? const Value.absent()
          : Value(lucro),
      syncStatus: Value(syncStatus),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory ReportItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportItem(
      id: serializer.fromJson<int>(json['id']),
      reportId: serializer.fromJson<int?>(json['reportId']),
      produtoId: serializer.fromJson<int?>(json['produtoId']),
      entrada: serializer.fromJson<int>(json['entrada']),
      resto: serializer.fromJson<int>(json['resto']),
      saida: serializer.fromJson<int>(json['saida']),
      valorVendido: serializer.fromJson<double?>(json['valorVendido']),
      lucro: serializer.fromJson<double?>(json['lucro']),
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
      'reportId': serializer.toJson<int?>(reportId),
      'produtoId': serializer.toJson<int?>(produtoId),
      'entrada': serializer.toJson<int>(entrada),
      'resto': serializer.toJson<int>(resto),
      'saida': serializer.toJson<int>(saida),
      'valorVendido': serializer.toJson<double?>(valorVendido),
      'lucro': serializer.toJson<double?>(lucro),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'serverId': serializer.toJson<int?>(serverId),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  ReportItem copyWith({
    int? id,
    Value<int?> reportId = const Value.absent(),
    Value<int?> produtoId = const Value.absent(),
    int? entrada,
    int? resto,
    int? saida,
    Value<double?> valorVendido = const Value.absent(),
    Value<double?> lucro = const Value.absent(),
    int? syncStatus,
    Value<int?> serverId = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
  }) => ReportItem(
    id: id ?? this.id,
    reportId: reportId.present ? reportId.value : this.reportId,
    produtoId: produtoId.present ? produtoId.value : this.produtoId,
    entrada: entrada ?? this.entrada,
    resto: resto ?? this.resto,
    saida: saida ?? this.saida,
    valorVendido: valorVendido.present ? valorVendido.value : this.valorVendido,
    lucro: lucro.present ? lucro.value : this.lucro,
    syncStatus: syncStatus ?? this.syncStatus,
    serverId: serverId.present ? serverId.value : this.serverId,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  ReportItem copyWithCompanion(ReportItemsCompanion data) {
    return ReportItem(
      id: data.id.present ? data.id.value : this.id,
      reportId: data.reportId.present ? data.reportId.value : this.reportId,
      produtoId: data.produtoId.present ? data.produtoId.value : this.produtoId,
      entrada: data.entrada.present ? data.entrada.value : this.entrada,
      resto: data.resto.present ? data.resto.value : this.resto,
      saida: data.saida.present ? data.saida.value : this.saida,
      valorVendido: data.valorVendido.present
          ? data.valorVendido.value
          : this.valorVendido,
      lucro: data.lucro.present ? data.lucro.value : this.lucro,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportItem(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('produtoId: $produtoId, ')
          ..write('entrada: $entrada, ')
          ..write('resto: $resto, ')
          ..write('saida: $saida, ')
          ..write('valorVendido: $valorVendido, ')
          ..write('lucro: $lucro, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverId: $serverId, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    reportId,
    produtoId,
    entrada,
    resto,
    saida,
    valorVendido,
    lucro,
    syncStatus,
    serverId,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportItem &&
          other.id == this.id &&
          other.reportId == this.reportId &&
          other.produtoId == this.produtoId &&
          other.entrada == this.entrada &&
          other.resto == this.resto &&
          other.saida == this.saida &&
          other.valorVendido == this.valorVendido &&
          other.lucro == this.lucro &&
          other.syncStatus == this.syncStatus &&
          other.serverId == this.serverId &&
          other.updatedAt == this.updatedAt);
}

class ReportItemsCompanion extends UpdateCompanion<ReportItem> {
  final Value<int> id;
  final Value<int?> reportId;
  final Value<int?> produtoId;
  final Value<int> entrada;
  final Value<int> resto;
  final Value<int> saida;
  final Value<double?> valorVendido;
  final Value<double?> lucro;
  final Value<int> syncStatus;
  final Value<int?> serverId;
  final Value<String?> updatedAt;
  const ReportItemsCompanion({
    this.id = const Value.absent(),
    this.reportId = const Value.absent(),
    this.produtoId = const Value.absent(),
    this.entrada = const Value.absent(),
    this.resto = const Value.absent(),
    this.saida = const Value.absent(),
    this.valorVendido = const Value.absent(),
    this.lucro = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.serverId = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ReportItemsCompanion.insert({
    this.id = const Value.absent(),
    this.reportId = const Value.absent(),
    this.produtoId = const Value.absent(),
    this.entrada = const Value.absent(),
    this.resto = const Value.absent(),
    this.saida = const Value.absent(),
    this.valorVendido = const Value.absent(),
    this.lucro = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.serverId = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<ReportItem> custom({
    Expression<int>? id,
    Expression<int>? reportId,
    Expression<int>? produtoId,
    Expression<int>? entrada,
    Expression<int>? resto,
    Expression<int>? saida,
    Expression<double>? valorVendido,
    Expression<double>? lucro,
    Expression<int>? syncStatus,
    Expression<int>? serverId,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reportId != null) 'report_id': reportId,
      if (produtoId != null) 'produto_id': produtoId,
      if (entrada != null) 'entrada': entrada,
      if (resto != null) 'resto': resto,
      if (saida != null) 'saida': saida,
      if (valorVendido != null) 'valor_vendido': valorVendido,
      if (lucro != null) 'lucro': lucro,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (serverId != null) 'server_id': serverId,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ReportItemsCompanion copyWith({
    Value<int>? id,
    Value<int?>? reportId,
    Value<int?>? produtoId,
    Value<int>? entrada,
    Value<int>? resto,
    Value<int>? saida,
    Value<double?>? valorVendido,
    Value<double?>? lucro,
    Value<int>? syncStatus,
    Value<int?>? serverId,
    Value<String?>? updatedAt,
  }) {
    return ReportItemsCompanion(
      id: id ?? this.id,
      reportId: reportId ?? this.reportId,
      produtoId: produtoId ?? this.produtoId,
      entrada: entrada ?? this.entrada,
      resto: resto ?? this.resto,
      saida: saida ?? this.saida,
      valorVendido: valorVendido ?? this.valorVendido,
      lucro: lucro ?? this.lucro,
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
    if (reportId.present) {
      map['report_id'] = Variable<int>(reportId.value);
    }
    if (produtoId.present) {
      map['produto_id'] = Variable<int>(produtoId.value);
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
    if (valorVendido.present) {
      map['valor_vendido'] = Variable<double>(valorVendido.value);
    }
    if (lucro.present) {
      map['lucro'] = Variable<double>(lucro.value);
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
    return (StringBuffer('ReportItemsCompanion(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('produtoId: $produtoId, ')
          ..write('entrada: $entrada, ')
          ..write('resto: $resto, ')
          ..write('saida: $saida, ')
          ..write('valorVendido: $valorVendido, ')
          ..write('lucro: $lucro, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('serverId: $serverId, ')
          ..write('updatedAt: $updatedAt')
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
  late final $ReportItemsTable reportItems = $ReportItemsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    users,
    products,
    reports,
    reportItems,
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
          (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
          User,
          PrefetchHooks Function()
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
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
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
      (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
      User,
      PrefetchHooks Function()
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
      Value<int?> serverId,
      Value<int?> vendedorId,
      Value<String?> data,
      Value<double?> dinheiroMao,
      Value<double?> tpa,
      Value<double?> totalCaixa,
      Value<double?> totalVendas,
      Value<int> syncStatus,
      Value<String?> updatedAt,
    });
typedef $$ReportsTableUpdateCompanionBuilder =
    ReportsCompanion Function({
      Value<int> id,
      Value<int?> serverId,
      Value<int?> vendedorId,
      Value<String?> data,
      Value<double?> dinheiroMao,
      Value<double?> tpa,
      Value<double?> totalCaixa,
      Value<double?> totalVendas,
      Value<int> syncStatus,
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

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vendedorId => $composableBuilder(
    column: $table.vendedorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dinheiroMao => $composableBuilder(
    column: $table.dinheiroMao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tpa => $composableBuilder(
    column: $table.tpa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalCaixa => $composableBuilder(
    column: $table.totalCaixa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalVendas => $composableBuilder(
    column: $table.totalVendas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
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

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vendedorId => $composableBuilder(
    column: $table.vendedorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dinheiroMao => $composableBuilder(
    column: $table.dinheiroMao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tpa => $composableBuilder(
    column: $table.tpa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalCaixa => $composableBuilder(
    column: $table.totalCaixa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalVendas => $composableBuilder(
    column: $table.totalVendas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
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

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<int> get vendedorId => $composableBuilder(
    column: $table.vendedorId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<double> get dinheiroMao => $composableBuilder(
    column: $table.dinheiroMao,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tpa =>
      $composableBuilder(column: $table.tpa, builder: (column) => column);

  GeneratedColumn<double> get totalCaixa => $composableBuilder(
    column: $table.totalCaixa,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalVendas => $composableBuilder(
    column: $table.totalVendas,
    builder: (column) => column,
  );

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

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
                Value<int?> serverId = const Value.absent(),
                Value<int?> vendedorId = const Value.absent(),
                Value<String?> data = const Value.absent(),
                Value<double?> dinheiroMao = const Value.absent(),
                Value<double?> tpa = const Value.absent(),
                Value<double?> totalCaixa = const Value.absent(),
                Value<double?> totalVendas = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => ReportsCompanion(
                id: id,
                serverId: serverId,
                vendedorId: vendedorId,
                data: data,
                dinheiroMao: dinheiroMao,
                tpa: tpa,
                totalCaixa: totalCaixa,
                totalVendas: totalVendas,
                syncStatus: syncStatus,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<int?> vendedorId = const Value.absent(),
                Value<String?> data = const Value.absent(),
                Value<double?> dinheiroMao = const Value.absent(),
                Value<double?> tpa = const Value.absent(),
                Value<double?> totalCaixa = const Value.absent(),
                Value<double?> totalVendas = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => ReportsCompanion.insert(
                id: id,
                serverId: serverId,
                vendedorId: vendedorId,
                data: data,
                dinheiroMao: dinheiroMao,
                tpa: tpa,
                totalCaixa: totalCaixa,
                totalVendas: totalVendas,
                syncStatus: syncStatus,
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
typedef $$ReportItemsTableCreateCompanionBuilder =
    ReportItemsCompanion Function({
      Value<int> id,
      Value<int?> reportId,
      Value<int?> produtoId,
      Value<int> entrada,
      Value<int> resto,
      Value<int> saida,
      Value<double?> valorVendido,
      Value<double?> lucro,
      Value<int> syncStatus,
      Value<int?> serverId,
      Value<String?> updatedAt,
    });
typedef $$ReportItemsTableUpdateCompanionBuilder =
    ReportItemsCompanion Function({
      Value<int> id,
      Value<int?> reportId,
      Value<int?> produtoId,
      Value<int> entrada,
      Value<int> resto,
      Value<int> saida,
      Value<double?> valorVendido,
      Value<double?> lucro,
      Value<int> syncStatus,
      Value<int?> serverId,
      Value<String?> updatedAt,
    });

class $$ReportItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ReportItemsTable> {
  $$ReportItemsTableFilterComposer({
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

  ColumnFilters<int> get produtoId => $composableBuilder(
    column: $table.produtoId,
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

  ColumnFilters<double> get valorVendido => $composableBuilder(
    column: $table.valorVendido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lucro => $composableBuilder(
    column: $table.lucro,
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
}

class $$ReportItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportItemsTable> {
  $$ReportItemsTableOrderingComposer({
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

  ColumnOrderings<int> get produtoId => $composableBuilder(
    column: $table.produtoId,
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

  ColumnOrderings<double> get valorVendido => $composableBuilder(
    column: $table.valorVendido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lucro => $composableBuilder(
    column: $table.lucro,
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

class $$ReportItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportItemsTable> {
  $$ReportItemsTableAnnotationComposer({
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

  GeneratedColumn<int> get produtoId =>
      $composableBuilder(column: $table.produtoId, builder: (column) => column);

  GeneratedColumn<int> get entrada =>
      $composableBuilder(column: $table.entrada, builder: (column) => column);

  GeneratedColumn<int> get resto =>
      $composableBuilder(column: $table.resto, builder: (column) => column);

  GeneratedColumn<int> get saida =>
      $composableBuilder(column: $table.saida, builder: (column) => column);

  GeneratedColumn<double> get valorVendido => $composableBuilder(
    column: $table.valorVendido,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lucro =>
      $composableBuilder(column: $table.lucro, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ReportItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportItemsTable,
          ReportItem,
          $$ReportItemsTableFilterComposer,
          $$ReportItemsTableOrderingComposer,
          $$ReportItemsTableAnnotationComposer,
          $$ReportItemsTableCreateCompanionBuilder,
          $$ReportItemsTableUpdateCompanionBuilder,
          (
            ReportItem,
            BaseReferences<_$AppDatabase, $ReportItemsTable, ReportItem>,
          ),
          ReportItem,
          PrefetchHooks Function()
        > {
  $$ReportItemsTableTableManager(_$AppDatabase db, $ReportItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> reportId = const Value.absent(),
                Value<int?> produtoId = const Value.absent(),
                Value<int> entrada = const Value.absent(),
                Value<int> resto = const Value.absent(),
                Value<int> saida = const Value.absent(),
                Value<double?> valorVendido = const Value.absent(),
                Value<double?> lucro = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => ReportItemsCompanion(
                id: id,
                reportId: reportId,
                produtoId: produtoId,
                entrada: entrada,
                resto: resto,
                saida: saida,
                valorVendido: valorVendido,
                lucro: lucro,
                syncStatus: syncStatus,
                serverId: serverId,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> reportId = const Value.absent(),
                Value<int?> produtoId = const Value.absent(),
                Value<int> entrada = const Value.absent(),
                Value<int> resto = const Value.absent(),
                Value<int> saida = const Value.absent(),
                Value<double?> valorVendido = const Value.absent(),
                Value<double?> lucro = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
              }) => ReportItemsCompanion.insert(
                id: id,
                reportId: reportId,
                produtoId: produtoId,
                entrada: entrada,
                resto: resto,
                saida: saida,
                valorVendido: valorVendido,
                lucro: lucro,
                syncStatus: syncStatus,
                serverId: serverId,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReportItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportItemsTable,
      ReportItem,
      $$ReportItemsTableFilterComposer,
      $$ReportItemsTableOrderingComposer,
      $$ReportItemsTableAnnotationComposer,
      $$ReportItemsTableCreateCompanionBuilder,
      $$ReportItemsTableUpdateCompanionBuilder,
      (
        ReportItem,
        BaseReferences<_$AppDatabase, $ReportItemsTable, ReportItem>,
      ),
      ReportItem,
      PrefetchHooks Function()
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
  $$ReportItemsTableTableManager get reportItems =>
      $$ReportItemsTableTableManager(_db, _db.reportItems);
}
