import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/book.dart';

enum MenuAction { details, edit, delete }

class BooksListItemMenuButton extends StatelessWidget {
  final Book book;

  const BooksListItemMenuButton(this.book, {super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      onSelected: (MenuAction action) => switch (action) {
        // TODO: Handle this case.
        MenuAction.details => throw UnimplementedError(),
        MenuAction.edit => context.go('/bookmarks/${book.id}/edit'),
        // TODO: Handle this case.
        MenuAction.delete => throw UnimplementedError(),
      },
      itemBuilder: (_) => [
        const PopupMenuItem(
          value: MenuAction.details,
          child: ListTile(leading: Icon(Symbols.info), title: Text('Details')),
        ),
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
