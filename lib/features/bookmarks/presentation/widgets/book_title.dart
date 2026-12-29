import 'package:material_ui/material_ui.dart';

class BookTitle extends StatefulWidget {
  final String title;

  const BookTitle(this.title, {super.key});

  @override
  State<StatefulWidget> createState() => _BookTitleState();
}

class _BookTitleState extends State<BookTitle> {
  static const _margin = EdgeInsets.only(bottom: 8.0);
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: _margin,
      child: Row(
        mainAxisAlignment: .center,
        children: [
          Flexible(
            child: TapRegion(
              groupId: _focusNode,
              onTapOutside: (_) {
                if (_focusNode.hasFocus) _focusNode.unfocus();
              },
              child: SelectionArea(
                focusNode: _focusNode,
                child: Text(
                  widget.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
