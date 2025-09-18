void main() {
  final tests = {
    0: 'zero',
    6: 'six',
    20: 'twenty',
    21: 'twenty-one',
    42: 'forty-two',
    123: 'one hundred twenty-three',
    900: 'nine hundred',
    1200: 'one thousand two hundred',
    8379: 'eight thousand three hundred seventy-nine',
    1000000: 'one million',
    1000001: 'one million one',
    1234567:
    'one million two hundred thirty-four thousand five hundred sixty-seven',
    999999999:
    'nine hundred ninety-nine million nine hundred ninety-nine thousand nine hundred ninety-nine'
  };

  tests.forEach((n, expected) {
    final out = numberToWords(n);
    final ok = out == expected ? 'OK' : 'FAIL (expected: "$expected")';
    print('$n -> "$out" : $ok');
  });
}

String numberToWords(int number) {
  if (number == 0) return 'zero';
  if (number < 0 || number > 999999999) {
    print('number out of range');
  }

  final millions = number ~/ 1000000;
  final thousands = (number % 1000000) ~/ 1000;
  final remainder = number % 1000;

  final parts = <String>[];

  if (millions > 0) {
    parts.add('${threeDigitToWords(millions)} million');
  }
  if (thousands > 0) {
    parts.add('${threeDigitToWords(thousands)} thousand');
  }
  if (remainder > 0) {
    parts.add(threeDigitToWords(remainder));
  }

  return parts.join(' ');
}

String twoDigitToWords(int n) {
  final units = [
    '', 'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine'
  ];
  final teens = [
    'ten', 'eleven', 'twelve', 'thirteen', 'fourteen', 'fifteen',
    'sixteen', 'seventeen', 'eighteen', 'nineteen'
  ];
  final tens = [
    '', '', 'twenty', 'thirty', 'forty', 'fifty', 'sixty', 'seventy', 'eighty', 'ninety'
  ];

  if (n < 10) return units[n];
  if (n < 20) return teens[n - 10];
  final t = n ~/ 10;
  final u = n % 10;
  if (u == 0) return tens[t];
  return '${tens[t]}-${units[u]}';
}

String threeDigitToWords(int n) {
  if (n < 100) return twoDigitToWords(n);
  final h = n ~/ 100;
  final rem = n % 100;
  if (rem == 0) return '${twoDigitToWords(h)} hundred';
  return '${twoDigitToWords(h)} hundred ${twoDigitToWords(rem)}';
}
