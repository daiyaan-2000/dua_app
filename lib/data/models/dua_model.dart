import '../../domain/entities/dua.dart';

class DuaModel extends Dua {
  DuaModel({
    required super.id,
    required super.category,
    required super.situation,
    required super.arabic,
    required super.transliteration,
    required super.translation,
    required super.guideline,
    required super.keywords,
  });
}
