import 'package:flutter/material.dart';
import 'package:learn_php_base/logger/wrapper.dart';
import 'package:learn_php_base/second_page.dart';

import 'logger/global_tree_logger.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final _pageLogger = GlobalPageLogger();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorObservers: [_pageLogger],
      home: PageTracker(pageName: "HomePage", child: ItemListScreen()),
      routes: {
        '/second': (context) => const PageTracker(
              pageName: "SecondPage",
              child: SecondPage(),
            ),
        '/ItemDetailScreen': (context) =>   PageTracker(
          pageName: "ItemDetailScreen",
          child: ItemDetailScreen(item: '',),
        ),
      },
    );
  }
}

class ItemListScreen extends StatelessWidget {
  final List<String> items = [
    'Item 1',
    'Item 2',
    'Item 3',
    'Item 4',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Php Base'),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(items[index]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PageTracker(
                    pageName: 'ItemDetailScreen',
                    child: ItemDetailScreen(item: items[index]),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ItemDetailScreen extends StatefulWidget {
  final String item;

  ItemDetailScreen({required this.item});

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تفاصيل العنصر'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: InkWell(
          onTap: (){
            setState(() {

            });
          },
          child: Text(
            widget.item ?? '',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
