import '../../domain/entities/dua.dart';
import '../../domain/repositories/dua_repository.dart';
import '../sources/dua_static_data.dart';

class DuaRepositoryImpl implements DuaRepository {
  @override
  List<Dua> getAllDuas() {
    return DuaStaticData.initialList;
  }

  @override
  List<String> getAllCategories() {
    final List<Dua> all = getAllDuas();
    final Set<String> cats = {};

    for (int i = 0; i < all.length; i++) {
      cats.add(all[i].category);
    }

    final List<String> result = cats.toList();
    result.sort();
    result.insert(0, "All");
    return result;
  }
}
