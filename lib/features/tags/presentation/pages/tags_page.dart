import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../tags.dart';

class TagsPage extends StatelessWidget {
  static const _margin = EdgeInsets.symmetric(horizontal: 16.0);
  static const _padding = EdgeInsets.symmetric(vertical: 8.0);

  const TagsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: _margin,
      child: Stack(
        alignment: .bottomCenter,
        children: [
          const Column(children: [Expanded(child: TagsList())]),
          Padding(
            padding: _padding,
            child: FilledButton(
              onPressed: () => context.go('/tags/form'),
              child: const Text('Create New Tag'),
            ),
          ),
        ],
      ),
    );
  }
}
