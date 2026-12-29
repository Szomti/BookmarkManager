import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/tag.dart';

enum MenuAction { edit, delete }

class TagsListItemMenuButton extends ConsumerWidget {
  final Tag tag;

  const TagsListItemMenuButton(this.tag, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton(
      onSelected: (MenuAction action) {
        // TODO: handle every action
      },
      itemBuilder: (_) => [
        const PopupMenuItem(
          value: MenuAction.edit,
          child: ListTile(
            leading: Icon(Symbols.edit_square),
            title: Text('Edit'),
          ),
        ),
        const PopupMenuItem(
          value: MenuAction.delete,
          child: ListTile(leading: Icon(Symbols.delete), title: Text('Delete')),
        ),
      ],
    );
  }
}
