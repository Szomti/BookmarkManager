import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/tags.dart';
import '../../tags.dart';

part 'tags_list_provider.g.dart';

@riverpod
Stream<Tags> tagsList(Ref ref) => ref.watch(tagRepositoryProvider).watchTags();
