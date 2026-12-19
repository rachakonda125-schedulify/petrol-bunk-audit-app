import 'app_database.dart';
import 'authentication_repository.dart';

// One shared database connection for the app.
final AppDatabase appDatabase = AppDatabase();
final AuthenticationRepository authenticationRepository =
    AuthenticationRepository(appDatabase);
