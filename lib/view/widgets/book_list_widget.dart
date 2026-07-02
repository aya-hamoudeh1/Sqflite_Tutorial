import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/book_cubit/book_cubit.dart';
import '../../core/book_cubit/book_state.dart';
import 'book_list_item.dart';

class BookListWidget extends StatelessWidget {
  const BookListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookCubit, BookState>(
      builder: (context, state) {
        if (state is BookLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is BookLoaded) {
          if (state.books.isEmpty) {
            return const Center(child: Text("No books added yet."));
          }
          return ListView.builder(
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return BookListItem(book: state.books[index]);
            },
          );
        } else if (state is BookError) {
          return Center(child: Text(state.message));
        }
        return const Center(child: Text("Welcome to Library App"));
      },
    );
  }
}