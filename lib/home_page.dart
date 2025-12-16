import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;

  // home widgets stuff..
  String appGroupID = 'com.example.mainAppWidget';
  String iOSWidgetName = 'main_app_widget';
  String androidWidgetName = 'main_app_widget';
  String datakey = 'counter_key';

  @override
  void initState() {
    super.initState();
    HomeWidget.setAppGroupId(appGroupID);
    _loadCounter();
  }

  Future<void> _loadCounter() async {
    final value = await HomeWidget.getWidgetData<int>(datakey, defaultValue: 0);

    setState(() {
      _counter = value ?? 0;
    });
  }

  void _incrementCounter() async {
    setState(() {
      _counter++;
    });

    await HomeWidget.saveWidgetData(datakey, _counter);

    await HomeWidget.updateWidget(
      iOSName: iOSWidgetName,
      androidName: androidWidgetName,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: Icon(Icons.add),
      ),
      body: Center(child: Text('$_counter')),
    );
  }
}
