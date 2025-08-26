import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mutter/core/services/settings.dart';
import 'package:mutter/core/services/sync_engine.dart';
import 'package:mutter/features/canvas/context_switch.dart';
import 'package:mutter/features/canvas/ui/canvas_view.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);

    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider<SyncEngine>(create: (_) => SyncEngine()),
          ChangeNotifierProvider<ContextSwitch>(create: (_) => ContextSwitch()),
          ChangeNotifierProvider<Settings>(create: (_) => Settings()),
        ],
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var color = context.watch<ContextSwitch>().ctx == Context.unknown
        ? Color.fromARGB(156, 255, 28, 28)
        : Color.fromARGB(156, 27, 76, 198);
    return Scaffold(
      appBar: AppBar(backgroundColor: color),
      body: CanvasView(),
    );
  }
}
