import 'dart:io';

import 'package:isar_community/isar.dart';
import 'package:personal_finance_management/app/database.dart';

var _isarCoreReady = false;
var _instanceCount = 0;

/// Opens a real, empty Isar database in a temporary folder.
///
/// The first call downloads the Isar core library for the host machine,
/// which needs network access once.
Future<Isar> openTestIsar() async {
  if (!_isarCoreReady) {
    await Isar.initializeIsarCore(download: true);
    _isarCoreReady = true;
  }
  final directory = await Directory.systemTemp.createTemp('finance_test');
  return Isar.open(
    appSchemas,
    directory: directory.path,
    name: 'test_${_instanceCount++}',
    inspector: false,
  );
}

Future<void> closeTestIsar(Isar isar) => isar.close(deleteFromDisk: true);
