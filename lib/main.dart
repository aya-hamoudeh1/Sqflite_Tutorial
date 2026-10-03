import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite_tutorial/view/library_screen.dart';

import 'core/book_cubit/book_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sqflite Cubit Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: BlocProvider(
        create: (context) => BookCubit(),
        child: const LibraryScreen(),
      ),
    );
  }
}


/// CRUD
/// Create
/// Read
/// Update
/// Delete