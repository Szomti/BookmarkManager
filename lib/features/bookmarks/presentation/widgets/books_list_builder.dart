import 'package:material_ui/material_ui.dart';

import '../../bookmarks.dart';
import '../../domain/entities/books.dart';

class BooksListBuilder extends StatelessWidget {
  final Books books;

  const BooksListBuilder(this.books, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 56.0),
      itemCount: books.length,
      itemBuilder: (BuildContext context, int index) {
        final book = books.elementAt(index);
        return BooksListItem(book, key: ValueKey(book.id));
      },
    );
  }
}
