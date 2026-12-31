import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/local_storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await LocalStorageService.create();
  final initialState = storage.loadState();
  runApp(SpeakUpApp(storage: storage, initialState: initialState));
}
