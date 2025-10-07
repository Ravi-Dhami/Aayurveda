import 'package:aayurveda/provider/auth_provider.dart';
import 'package:aayurveda/provider/singlePunch_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:aayurveda/common/utils/di_container.dart' as di;

providerList(){
  List<SingleChildWidget> providers;
  providers = [
    ChangeNotifierProvider(create: (_) => di.sl<AuthProvider>()),
    ChangeNotifierProvider(create: (_) => di.sl<SingleEPunchProvider>()),


  ];
  return providers;
}