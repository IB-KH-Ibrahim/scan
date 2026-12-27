import 'package:material_ui/material_ui.dart';
import 'package:scan/core/di/injection.dart';
import 'package:scan/features/document/presentation/page/document_scan_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();

  runApp(const MaterialApp(home: DocumentScanPage(),));
}
