import 'dart:io';

/// Progressive load-test harness. Live capacity remains unverified until this
/// script is executed against a deployed staging API.
Future<void> main(List<String> args) async {
  final base = args.isEmpty ? 'http://127.0.0.1:8080' : args.first;
  for (final concurrency in [100, 500, 1000, 5000, 10000]) {
    final started = DateTime.now();
    var success = 0;
    var failure = 0;
    await Future.wait(
      List.generate(concurrency, (_) async {
        try {
          final client = HttpClient();
          final request = await client.getUrl(Uri.parse('$base/api/v1/health'));
          final response = await request.close();
          if (response.statusCode == 200) {
            success++;
          } else {
            failure++;
          }
          client.close();
        } catch (_) {
          failure++;
        }
      }),
    );
    stdout.writeln(
      'concurrency=$concurrency success=$success failure=$failure elapsedMs=${DateTime.now().difference(started).inMilliseconds}',
    );
  }
}
