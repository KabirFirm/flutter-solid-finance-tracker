import '../../../../core/domain/app_exception.dart';
import '../../../../core/domain/clock.dart';
import '../entities/transaction_entity.dart';
import '../entities/transaction_input.dart';
import '../repositories/transaction_repository.dart';
import '../validation/transaction_validator.dart';

/// Creates or updates a transaction: tidies the input, stamps the times,
/// validates, then stores.
class SaveTransaction {
  SaveTransaction(this._reader, this._writer, this._validator, this._clock);

  final TransactionReader _reader;
  final TransactionWriter _writer;
  final TransactionValidator _validator;
  final Clock _clock;

  /// Returns the id of the saved transaction.
  ///
  /// Throws a [ValidationException] listing every broken rule (nothing is
  /// saved), or a [NotFoundException] when updating a deleted transaction.
  Future<int> call(TransactionInput input) async {
    final createdAt = await _createdAtFor(input.id);
    final description = input.description?.trim();
    final transaction = TransactionEntity(
      id: input.id,
      title: input.title.trim(),
      amount: input.amount,
      type: input.type,
      categoryId: input.categoryId,
      description: (description?.isEmpty ?? true) ? null : description,
      transactionDate: input.transactionDate,
      createdAt: createdAt,
      updatedAt: _clock.now(),
    );
    await _validator.validate(transaction);
    return _writer.save(transaction);
  }

  /// Keeps the original creation time when updating.
  Future<DateTime> _createdAtFor(int? id) async {
    if (id == null) return _clock.now();
    final existing = await _reader.getById(id);
    if (existing == null) {
      throw const NotFoundException('This transaction no longer exists.');
    }
    return existing.createdAt;
  }
}
