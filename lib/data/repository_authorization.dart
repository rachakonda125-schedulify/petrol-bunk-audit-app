import '../domain/app_role.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'subscription_repository.dart';

Future<void> requireActorPermission(
  AuthenticationRepository authentication,
  AuthenticatedSession? actor,
  AppPermission permission,
) async {
  await authentication.requirePermission(actor, permission);
  await SubscriptionRepository(
    authentication.database,
  ).requireWritablePermission(actor!, permission);
}

Future<void> verifyActorInTransaction(
  AppDatabase database,
  AuthenticatedSession actor,
  Set<AppRole> permittedRoles,
) async {
  final account = await (database.select(
    database.accounts,
  )..where((a) => a.id.equals(actor.accountId))).getSingleOrNull();
  if (account == null ||
      !account.isActive ||
      account.outletId != actor.outletId ||
      account.role != actor.role.name ||
      !permittedRoles.contains(actor.role)) {
    throw StateError(
      'This account is not authorized for this outlet operation.',
    );
  }
}
