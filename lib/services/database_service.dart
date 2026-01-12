import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_user.dart';
import '../models/study_session.dart';
import '../models/post.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<AppUser?> getUser(String userId) async {
    DocumentSnapshot doc = await _firestore
        .collection('users')
        .doc(userId)
        .get();
    if (doc.exists) {
      return AppUser.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    }
    return null;
  }

  Future<void> updateUser(String userId, Map<String, dynamic> data) async {
    await _firestore.collection('users').doc(userId).update(data);
  }

  Future<void> saveStudySession(StudySession session) async {
    await _firestore.collection('study_sessions').add(session.toMap());
  }

  Future<List<StudySession>> getSessionsForDate(
    String userId,
    DateTime date,
  ) async {
    DateTime startOfDay = DateTime(date.year, date.month, date.day);
    DateTime endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

    QuerySnapshot snapshot = await _firestore
        .collection('study_sessions')
        .where('userId', isEqualTo: userId)
        .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('date', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    return snapshot.docs
        .map(
          (doc) =>
              StudySession.fromMap(doc.data() as Map<String, dynamic>, doc.id),
        )
        .toList();
  }

  Future<List<StudySession>> getLast7DaysSessions(String userId) async {
    DateTime now = DateTime.now();
    DateTime sevenDaysAgo = DateTime(now.year, now.month, now.day - 6);

    QuerySnapshot snapshot = await _firestore
        .collection('study_sessions')
        .where('userId', isEqualTo: userId)
        .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(sevenDaysAgo))
        .get();

    return snapshot.docs
        .map(
          (doc) =>
              StudySession.fromMap(doc.data() as Map<String, dynamic>, doc.id),
        )
        .toList();
  }

  Future<int> getTodayTotalMinutes(String userId) async {
    List<StudySession> sessions = await getSessionsForDate(
      userId,
      DateTime.now(),
    );
    int total = 0;
    for (var session in sessions) {
      total += session.durationMin;
    }
    return total;
  }

  Future<void> addManualSession(StudySession session) async {
    await _firestore.collection('study_sessions').add(session.toMap());
  }

  Map<String, int> getMinutesByLesson(List<StudySession> sessions) {
    Map<String, int> result = {};
    for (var session in sessions) {
      if (result.containsKey(session.lessonName)) {
        result[session.lessonName] =
            result[session.lessonName]! + session.durationMin;
      } else {
        result[session.lessonName] = session.durationMin;
      }
    }
    return result;
  }

  Future<void> updateGoals(String userId, int daily, int weekly) async {
    await _firestore.collection('goals').doc(userId).set({
      'dailyMin': daily,
      'weeklyMin': weekly,
    });
    await _firestore.collection('users').doc(userId).update({
      'dailyGoalMin': daily,
      'weeklyGoalMin': weekly,
    });
  }

  Future<Map<String, int>> getGoals(String userId) async {
    DocumentSnapshot doc = await _firestore
        .collection('goals')
        .doc(userId)
        .get();
    if (doc.exists) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      return {
        'dailyMin': data['dailyMin'] ?? 60,
        'weeklyMin': data['weeklyMin'] ?? 420,
      };
    }
    return {'dailyMin': 60, 'weeklyMin': 420};
  }

  Stream<List<Post>> getPostsStream() {
    return _firestore
        .collection('posts')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Post.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  Future<void> addPost(Post post) async {
    await _firestore.collection('posts').add(post.toMap());
  }

  Future<int> getWeeklyTotalMinutes(String userId) async {
    List<StudySession> sessions = await getLast7DaysSessions(userId);
    int total = 0;
    for (var session in sessions) {
      total += session.durationMin;
    }
    return total;
  }
}
