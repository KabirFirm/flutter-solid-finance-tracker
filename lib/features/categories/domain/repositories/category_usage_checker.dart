/// Answers whether some other part of the app still refers to a category.
///
/// The categories feature owns this port; each feature that stores category
/// ids (transactions, budgets) provides an implementation. That keeps the
/// dependency pointing from those features to categories, never back.
///
/// Contract (checked by `test/contracts/category_usage_checker_contract.dart`
/// against every implementation): true exactly while at least one stored
/// record refers to the category, in any month. Failures are reported as a
/// `StorageException`.
abstract interface class CategoryUsageChecker {
  Future<bool> isCategoryInUse(int categoryId);
}
