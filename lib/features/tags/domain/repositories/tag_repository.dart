import '../entities/tag_style.dart';
import '../entities/tags.dart';

abstract class TagRepository {
  Future<int> addTag(String label, TagStyle style);

  Stream<Tags> watchTags();
}