import 'package:collection/collection.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../bookmarks.dart';
import '../../domain/entities/book.dart';

part 'book_provider.g.dart';

@riverpod
AsyncValue<Book?> book(Ref ref, int id) => ref
    .watch(booksListProvider)
    .whenData((books) => books.firstWhereOrNull((b) => b.id == id));
