

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/data/models/event.dart';

class EventsDatabase{
  static FirebaseFirestore db = FirebaseFirestore.instance;

  static CollectionReference<Event> getCollectionReference(){
    return db.collection("events").withConverter<Event>(
      fromFirestore: (data, snapshot) => Event.fromFirebase(data.data()?? {}),
      toFirestore: (event, _) => event.toFirebase(),
    );
  }
  static Future<void> createEvent(Event event) async{
  var ref=  getCollectionReference();
  var doc=ref.doc();
  event.id =doc.id;
  await doc.set(event);
  }
  static Future<QuerySnapshot<Event>> getEvents()async{
  var ref = getCollectionReference();
  return await ref.get();

  }
  static Stream<QuerySnapshot<Event>> getEventsStream(int categoryId){
    var ref = getCollectionReference();
    if(categoryId== -1){
      return ref.snapshots();
    }
    return ref.where("categoryId", isEqualTo: categoryId).snapshots();

  }
  static Future<void> updateFavoriteState(Event event, String userId)async{
if ((event.favoriteList??[]).contains(userId)){
  (event.favoriteList??[]).removeWhere((e)=> e==userId);
}else{
  event.favoriteList== event.favoriteList??[];
  event.favoriteList?.add(userId);
}
var doc= getCollectionReference().doc(event.id);
 await doc.update(event.toFirebase());
  }
  static Stream<QuerySnapshot<Event>>getUserFavoriteList(String userId){
    return getCollectionReference().where("favoriteList", arrayContains: userId).snapshots();
  }

}