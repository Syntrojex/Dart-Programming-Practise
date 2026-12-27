List<int> findSubstring(String s, List<String> words) {
  List<int> result = [];
  if (s.isEmpty || words.isEmpty) return result;

  int wordLen = words[0].length;
  int totalWords = words.length;
  int totalLen = wordLen * totalWords;

  if (s.length < totalLen) return result;

  // Har word kitni baar aana chahiye uska count save karein
  Map<String, int> wordCount = {};
  for (String word in words) {
    wordCount[word] = (wordCount[word] ?? 0) + 1;
  }

  // Har possible starting point se check karein
  for (int i = 0; i <= s.length - totalLen; i++) {
    Map<String, int> seen = {};
    int j = 0;

    while (j < totalWords) {
      int start = i + j * wordLen;
      String currentWord = s.substring(start, start + wordLen);

      // Agar word list mein mojood hi nahi hai to loop rok dein
      if (!wordCount.containsKey(currentWord)) {
        break;
      }

      seen[currentWord] = (seen[currentWord] ?? 0) + 1;

      // Agar koi word zaroorat se zyada baar aa gaya to bhi break kar dein
      if (seen[currentWord]! > wordCount[currentWord]!) {
        break;
      }

      j++;
    }

    // Agar saare words exact match ho gaye to starting index save kar lein
    if (j == totalWords) {
      result.add(i);
    }
  }

  return result;
}

void main() {
  print(findSubstring("barfoothefoobarman", ["foo", "bar"])); // Output: [0, 9]
  print(findSubstring("wordgoodgoodgoodbestword", ["word", "good", "best", "word"])); // Output: []
  print(findSubstring("barfoofoobarthefoobarman", ["bar", "foo", "the"])); // Output: [6, 9, 12]
}
