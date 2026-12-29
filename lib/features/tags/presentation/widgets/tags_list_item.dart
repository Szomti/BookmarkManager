import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../domain/entities/tag.dart';
import '../../tags.dart';

class TagsListItem extends StatelessWidget {
  static const _margin = EdgeInsets.only(top: 8.0);
  static const _padding = EdgeInsets.all(4.0);

  final Tag tag;

  const TagsListItem(this.tag, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: _margin,
      child: Card(
        child: Padding(
          padding: _padding,
          child: Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: .center,
                  children: [
                    Flexible(
                      child: Skeleton.leaf(child: TagWidget.fromTag(tag)),
                    ),
                  ],
                ),
              ),
              TagsListItemMenuButton(tag),
            ],
          ),
        ),
      ),
    );
  }
}
