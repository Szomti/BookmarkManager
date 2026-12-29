import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/book.dart';
import '../providers/bookmark_repository_provider.dart';

class ChapterEditableDisplay extends ConsumerWidget {
  static const _padding = EdgeInsets.symmetric(horizontal: 16.0);
  final Book book;

  const ChapterEditableDisplay(this.book, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card.outlined(
      child: Padding(
        padding: _padding,
        child: Row(
          children: [
            Expanded(
              child: IconButton(
                visualDensity: .compact,
                onPressed: () =>
                    ref.read(bookmarkRepositoryProvider).decrementChapter(book),
                icon: const Icon(Symbols.remove),
              ),
            ),
            const SizedBox(width: 8.0),
            Expanded(
              flex: 2,
              child: Text(
                book.bookmark.chapterDisplay,
                textAlign: .center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            const SizedBox(width: 8.0),
            Expanded(
              child: IconButton(
                visualDensity: .compact,
                onPressed: () =>
                    ref.read(bookmarkRepositoryProvider).incrementChapter(book),
                icon: const Icon(Symbols.add),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
