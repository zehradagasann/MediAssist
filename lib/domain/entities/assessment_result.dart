enum AssessmentNoticeType { missingInformation, uncertainAnswer, reviewPrompt }

class AssessmentNotice {
  final AssessmentNoticeType type;
  final String title;
  final String message;

  const AssessmentNotice({
    required this.type,
    required this.title,
    required this.message,
  });
}

class AssessmentResult {
  final List<AssessmentNotice> notices;

  AssessmentResult({required List<AssessmentNotice> notices})
    : notices = List.unmodifiable(notices);

  int get noticeCount => notices.length;

  int get missingCount => notices
      .where((notice) => notice.type == AssessmentNoticeType.missingInformation)
      .length;

  int get uncertainCount => notices
      .where((notice) => notice.type == AssessmentNoticeType.uncertainAnswer)
      .length;

  int get reviewCount => notices
      .where((notice) => notice.type == AssessmentNoticeType.reviewPrompt)
      .length;

  bool get hasNotices => notices.isNotEmpty;
}
