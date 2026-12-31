import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'database_constants.dart';

Future<File> getAppDatabaseFile() async {
  final directory = await getApplicationDocumentsDirectory();
  return File(
    '${directory.path}${Platform.pathSeparator}$appDatabaseName.sqlite',
  );
}
