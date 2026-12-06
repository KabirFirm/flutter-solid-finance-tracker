import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/features/budgets/domain/repositories/budget_repository.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/repositories/transaction_repository.dart';

/// Shared mocktail doubles, used where a test needs to inject a failure or
/// count calls. Behaviour tests use the in-memory fakes instead.
class MockTransactionReader extends Mock implements TransactionReader {}

class MockTransactionWriter extends Mock implements TransactionWriter {}

class MockCategoryReader extends Mock implements CategoryReader {}

class MockCategoryRepository extends Mock implements CategoryRepository {}

class MockBudgetRepository extends Mock implements BudgetRepository {}
