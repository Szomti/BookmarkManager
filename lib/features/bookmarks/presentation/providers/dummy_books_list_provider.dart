import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../tags/domain/entities/tags.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/bookmark.dart';
import '../../domain/entities/books.dart';

part 'dummy_books_list_provider.g.dart';

@riverpod
Books dummyBooksList(Ref ref) => Books([
  for (int i = 1; i < 7; i++)
    Book(
      id: i,
      name: 'Dummy Text',
      website: '',
      tags: Tags(const []),
      bookmark: Bookmark(chapter: i, chapterSuffix: '', page: null),
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
]);
