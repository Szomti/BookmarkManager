import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/books.dart';
import 'bookmark_repository_provider.dart';

part 'books_list_provider.g.dart';

@riverpod
Stream<Books> booksList(Ref ref) =>
    ref.watch(bookmarkRepositoryProvider).watchBooks();
