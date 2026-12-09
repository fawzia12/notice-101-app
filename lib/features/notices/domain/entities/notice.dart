import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory {
  exams,
  classes,
  general;

  static NoticeCategory fromRaw(String raw) {
    return switch (raw.toLowerCase()) {
      'exams' => NoticeCategory.exams,
      'classes' => NoticeCategory.classes,
      _ => NoticeCategory.general,
    };
  }
}

enum NoticeFilter { all, unread, exams, classes, general }

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
    String? attachmentLabelEn,
    String? attachmentLabelBn,
  }) = _Notice;

  String localizedTitle(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String localizedBody(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;

  String? localizedAttachmentLabel(String languageCode) {
    if (attachmentUrl == null) return null;
    if (languageCode == 'bn') {
      return attachmentLabelBn ?? attachmentLabelEn ?? attachmentUrl;
    }
    return attachmentLabelEn ?? attachmentLabelBn ?? attachmentUrl;
  }
}

@freezed
abstract class NoticesFeed with _$NoticesFeed {
  const factory NoticesFeed({
    required DateTime serverTime,
    required List<Notice> notices,
  }) = _NoticesFeed;
}
