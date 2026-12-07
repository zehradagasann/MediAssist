enum DiagnosisStatus {
  matched,
  noMatch,
  insufficientInformation,
  reviewRequired,
  notSupported,
}

class DiagnosisCandidate {
  final String name;
  final List<String> reasons;

  DiagnosisCandidate({required this.name, required List<String> reasons})
    : reasons = List.unmodifiable(reasons);
}

class DiagnosisResult {
  final DiagnosisStatus status;
  final List<DiagnosisCandidate> candidates;
  final String message;

  DiagnosisResult({
    required this.status,
    required List<DiagnosisCandidate> candidates,
    required this.message,
  }) : candidates = List.unmodifiable(candidates);

  bool get hasCandidates => candidates.isNotEmpty;
}
