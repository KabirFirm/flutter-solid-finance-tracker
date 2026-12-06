/// Every path in the app, so screens never hard-code strings.
abstract final class AppRoutes {
  static const dashboard = '/dashboard';
  static const transactions = '/transactions';
  static const newTransaction = '/transactions/new';
  static String transactionDetails(int id) => '/transactions/$id';
  static String editTransaction(int id) => '/transactions/$id/edit';
  static const budgets = '/budgets';
  static const categories = '/categories';
}
