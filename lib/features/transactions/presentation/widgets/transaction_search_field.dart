import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/transaction_list_cubit.dart';
import '../cubit/transaction_list_state.dart';

/// Search box for the transactions list. Owns the text controller; the
/// cubit owns the query. A [BlocListener] empties the box when the cubit
/// clears the search (the "Clear filters" button).
class TransactionSearchField extends StatefulWidget {
  const TransactionSearchField({super.key});

  @override
  State<TransactionSearchField> createState() => _TransactionSearchFieldState();
}

class _TransactionSearchFieldState extends State<TransactionSearchField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TransactionListCubit>();
    return BlocListener<TransactionListCubit, TransactionListState>(
      listenWhen: (previous, current) =>
          previous.search != current.search &&
          current.search != _controller.text,
      listener: (context, state) => _controller.text = state.search,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: SearchBar(
          key: const Key('transactionSearch'),
          controller: _controller,
          hintText: 'Search title or description',
          elevation: const WidgetStatePropertyAll(0),
          leading: const Icon(Icons.search),
          trailing: [
            ListenableBuilder(
              listenable: _controller,
              builder: (context, _) => _controller.text.isEmpty
                  ? const SizedBox.shrink()
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _controller.clear();
                        cubit.search('');
                      },
                    ),
            ),
          ],
          onChanged: cubit.search,
        ),
      ),
    );
  }
}
