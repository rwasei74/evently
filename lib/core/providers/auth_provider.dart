import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _firebaseUser;
  UserModel? _userModel;
  bool _isLoading = false;
  String? _errorMessage;

  User? get firebaseUser => _firebaseUser;
  UserModel? get userModel => _userModel;
  bool get isLoggedIn => _firebaseUser != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  AuthProvider() {
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(User? user) async {
    _firebaseUser = user;
    if (user != null) {
      await _loadUserModel(user.uid);
    } else {
      _userModel = null;
    }
    notifyListeners();
  }

  Future<void> _loadUserModel(String uid) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(uid)
          .get()
          .timeout(const Duration(seconds: 10));
      if (doc.exists) {
        _userModel = UserModel.fromFirestore(doc);
        notifyListeners();
      }
    } catch (_) {
      // Ignore background load errors
    }
  }

  /// تسجيل مستخدم جديد
  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();
    try {
      // 1. إنشاء الحساب مع مهلة زمنية 15 ثانية لتفادي التعليق (Infinite Loading)
      final credential = await _auth
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          )
          .timeout(const Duration(seconds: 15));

      final uid = credential.user!.uid;
      final newUser = UserModel(
        uid: uid,
        name: name.trim(),
        email: email.trim(),
        createdAt: DateTime.now(),
      );

      // 2. حفظ بيانات المستخدم في Firestore بدون انتظار طويل
      // نرسلها لـ Firestore وننتظر 3 ثوانٍ كحد أقصى، لتفادي التعليق لو مفيش إنترنت أو قاعدة البيانات غير مفعلة
      try {
        await _firestore
            .collection('users')
            .doc(uid)
            .set(newUser.toFirestore())
            .timeout(const Duration(seconds: 3));
      } catch (e) {
        // نتجاهل خطأ الحفظ، لأن الـ Auth نجح والمستخدم صار مسجل، وFirestore حيرفعها لما يتوفر اتصال
      }

      _userModel = newUser;
      _setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      _setError(_mapAuthError(e.code));
    } on TimeoutException {
      _setError('ضعف في الاتصال بالإنترنت. يرجى المحاولة مجدداً.');
    } catch (e) {
      _setError('حدث خطأ غير متوقع. تأكد من إعداداتك والمحاولة مجدداً.');
    }
    
    _setLoading(false);
    return false;
  }

  /// تسجيل الدخول
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();
    try {
      await _auth
          .signInWithEmailAndPassword(
            email: email.trim(),
            password: password,
          )
          .timeout(const Duration(seconds: 15));
          
      _setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      _setError(_mapAuthError(e.code));
    } on TimeoutException {
      _setError('ضعف في الاتصال بالإنترنت. يرجى المحاولة مجدداً.');
    } catch (_) {
      _setError('حدث خطأ غير متوقع. حاول مرة أخرى.');
    }
    
    _setLoading(false);
    return false;
  }

  /// تسجيل الخروج
  Future<void> logout() async {
    await _auth.signOut();
    _userModel = null;
    notifyListeners();
  }

  /// إرسال رابط إعادة تعيين كلمة المرور
  Future<bool> resetPassword(String email) async {
    _setLoading(true);
    _clearError();
    try {
      await _auth
          .sendPasswordResetEmail(email: email.trim())
          .timeout(const Duration(seconds: 15));
          
      _setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      _setError(_mapAuthError(e.code));
    } on TimeoutException {
      _setError('ضعف في الاتصال بالإنترنت. يرجى المحاولة مجدداً.');
    } catch (_) {
      _setError('حدث خطأ غير متوقع. حاول مرة أخرى.');
    }
    
    _setLoading(false);
    return false;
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

  /// تحويل أكواد Firebase Auth إلى رسائل مفهومة
  String _mapAuthError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'البريد الإلكتروني مستخدم بالفعل.';
      case 'invalid-email':
        return 'البريد الإلكتروني غير صالح.';
      case 'weak-password':
        return 'كلمة المرور ضعيفة جداً (6 أحرف على الأقل).';
      case 'user-not-found':
        return 'لا يوجد حساب بهذا البريد الإلكتروني.';
      case 'wrong-password':
        return 'كلمة المرور غير صحيحة.';
      case 'invalid-credential':
        return 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';
      case 'user-disabled':
        return 'هذا الحساب موقوف. تواصل مع الدعم.';
      case 'too-many-requests':
        return 'محاولات كثيرة. الرجاء الانتظار ثم المحاولة مجدداً.';
      case 'network-request-failed':
        return 'تحقق من اتصالك بالإنترنت.';
      default:
        return 'حدث خطأ. حاول مرة أخرى.';
    }
  }
}
