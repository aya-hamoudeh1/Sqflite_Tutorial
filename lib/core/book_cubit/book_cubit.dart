import 'package:flutter_bloc/flutter_bloc.dart';
import '../database/database_helper.dart';
import '../model/book_model.dart';
import 'book_state.dart';


class BookCubit extends Cubit<BookState> {

  final DatabaseHelper _dbHelper = DatabaseHelper();

  BookCubit() : super(BookInitial()) {
    fetchBooks();
  }

  void fetchBooks() async {
    try {
      emit(BookLoading());
      final books = await _dbHelper.getBooks();
      emit(BookLoaded(books));
    } catch (e) {
      emit(BookError("Failed to fetch books."));
    }
  }

  void addBook(String title, String author) async {
    try {
      final newBook = Book(title: title, author: author);
      await _dbHelper.insertBook(newBook);
      fetchBooks();
    } catch (e) {
      emit(BookError("Failed to add book."));
    }
  }

  void deleteBook(int id) async {
    try {
      await _dbHelper.deleteBook(id);
      fetchBooks();
    } catch (e) {
      emit(BookError("Failed to delete book."));
    }
  }
}