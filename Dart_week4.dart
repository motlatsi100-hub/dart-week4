import 'dart:io';

void main() async {
  List<Map<String, String>> logList = []; // Store all entries
  String logFile = 'log.txt'; // File to save logs

  print('=== Interactive String Manipulation App ===');

  while (true) {
    stdout.write('\nEnter a string (or type "exit" to quit): ');
    String? input = stdin.readLineSync();

    if (input == null || input.toLowerCase() == 'exit') {
      print('Exiting application...');
      break;
    }

    // --- String Manipulation ---
    String greeting = 'Hello, $input!';
    String substring = input.length >= 5 ? input.substring(0, 5) : input;
    String reversed = input.split('').reversed.join('');
    DateTime now = DateTime.now();

    print('\nString Manipulations:');
    print('Concatenation: $greeting');
    print('Substring (first 5 chars): $substring');
    print('Uppercase: ${input.toUpperCase()}');
    print('Lowercase: ${input.toLowerCase()}');
    print('Reversed: $reversed');
    print('Length: ${input.length}');

    // --- Collections ---
    List<String> stringList = [input, substring, reversed];
    Set<String> stringSet = {input, substring, reversed};
    Map<String, String> stringMap = {
      'original': input,
      'substring': substring,
      'reversed': reversed
    };

    print('\nCollections:');
    print('List: $stringList');
    print('Set: $stringSet');
    print('Map: $stringMap');

    // --- Date and Time ---
    DateTime future = now.add(Duration(days: 5));
    DateTime past = now.subtract(Duration(days: 5));
    Duration diff = future.difference(past);

    print('\nDate & Time:');
    print('Current: $now');
    print('5 days from now: $future');
    print('5 days ago: $past');
    print('Difference between future and past in days: ${diff.inDays}');

    // --- Log Entry ---
    Map<String, String> entry = {
      'input': input,
      'reversed': reversed,
      'timestamp': now.toString()
    };
    logList.add(entry);

    // --- File Handling ---
    try {
      await File(logFile).writeAsString(
          'Input: ${entry['input']}, Reversed: ${entry['reversed']}, Time: ${entry['timestamp']}\n',
          mode: FileMode.append);
      print('Entry saved to $logFile');
    } catch (e) {
      print('Error writing to file: $e');
    }
  }

  // Show all logged entries at the end
  print('\n=== All Logged Entries ===');
  for (var e in logList) {
    print(e);
  }
  print('\nThank you for using the app!');
}
