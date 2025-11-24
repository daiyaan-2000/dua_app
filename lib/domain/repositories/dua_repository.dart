import '../entities/dua.dart';

abstract class DuaRepository {
  List<Dua> getAllDuas();
  List<String> getAllCategories();
}
