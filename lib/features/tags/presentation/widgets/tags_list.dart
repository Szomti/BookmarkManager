import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../tags.dart';
import '../providers/dummy_tags_list_provider.dart';

class TagsList extends ConsumerWidget {
  const TagsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tags = ref.watch(tagsListProvider);
    return tags.when(
      data: (data) => data.isEmpty
          ? Center(
              child: Text(
                'No Tags',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            )
          : TagsListBuilder(data),
      error: (_, _) => Center(
        child: Text(
          'Error occurred',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
      loading: () => Skeletonizer(
        child: TagsListBuilder(ref.watch(dummyTagsListProvider)),
      ),
    );
  }
}
