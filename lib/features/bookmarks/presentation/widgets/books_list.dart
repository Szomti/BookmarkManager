import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../bookmarks.dart';
import '../providers/dummy_books_list_provider.dart';

class BooksList extends ConsumerWidget {
  const BooksList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final books = ref.watch(booksListProvider);
    return books.when(
      data: (data) => data.isEmpty
          ? Center(
              child: Text(
                'No Books',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            )
          : BooksListBuilder(data),
      error: (_, _) => Center(
        child: Text(
          'Error occurred',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
      loading: () => Skeletonizer(
        child: BooksListBuilder(ref.watch(dummyBooksListProvider)),
      ),
    );
  }
}
