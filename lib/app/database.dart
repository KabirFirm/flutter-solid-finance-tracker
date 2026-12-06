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

Future<Isar> openAppDatabase() async {
  final directory = await getApplicationDocumentsDirectory();
  return Isar.open(appSchemas, directory: directory.path, name: 'finance');
}
