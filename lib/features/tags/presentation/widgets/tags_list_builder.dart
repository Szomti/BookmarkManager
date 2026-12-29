import 'package:material_ui/material_ui.dart';

import '../../domain/entities/tags.dart';
import '../../tags.dart';

class TagsListBuilder extends StatelessWidget {
  final Tags tags;

  const TagsListBuilder(this.tags, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 56.0),
      itemCount: tags.length,
      itemBuilder: (BuildContext context, int index) {
        final tag = tags.elementAt(index);
        return TagsListItem(tag, key: ValueKey(tag.id));
      },
    );
  }
}
