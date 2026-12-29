import 'package:material_ui/material_ui.dart';

import '../../bookmarks.dart';
import '../../domain/entities/book.dart';

class BooksListItem extends StatelessWidget {
  static const _margin = EdgeInsets.only(top: 8.0);
  static const _padding = EdgeInsets.all(8.0);

  final Book book;

  const BooksListItem(this.book, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: _margin,
      child: Card(
        child: Padding(
          padding: _padding,
          child: Column(
            children: [
              BookTitle(book.name),
              WebsiteCopyField(book.website),
              ChapterEditableDisplay(book),
            ],
          ),
        ),
      ),
    );
  }
}
