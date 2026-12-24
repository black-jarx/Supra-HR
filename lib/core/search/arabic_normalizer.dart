class ArabicSearchNormalizer {
  static final RegExp _diacritics = RegExp(
    r'[\u064B-\u065F\u0670\u06D6-\u06ED]',
  );

  static String normalize(String input) {
    var s = input.toLowerCase().trim();
    s = s.replaceAll(_diacritics, '');
    s = s
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .replaceAll('ؤ', 'و')
        .replaceAll('ئ', 'ي');
    return s;
  }

  static int fuzzyScore(String query, String target) {
    final q = normalize(query);
    final t = normalize(target);
    if (q.isEmpty) return 100;
    if (t == q) return 1000;
    if (t.startsWith(q)) return 800;
    if (t.contains(q)) return 600;

    // Subsequence match
    var qi = 0;
    var score = 0;
    for (var ti = 0; ti < t.length && qi < q.length; ti++) {
      if (t[ti] == q[qi]) {
        score += 20;
        qi++;
      }
    }
    return qi == q.length ? score : 0;
  }
}
