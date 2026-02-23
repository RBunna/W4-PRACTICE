import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Home()),
    ),
  );
}

enum CardType {
  red(Colors.red),
  blue(Colors.blue),
  yellow(Colors.yellow),
  green(Colors.green);

  final Color color;

  const CardType(this.color);
}

class ColorService extends ChangeNotifier {
  final Map<CardType, int> _tapsCount;

  ColorService({Map<CardType, int>? tapsCount}) : _tapsCount = tapsCount ?? {};

  ColorService.lazy() : _tapsCount = {} {
    for (CardType type in CardType.values) {
      _tapsCount.putIfAbsent(type, () => 0);
    }
  }

  Map<CardType, int> get tapsCount => _tapsCount;

  int getTapCount(CardType cardType) => _tapsCount[cardType] ?? 0;

  void addTapCard(CardType newCard) {
    _tapsCount.putIfAbsent(newCard, () => 0);
    notifyListeners();
  }

  void incrementTapCount(CardType cardType, [int incrementCount = 1]) {
    int incrementCount0 = incrementCount > 0 ? incrementCount : 1;

    if (_tapsCount.containsKey(cardType)) {
      _tapsCount.update(cardType, (value) => value += incrementCount0);
      notifyListeners();
    }
  }
}

ColorService globalColorService = ColorService.lazy();

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentIndex == 0 ? ColorTapsScreen() : StatisticsScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.tap_and_play),
            label: 'Taps',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Statistics',
          ),
        ],
      ),
    );
  }
}

class ColorTapsScreen extends StatelessWidget {
  const ColorTapsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Color Taps')),
      body: ListenableBuilder(
        listenable: globalColorService,
        builder: (BuildContext context, Widget? child) => Column(
          children: [
            for (CardType card in globalColorService.tapsCount.keys)
              ColorTap(type: card),
          ],
        ),
      ),
    );
  }
}

class ColorTap extends StatelessWidget {
  final CardType type;

  const ColorTap({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => globalColorService.incrementTapCount(type),
      child: Container(
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: type.color,
          borderRadius: BorderRadius.circular(10),
        ),
        width: double.infinity,
        height: 100,
        child: Center(
          child: Text(
            'Taps: ${globalColorService.getTapCount(type)}',
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Statistics')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...globalColorService.tapsCount.entries.map<Text>(
              (entry) => Text(
                '${entry.key.name} Taps: ${entry.value}',
                style: TextStyle(fontSize: 24),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
