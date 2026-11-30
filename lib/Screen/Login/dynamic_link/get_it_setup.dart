import 'package:get_it/get_it.dart';
import 'dynamic_link.dart';

void setUpGetIt() {
  GetIt.I.registerSingleton<DynamicLinksApi>(DynamicLinksApi());
}