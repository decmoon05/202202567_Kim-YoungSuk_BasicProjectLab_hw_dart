import 'dart:io';

void main() {
  print('숫자를 입력하세요:');

  String? input = stdin.readLineSync();

  if (input != null) {
    int? number = int.tryParse(input);

    if (number == null) {
      print('잘못된 입력입니다. 숫자를 입력해주세요.');
      return;
    }

    if (number < 0) {
      print('결과: $number');
    } else {
      int sum = 0;
      int tempNumber = number;

      while (tempNumber > 0) {
        sum += tempNumber % 10;
        tempNumber = tempNumber ~/ 10;
      }
      print('결과: $sum');
    }
  }
}
