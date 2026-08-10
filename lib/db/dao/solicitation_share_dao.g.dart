// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'solicitation_share_dao.dart';

// ignore_for_file: type=lint
mixin _$SolicitationShareDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $SolicitationTypesTable get solicitationTypes =>
      attachedDatabase.solicitationTypes;
  $SolicitationSubtypesTable get solicitationSubtypes =>
      attachedDatabase.solicitationSubtypes;
  $SolicitationsTable get solicitations => attachedDatabase.solicitations;
  $SolicitationSharesTable get solicitationShares =>
      attachedDatabase.solicitationShares;
  SolicitationShareDaoManager get managers => SolicitationShareDaoManager(this);
}

class SolicitationShareDaoManager {
  final _$SolicitationShareDaoMixin _db;
  SolicitationShareDaoManager(this._db);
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
  $$SolicitationSharesTableTableManager get solicitationShares =>
      $$SolicitationSharesTableTableManager(
        _db.attachedDatabase,
        _db.solicitationShares,
      );
}
