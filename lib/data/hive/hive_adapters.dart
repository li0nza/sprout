import 'package:hive_ce/hive.dart';
import 'package:plant/data/models/saved_plant.dart';

part 'hive_adapters.g.dart';

/// Registers Hive type adapters. Run `dart run build_runner build` after
/// changing the model to regenerate `hive_adapters.g.dart` and the registrar.
@GenerateAdapters([AdapterSpec<SavedPlant>()])
// ignore: unused_element
void _hiveAdapters() {}
