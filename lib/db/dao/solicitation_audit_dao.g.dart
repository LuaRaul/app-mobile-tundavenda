// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'solicitation_audit_dao.dart';

// ignore_for_file: type=lint
mixin _$SolicitationAuditDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $SolicitationTypesTable get solicitationTypes =>
      attachedDatabase.solicitationTypes;
  $SolicitationSubtypesTable get solicitationSubtypes =>
      attachedDatabase.solicitationSubtypes;
  $SolicitationsTable get solicitations => attachedDatabase.solicitations;
  $SolicitationAuditsTable get solicitationAudits =>
      attachedDatabase.solicitationAudits;
  SolicitationAuditDaoManager get managers => SolicitationAuditDaoManager(this);
}

class SolicitationAuditDaoManager {
  final _$SolicitationAuditDaoMixin _db;
  SolicitationAuditDaoManager(this._db);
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
  $$SolicitationAuditsTableTableManager get solicitationAudits =>
      $$SolicitationAuditsTableTableManager(
        _db.attachedDatabase,
        _db.solicitationAudits,
      );
}
