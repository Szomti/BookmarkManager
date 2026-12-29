import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/tag.dart';
import '../../domain/entities/tag_style.dart';
import '../../domain/entities/tags.dart';

part 'dummy_tags_list_provider.g.dart';

@riverpod
Tags dummyTagsList(Ref ref) => Tags([
  for (int i = 1; i < 7; i++)
    Tag(
      id: i,
      label: 'Dummy text',
      style: const TagStyle(
        borderColor: Colors.white,
        backgroundColor: Colors.white,
        textColor: Colors.white,
      ),
    ),
]);
