import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show Ref;
import 'package:ramadan4/auth/data/adiah_repository_.dart';
import 'package:ramadan4/auth/domin/adiah.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'firestor_adiah_repository.g.dart';

@riverpod
FirestoreAdiahRepository firestoreAdiahRepository(Ref ref) {
  return FirestoreAdiahRepository();
}

class FirestoreAdiahRepository implements AdiahRepository {
  FirestoreAdiahRepository() {
    _firebase = FirebaseFirestore.instance;
  }
  late FirebaseFirestore _firebase;
  final String collectionName = "Adiahs";
  
  @override
  Future<void> createadiah({required Adiah adiah}) async {
  try {
      DocumentReference docRef = await _firebase
          .collection(collectionName)
          .add(adiah.toJson());
      await docRef.update({'id': docRef.id});
    } catch (e) {
      throw Exception("حدث خطأ أثناء إضافة الدعاء: $e");
    }

      
  }
  
@override

Future<List<Adiah>> getAllAdiah() async {
 try {
    QuerySnapshot snapshot = await _firebase.collection(collectionName).get();

    List<Adiah> adiahList = snapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      if (data['id'] == null || data['text'] == null) {
        throw Exception("الحقل 'id' أو 'text' فارغ في المستند: ${doc.id}");
      }
      return Adiah.fromJson(data);
    }).toList();
    return adiahList;
  } catch (e) {
    throw Exception("حدث خطأ في جلب الأدعية: $e");
  }

}
}