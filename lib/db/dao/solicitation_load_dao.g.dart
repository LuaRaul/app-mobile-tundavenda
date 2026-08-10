// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'solicitation_load_dao.dart';

// ignore_for_file: type=lint
mixin _$SolicitationLoadDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $SolicitationTypesTable get solicitationTypes =>
      attachedDatabase.solicitationTypes;
  $SolicitationSubtypesTable get solicitationSubtypes =>
      attachedDatabase.solicitationSubtypes;
  $SolicitationsTable get solicitations => attachedDatabase.solicitations;
  $SolicitationLoadsTable get solicitationLoads =>
      attachedDatabase.solicitationLoads;
  SolicitationLoadDaoManager get managers => SolicitationLoadDaoManager(this);
}

class SolicitationLoadDaoManager {
  final _$SolicitationLoadDaoMixin _db;
  SolicitationLoadDaoManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db.attachedDatabase, _db.users);
  $$SolicitationTypesTableTableManager get solicitationTypes =>
      $$SolicitationTypesTableTableManager(
        _db.attachedDatabase,
        _db.solicitationTypes,
      );
  $$SolicitationSubtypesTableTableManager get solicitationSubtypes =>
      $$SolicitationSubtypesTableTableManager(
        _db.attachedDatabase,
        _db.solicitationSubtypes,
      );
  $$SolicitationsTableTableManager get solicitations =>
      $$SolicitationsTableTableManager(_db.attachedDatabase, _db.solicitations);
  $$SolicitationLoadsTableTableManager get solicitationLoads =>
      $$SolicitationLoadsTableTableManager(
        _db.attachedDatabase,
        _db.solicitationLoads,
      );
}
