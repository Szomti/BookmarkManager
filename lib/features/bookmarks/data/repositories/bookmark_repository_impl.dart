import 'package:drift/drift.dart';
import 'package:logging/logging.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/bookmark.dart';
import '../../domain/entities/books.dart';
import '../../domain/repositories/bookmark_repository.dart';
import '../dao/books_dao.dart';
import '../mappers/book_mapper.dart';

final class BookmarkRepositoryImpl extends BookmarkRepository {
  final Logger log = Logger('BookmarkRepositoryImpl');
  final BooksDao dao;

  BookmarkRepositoryImpl(this.dao);

  @override
  // TODO: Add tags
  Future<int> addBook(String name, String website, Bookmark bookmark) async {
    final now = DateTime.timestamp();
    final insertedId = await dao.insertBook(
      BooksTableCompanion.insert(
        name: name,
        website: website,
        chapter: bookmark.chapter,
        chapterSuffix: bookmark.chapterSuffix,
        page: Value(bookmark.page),
        createdAt: now,
        updatedAt: now,
      ),
    );
    log.info('Created Book ID[$insertedId] "$name"');
    return insertedId;
  }

  @override
  Stream<Books> watchBooks() {
    return dao.watchBooksWithTags().map(
      (entries) => Books(entries.map((BookWithTags entry) => entry.toEntity())),
    );
  }

  @override
  Future<bool> updateBook(Book book) async {
    final updated = await dao.updateBook(
      book.copyWith(updatedAt: DateTime.timestamp()).toRow().toCompanion(false),
    );
    log.info('Updated Book ID[${book.id}] "${book.name}"');
    return updated;
  }

  Future<bool> _updateBookChapter(Book book, int value) async {
    final updated = await dao.updateBookChapter(
      book.toRow().toCompanion(false),
      value,
    );
    log.info(
      'Updated Book\'s Chapter (${value > 0 ? '+' : ''}$value) ID[${book.id}] "${book.name}"',
    );
    return updated;
  }

  @override
  Future<bool> decrementChapter(Book book) => _updateBookChapter(book, -1);

  @override
  Future<bool> incrementChapter(Book book) => _updateBookChapter(book, 1);
}
