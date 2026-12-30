import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../bookmarks.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/bookmark.dart';
import '../providers/bookmark_form_provider.dart';

class BookmarkForm extends ConsumerStatefulWidget {
  final Book? book;

  const BookmarkForm({this.book, super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _BookmarkFormState();
}

class _BookmarkFormState extends ConsumerState<BookmarkForm> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(text: widget.book?.name);
  late final _websiteController = TextEditingController(
    text: widget.book?.website,
  );
  late final _chapterController = TextEditingController(
    text: '${widget.book?.bookmark.chapter ?? ''}',
  );
  late final _chapterSuffixController = TextEditingController(
    text: widget.book?.bookmark.chapterSuffix,
  );
  late final _pageController = TextEditingController(
    text: '${widget.book?.bookmark.page ?? ''}',
  );

  @override
  void dispose() {
    _nameController.dispose();
    _websiteController.dispose();
    _chapterController.dispose();
    _chapterSuffixController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 16.0),
                  NameTextFormField(_nameController),
                  const SizedBox(height: 16.0),
                  ChapterTextFormField(_chapterController),
                  const SizedBox(height: 16.0),
                  WebsiteTextFormField(_websiteController),
                  const SizedBox(height: 16.0),
                  ChapterSuffixTextFormField(_chapterSuffixController),
                  const SizedBox(height: 16.0),
                  PageTextFormField(_pageController),
                  const SizedBox(height: 16.0),
                  const SelectTagsSection(),
                  const SizedBox(height: 16.0),
                ],
              ),
            ),
          ),
          BookmarkFormActions(
            onSave: ref.watch(bookmarkFormProvider.select((s) => s.isLoading))
                ? null
                : save,
          ),
          const SizedBox(height: 16.0),
        ],
      ),
    );
  }

  Future<void> save() async {
    if (ref.read(bookmarkFormProvider).isLoading) {
      return;
    }
    final state = _formKey.currentState;
    if (state == null || !state.validate()) return;
    final chapter = int.tryParse(_chapterController.text);
    final page = int.tryParse(_pageController.text);
    if (chapter == null) return;
    final book = widget.book;
    if (book != null) {
      await _update(book, chapter, page);
    } else {
      await _add(chapter, page);
    }
    if (mounted) context.pop();
  }

  Future<void> _update(Book book, int chapter, int? page) async {
    await ref
        .read(bookmarkFormProvider.notifier)
        .updateBookmark(
          book.copyWith(
            name: _nameController.text.trim(),
            website: _websiteController.text.trim(),
            bookmark: Bookmark(
              chapter: chapter,
              chapterSuffix: _chapterSuffixController.text,
              page: page,
            ),
          ),
        );
  }

  Future<void> _add(int chapter, int? page) async {
    await ref.read(bookmarkFormProvider.notifier).addBookmark((
      name: _nameController.text.trim(),
      website: _websiteController.text.trim(),
      bookmark: Bookmark(
        chapter: chapter,
        chapterSuffix: _chapterSuffixController.text,
        page: page,
      ),
    ));
  }
}
