import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../features/budgets/data/models/budget_model.dart';
import '../features/categories/data/models/category_model.dart';
import '../features/transactions/data/models/transaction_model.dart';

/// Every collection the app stores.
const appSchemas = [
  TransactionModelSchema,
  CategoryModelSchema,
  BudgetModelSchema,
];

/// Opens the database with every schema in [directory]. Tests call this
/// with a temporary folder, so they exercise the same setup as the app.
Future<Isar> openDatabase({
  required String directory,
  String name = 'finance',
  bool inspector = true,
}) => Isar.open(
  appSchemas,
  directory: directory,
  name: name,
  inspector: inspector,
);

/// The app's database, in the platform's documents folder.
Future<Isar> openAppDatabase() async =>
    openDatabase(directory: (await getApplicationDocumentsDirectory()).path);
