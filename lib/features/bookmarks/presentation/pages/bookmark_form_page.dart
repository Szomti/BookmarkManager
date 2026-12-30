import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../bookmarks.dart';

class BookmarkFormPage extends ConsumerWidget {
  final int? bookId;

  const BookmarkFormPage({this.bookId, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bookmark Form')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: switch (bookId) {
          null => const BookmarkForm(),
          final id =>
            ref
                .watch(bookProvider(id))
                .when(
                  data: (book) => book == null
                      ? const Center(child: Text('No book found'))
                      : BookmarkForm(book: book),
                  error: (_, _) => const Center(child: Text('Error occurred')),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
        },
      ),
    );
  }
}
