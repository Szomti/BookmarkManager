import '../entities/book.dart';
import '../entities/bookmark.dart';
import '../entities/books.dart';

abstract class BookmarkRepository {
  Stream<Books> watchBooks();

  Future<int> addBook(String name, String website, Bookmark bookmark);

  Future<bool> updateBook(Book book);

  Future<bool> incrementChapter(Book book);

  Future<bool> decrementChapter(Book book);
}
