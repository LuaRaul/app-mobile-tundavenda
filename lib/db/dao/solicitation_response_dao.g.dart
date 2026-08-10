// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'solicitation_response_dao.dart';

// ignore_for_file: type=lint
mixin _$SolicitationResponseDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $SolicitationTypesTable get solicitationTypes =>
      attachedDatabase.solicitationTypes;
  $SolicitationSubtypesTable get solicitationSubtypes =>
      attachedDatabase.solicitationSubtypes;
  $SolicitationsTable get solicitations => attachedDatabase.solicitations;
  $SolicitationResponsesTable get solicitationResponses =>
      attachedDatabase.solicitationResponses;
  SolicitationResponseDaoManager get managers =>
      SolicitationResponseDaoManager(this);
}

class SolicitationResponseDaoManager {
  final _$SolicitationResponseDaoMixin _db;
  SolicitationResponseDaoManager(this._db);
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
  $$SolicitationResponsesTableTableManager get solicitationResponses =>
      $$SolicitationResponsesTableTableManager(
        _db.attachedDatabase,
        _db.solicitationResponses,
      );
}
