class FirebaseConstants {
  static const String usersCollection = 'users';
  static const String todosCollection = 'todos';
  
  static String userTodosPath(String uid) => '$usersCollection/$uid/$todosCollection';
}




