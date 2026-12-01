
import 'package:bookly/core/utils/api_service.dart';
import 'package:bookly/core/utils/function/custom_snak_bar.dart';
import 'package:bookly/core/utils/service_locator.dart';
import 'package:bookly/core/widgets/custom_butom.dart';
import 'package:bookly/features/home/data/models/book_model/doc.dart';
import 'package:flutter/material.dart';

class BookAction extends StatelessWidget {
  const BookAction({
    super.key,
    required this.bookModel,
  });

  final Doc bookModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Expanded(
            child: CustomButon(
              text: '19.99£',
              backgroundColor: Colors.white,
              textColor: Colors.black,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
          ),
          Expanded(
            child: CustomButon(
              onPressd: () async {
                debugPrint('Free Preview Button Pressed');

                try {
                  final apiService = getIt.get<ApiService>();

                  final workId =
                      bookModel.key!.replaceFirst('/works/', '');

                  final editions = await apiService.getBookEditions(
                    workId: workId,
                  );

                  final entries = editions['entries'] as List?;

                  String? previewUrl;

                  if (entries != null) {
                    for (var edition in entries) {
                      final key = edition['key'] as String?;

                      if (key == null) continue;

                      final editionId =
                          key.replaceFirst('/books/', '');

                      previewUrl = await apiService.getFreePreviewUrl(
                        editionId: editionId,
                      );

                      if (previewUrl != null) {
                        break;
                      }
                    }
                  }

                  previewUrl ??=
                      'https://openlibrary.org${bookModel.key}';

                  await launchCustomUrl(context, previewUrl);
                } catch (e) {
                  debugPrint('Preview Error: $e');

                  if (!context.mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Unable to open book'),
                    ),
                  );
                }
              },
              fontSized: 13,
              text: 'Free Preview',
              backgroundColor: const Color(0xffEF8262),
              textColor: Colors.white,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
