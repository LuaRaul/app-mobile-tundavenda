import 'package:get_it/get_it.dart';
import 'package:meu_app/controllers/share_session_controller.dart';

import 'package:meu_app/db/app_database.dart';

// DAOs
import 'package:meu_app/db/dao/solicitation_dao.dart';
import 'package:meu_app/db/dao/solicitation_message_dao.dart';
import 'package:meu_app/db/dao/solicitation_load_dao.dart';
import 'package:meu_app/db/dao/solicitation_audit_dao.dart';
import 'package:meu_app/db/dao/solicitation_response_dao.dart';
import 'package:meu_app/db/dao/solicitation_share_dao.dart';

// Repositories
import 'package:meu_app/repositories/solicitation_repository.dart';
import 'package:meu_app/repositories/solicitation_message_repository.dart';
import 'package:meu_app/repositories/solicitation_load_repository.dart';
import 'package:meu_app/repositories/solicitation_audit_repository.dart';
import 'package:meu_app/repositories/solicitation_response_repository.dart';
import 'package:meu_app/repositories/solicitation_share_repository.dart';
import 'package:meu_app/services/admin_request_history_service.dart';
import 'package:meu_app/services/admin_requests_service.dart';

// Services
import 'package:meu_app/services/audit_service.dart';
import 'package:meu_app/services/chat_service.dart';
import 'package:meu_app/services/partial_load_service.dart';
import 'package:meu_app/services/approval_service.dart';
import 'package:meu_app/services/response_service.dart';
import 'package:meu_app/services/share_service.dart';

final GetIt locator = GetIt.instance;

Future<void> setupLocator() async {
  //====================================================
  // DATABASE
  //====================================================

  if (locator.isRegistered<AppDatabase>()) {
    return;
  }
  locator.registerLazySingleton<AppDatabase>(() => AppDatabase());
  //====================================================
  // DAO
  //====================================================

  locator.registerLazySingleton<SolicitationDao>(
    () => SolicitationDao(locator<AppDatabase>()),
  );

  locator.registerLazySingleton<SolicitationMessageDao>(
    () => SolicitationMessageDao(locator<AppDatabase>()),
  );

  locator.registerLazySingleton<SolicitationLoadDao>(
    () => SolicitationLoadDao(locator<AppDatabase>()),
  );

  locator.registerLazySingleton<SolicitationAuditDao>(
    () => SolicitationAuditDao(locator<AppDatabase>()),
  );

  locator.registerLazySingleton<SolicitationShareDao>(
    () => SolicitationShareDao(locator<AppDatabase>()),
  );
  locator.registerLazySingleton<SolicitationResponseDao>(
    () => SolicitationResponseDao(locator<AppDatabase>()),
  );
  //====================================================
  // REPOSITORIES
  //====================================================

  locator.registerLazySingleton(
    () => SolicitationRepository(locator<SolicitationDao>()),
  );

  locator.registerLazySingleton(
    () => SolicitationMessageRepository(locator<SolicitationMessageDao>()),
  );

  locator.registerLazySingleton(
    () => SolicitationLoadRepository(locator<SolicitationLoadDao>()),
  );

  locator.registerLazySingleton(
    () => SolicitationAuditRepository(locator<SolicitationAuditDao>()),
  );

  locator.registerLazySingleton(
    () => SolicitationShareRepository(locator<SolicitationShareDao>()),
  );
  locator.registerLazySingleton(
    () => SolicitationResponseRepository(locator<SolicitationResponseDao>()),
  );
  //====================================================
  // SERVICES
  //====================================================

  locator.registerFactory(() => ShareSessionController());
  locator.registerLazySingleton(
    () => AuditService(locator<SolicitationAuditRepository>()),
  );

  locator.registerLazySingleton(
    () => ChatService(
      locator<SolicitationMessageRepository>(),
      locator<AuditService>(),
    ),
  );

  locator.registerLazySingleton(
    () => PartialLoadService(
      locator<AppDatabase>(),
      locator<SolicitationRepository>(),
      locator<SolicitationLoadRepository>(),
      locator<AuditService>(),
      locator<ResponseService>(),
    ),
  );
  locator.registerLazySingleton(
    () => ResponseService(
      locator<SolicitationResponseRepository>(),
      locator<AuditService>(),
    ),
  );
  locator.registerLazySingleton(
    () => ApprovalService(
      locator<AppDatabase>(),
      locator<SolicitationRepository>(),
      locator<AuditService>(),
      locator<ResponseService>(),
    ),
  );

  locator.registerLazySingleton<ShareService>(
    () => ShareService(
      locator<SolicitationShareRepository>(),
      locator<SolicitationResponseRepository>(),
      locator<AuditService>(),
    ),
  );
  locator.registerLazySingleton<AdminRequestsService>(
    () => AdminRequestsService(locator<AppDatabase>()),
  );
  locator.registerLazySingleton<AdminRequestHistoryService>(
    () => AdminRequestHistoryService(
      database: locator<AppDatabase>(),
      solicitationRepository: locator<SolicitationRepository>(),
      responseRepository: locator<SolicitationResponseRepository>(),
      loadRepository: locator<SolicitationLoadRepository>(),
      shareRepository: locator<SolicitationShareRepository>(),
      auditRepository: locator<SolicitationAuditRepository>(),
    ),
  );
}
