class Solution {
  int numUniqueEmails(List<String> emails) {
    Set<String> uniqueEmails = {};

    for (String email in emails) {
      // Email ko local name aur domain name mein split karein
      List<String> parts = email.split('@');
      String local = parts[0];
      String domain = parts[1];

      // 1. Agar '+' mojood hai to uske baad wala sab ignore kar dein
      if (local.contains('+')) {
        local = local.split('+')[0];
      }

      // 2. Local name mein se saare dots '.' hata dein
      local = local.replaceAll('.', '');

      // Clean email ko Set mein add karein (duplicates khud ignore ho jayenge)
      uniqueEmails.add('$local@$domain');
    }

    return uniqueEmails.length;
  }
}
