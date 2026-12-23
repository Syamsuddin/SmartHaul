import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smarthaul/core/db/database_provider.dart';
import 'package:smarthaul/features/parkir/data/repositori_parkir.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

part 'repositori_parkir_provider.g.dart';

@Riverpod(keepAlive: true)
Future<RepositoriParkir> repositoriParkir(Ref ref) async {
  return RepositoriParkir(await ref.watch(databaseProvider.future));
}

@riverpod
Stream<List<KantongParkir>> kantongParkir(Ref ref) async* {
  final repo = await ref.watch(repositoriParkirProvider.future);
  yield* repo.pantauKantong();
}

@riverpod
Stream<List<ZonaStiker>> zonaStiker(Ref ref) async* {
  final repo = await ref.watch(repositoriParkirProvider.future);
  yield* repo.pantauStiker();
}

@riverpod
Stream<Haul?> haulAktif(Ref ref) async* {
  final repo = await ref.watch(repositoriParkirProvider.future);
  yield* repo.pantauHaul();
}

@riverpod
Stream<Map<String, int>> tertundaPerKantong(Ref ref) async* {
  final repo = await ref.watch(repositoriParkirProvider.future);
  yield* repo.pantauTertundaPerKantong();
}
