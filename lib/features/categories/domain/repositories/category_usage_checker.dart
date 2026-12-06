/// Answers whether some other part of the app still refers to a category.
///
/// The categories feature owns this port; each feature that stores category
/// ids (transactions, budgets) provides an implementation. That keeps the
/// dependency pointing from those features to categories, never back.
abstract interface class CategoryUsageChecker {
  Future<bool> isCategoryInUse(int categoryId);
}
