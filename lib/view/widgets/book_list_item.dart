import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite_tutorial/core/model/book_model.dart';

import '../../core/book_cubit/book_cubit.dart';


class BookListItem extends StatelessWidget {
  final Book book;

  const BookListItem({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.book),
      title: Text(book.title),
      subtitle: Text(book.author),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () {
          context.read<BookCubit>().deleteBook(book.id!);
        },
      ),
    );
  }
}