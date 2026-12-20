import 'report_download_stub.dart'
    if (dart.library.html) 'report_download_web.dart';

void downloadTextFile(String filename, String contents) {
  downloadTextFileImpl(filename, contents);
}
