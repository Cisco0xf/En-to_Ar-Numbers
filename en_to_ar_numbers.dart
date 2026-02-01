// ignore_for_file: unnecessary_this, avoid_print

class Data {
  const Data._();
  static const Map<int, String> numbers = {
    0: "٠",
    1: "١",
    2: "٢",
    3: "٣",
    4: "٤",
    5: "٥",
    6: "٦",
    7: "٧",
    8: "٨",
    9: "٩",
  };
}

class ArNumberConvertor {
  final int number;

  ArNumberConvertor({required this.number});

  List<int> get _splittedNumber {
    /* final List<int> converted =
        this.number.toString().split("").map<int>((e) => int.parse(e)).toList();

    return converted; */

    final String strNumber = this.number.toString();

    List<int> target = [];

    for (int i = 0; i < strNumber.length; i++) {
      final int convertedNum = int.parse(strNumber[i]);
      target = [...target, convertedNum];
    }

    return target;
  }

  String get convertedArNumber {
    const Map<int, String> data = Data.numbers;

    String converted = "";

    for (int i = 0; i < _splittedNumber.length; i++) {
      final int key = _splittedNumber[i];

      final String value = data[key] ?? "INVALID";

      converted = "$converted$value";
    }

    return converted;
  }
}

void main() {
  final ArNumberConvertor convertor = ArNumberConvertor(number: 1309340045);

  final String target = convertor.convertedArNumber;

  print("Target Arabic Number => $target");

  // OutPut => Target Arabic Number => ١٣٠٩٣٤٠٠٤٥
}
