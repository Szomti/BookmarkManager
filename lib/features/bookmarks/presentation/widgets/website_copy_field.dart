import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

class WebsiteCopyField extends StatelessWidget {
  static const _margin = EdgeInsets.only(bottom: 8.0);
  static const _padding = EdgeInsets.symmetric(vertical: 6.0, horizontal: 16.0);

  final String website;

  const WebsiteCopyField(this.website, {super.key});

  @override
  Widget build(BuildContext context) {
    if (website.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: _margin,
      child: Row(
        children: [
          Flexible(
            child: Card.outlined(
              clipBehavior: .antiAlias,
              child: InkWell(
                onTap: () async {
                  await Clipboard.setData(ClipboardData(text: website));
                },
                child: Padding(
                  padding: _padding,
                  child: Row(
                    children: [
                      const Icon(Symbols.language, size: 20.0),
                      const SizedBox(width: 8.0),
                      Expanded(
                        child: Text(
                          website,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      const Icon(Symbols.content_copy, size: 20.0),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
