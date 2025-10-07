import 'package:aayurveda/services/internet_service/no_internet_service.dart';
import 'package:aayurveda/common/utils/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:aayurveda/common/utils/di_container.dart' as di;
import 'package:provider/provider.dart';
import 'data/const_data/rog_or_upchar.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: providerList(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const MyHomePage(title: 'Flutter Demo Home Page'),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, this.title});

  final String? title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with WidgetsBindingObserver {
  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    NoInternetService().getConnectivity();

    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      debugPrint("resumed");
    } else if (state == AppLifecycleState.inactive) {
      debugPrint("inactive");
    } else if (state == AppLifecycleState.detached) {
      debugPrint("detached");
    } else if (state == AppLifecycleState.paused) {
      debugPrint("paused");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("रोग और उपचार "),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: ListView.builder(
                  itemCount: rogOrUpChar.length,
                  shrinkWrap: true,
                  itemBuilder: (_, i) {
                    return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => DetailScreen(
                                      description: rogOrUpChar[i].description,
                                      title: rogOrUpChar[i].title,
                                    )),
                          );
                        },
                        child: Card(
                          child: ListTile(
                            title: Text(rogOrUpChar[i].title),
                          ),
                        ));
                    // return Text("${rogOrUpChar[i]["Description"]}");
                  }),
            )
          ],
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

class DetailScreen extends StatelessWidget {
  final String title;
  final String description;
  const DetailScreen(
      {super.key, required this.description, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Text(description),
            ],
          ),
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
