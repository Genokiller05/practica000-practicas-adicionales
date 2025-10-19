class IsPalindrome {
  bool call(String text) {
    // 1. Normalizar el texto: minúsculas, sin acentos y sin caracteres no alfanuméricos.
    final normalized = _normalize(text);
    
    // 2. Invertir el texto normalizado.
    final reversed = normalized.split('').reversed.join('');
    
    // 3. Comparar.
    return normalized == reversed;
  }

  String _normalize(String text) {
    String lowercased = text.toLowerCase();
    
    const Map<String, String> accents = {
      'á': 'a', 'é': 'e', 'í': 'i', 'ó': 'o', 'ú': 'u', 'ü': 'u'
    };
    
    accents.forEach((key, value) {
      lowercased = lowercased.replaceAll(key, value);
    });
    
    // Quitar cualquier caracter que no sea letra o número.
    return lowercased.replaceAll(RegExp(r'[^a-z0-9]'), '');
  }
}