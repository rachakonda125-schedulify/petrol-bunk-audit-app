import 'dart:io';

import 'package:schedulify_backend/api_server.dart';

Future<void> main(List<String> args) async {
  final port = int.parse(Platform.environment['PORT'] ?? '8080');
  final server = await ApiServer.bind(
    address: InternetAddress.anyIPv4,
    port: port,
    databasePath: Platform.environment['SCHEDULIFY_DB'] ?? 'schedulify_backend.sqlite',
    env: Platform.environment,
  );
  stdout.writeln('Schedulify API listening on ${server.port}');
}
