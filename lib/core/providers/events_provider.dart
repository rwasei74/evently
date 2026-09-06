import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../screens/home/models/event_model.dart';

class EventsProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<EventModel> _events = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<EventModel> get events => _events;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// جلب الأيفنتات كـ Stream — يتحدث تلقائياً عند أي تغيير في Firestore
  Stream<List<EventModel>> getEventsStream(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('events')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => EventModel.fromFirestore(doc))
          .toList();
    });
  }

  /// إضافة إيفنت جديد في Firestore
  Future<bool> addEvent({
    required String userId,
    required EventModel event,
  }) async {
    _setLoading(true);
    _clearError();
    try {
      // إرسال البيانات للفايرستور (الـ Firestore سيحفظها محلياً ويرفعها فور توفر إنترنت)
      _firestore
          .collection('users')
          .doc(userId)
          .collection('events')
          .add(event.toFirestore());
          
      // تأخير بسيط لمحاكاة التحميل وإعطاء وقت للـ Stream ليقرأ البيانات
      await Future.delayed(const Duration(milliseconds: 300));
      
      _setLoading(false);
      return true;
    } catch (e) {
      _setError('فشل في إضافة الفعالية. حاول مرة أخرى.');
      _setLoading(false);
      return false;
    }
  }

  /// تحديث إيفنت موجود في Firestore
  Future<bool> updateEvent({
    required String userId,
    required EventModel event,
  }) async {
    _setLoading(true);
    _clearError();
    try {
      _firestore
          .collection('users')
          .doc(userId)
          .collection('events')
          .doc(event.id)
          .update(event.toFirestoreUpdate());
          
      await Future.delayed(const Duration(milliseconds: 300));
      
      _setLoading(false);
      return true;
    } catch (e) {
      _setError('فشل في تحديث الفعالية. حاول مرة أخرى.');
      _setLoading(false);
      return false;
    }
  }

  /// حذف إيفنت من Firestore
  Future<bool> deleteEvent({
    required String userId,
    required String eventId,
  }) async {
    _setLoading(true);
    _clearError();
    try {
      _firestore
          .collection('users')
          .doc(userId)
          .collection('events')
          .doc(eventId)
          .delete();
          
      await Future.delayed(const Duration(milliseconds: 300));
      
      _setLoading(false);
      return true;
    } catch (e) {
      _setError('فشل في حذف الفعالية. حاول مرة أخرى.');
      _setLoading(false);
      return false;
    }
  }

  /// تحديث حالة المفضلة في Firestore
  Future<void> toggleFavorite({
    required String userId,
    required String eventId,
    required bool isFavorite,
  }) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('events')
          .doc(eventId)
          .update({'isFavorite': isFavorite});
    } catch (_) {
      // نتجاهل الخطأ بصمت
    }
  }

  void _setLoading(bool val) {
    _isLoading = val;
    notifyListeners();
  }

  void _setError(String msg) {
    _errorMessage = msg;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  void clearError() {
    _clearError();
    notifyListeners();
  }
}
