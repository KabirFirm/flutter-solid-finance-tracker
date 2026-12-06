import 'dart:io';

import 'package:isar_community/isar.dart';
import 'package:personal_finance_management/app/database.dart';

var _isarCoreReady = false;
var _instanceCount = 0;

/// Opens a real, empty database in a temporary folder, through the same
/// `openDatabase` the app uses.
///
/// The first call downloads the Isar core library for the host machine,
/// which needs network access once.
Future<Isar> openTestIsar() async {
  if (!_isarCoreReady) {
    await Isar.initializeIsarCore(download: true);
    _isarCoreReady = true;
  }
  final directory = await Directory.systemTemp.createTemp('finance_test');
  return openDatabase(
    directory: directory.path,
    name: 'test_${_instanceCount++}',
    inspector: false,
  );
}

Future<void> closeTestIsar(Isar isar) async {
  if (isar.isOpen) await isar.close(deleteFromDisk: true);
}
