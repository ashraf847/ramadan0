import 'package:ramadan4/auth/domin/adiah.dart';

abstract class AdiahRepository {
  Future<void> createadiah({required Adiah adiah});
    Future<List<Adiah>> getAllAdiah();
}