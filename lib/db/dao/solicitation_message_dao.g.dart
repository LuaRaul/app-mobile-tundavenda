// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'solicitation_message_dao.dart';

// ignore_for_file: type=lint
mixin _$SolicitationMessageDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $SolicitationTypesTable get solicitationTypes =>
      attachedDatabase.solicitationTypes;
  $SolicitationSubtypesTable get solicitationSubtypes =>
      attachedDatabase.solicitationSubtypes;
  $SolicitationsTable get solicitations => attachedDatabase.solicitations;
  $SolicitationMessagesTable get solicitationMessages =>
      attachedDatabase.solicitationMessages;
  SolicitationMessageDaoManager get managers =>
      SolicitationMessageDaoManager(this);
}

class SolicitationMessageDaoManager {
  final _$SolicitationMessageDaoMixin _db;
  SolicitationMessageDaoManager(this._db);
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
  $$SolicitationMessagesTableTableManager get solicitationMessages =>
      $$SolicitationMessagesTableTableManager(
        _db.attachedDatabase,
        _db.solicitationMessages,
      );
}
