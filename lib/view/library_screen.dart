import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/book_cubit/book_cubit.dart';
import 'widgets/book_list_widget.dart';
import 'widgets/add_book_dialog.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Library')),
      body: const BookListWidget(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddBookDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddBookDialog(BuildContext context) {
    final bookCubit = context.read<BookCubit>();
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AddBookDialog(
          onSave: (title, author) {
            bookCubit.addBook(title, author);
          },
        );
      },
    );
  }
}