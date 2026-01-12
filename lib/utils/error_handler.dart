import 'package:firebase_auth/firebase_auth.dart';

class ErrorHandler {
  static String getAuthErrorMessage(dynamic error) {
    String originalMessage = error.toString();
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          return 'Bu e-posta adresiyle kayıtlı bir hesap bulunamadı.\n($originalMessage)';
        case 'wrong-password':
          return 'Girdiğiniz şifre yanlış. Lütfen tekrar deneyin.\n($originalMessage)';
        case 'invalid-email':
          return 'Geçersiz e-posta adresi formatı.\n($originalMessage)';
        case 'user-disabled':
          return 'Bu hesap devre dışı bırakılmış.\n($originalMessage)';
        case 'too-many-requests':
          return 'Çok fazla başarısız deneme.\n($originalMessage)';
        case 'email-already-in-use':
          return 'Bu e-posta adresi zaten kullanılıyor.\n($originalMessage)';
        case 'weak-password':
          return 'Şifre çok zayıf. En az 6 karakter kullanın.\n($originalMessage)';
        case 'invalid-credential':
          return 'E-posta veya şifre hatalı.\n($originalMessage)';
        case 'network-request-failed':
          return 'İnternet bağlantınızı kontrol edin.\n($originalMessage)';
        default:
          return 'Bir hata oluştu. Lütfen tekrar deneyin.\n($originalMessage)';
      }
    }
    return 'Bir hata oluştu. Lütfen tekrar deneyin.\n($originalMessage)';
  }

  static String getFirestoreErrorMessage(dynamic error) {
    String errorString = error.toString().toLowerCase();
    if (errorString.contains('permission-denied')) {
      return 'Bu işlem için yetkiniz bulunmuyor.\n($error)';
    } else if (errorString.contains('not-found')) {
      return 'İstenen veri bulunamadı.\n($error)';
    } else if (errorString.contains('unavailable')) {
      return 'Sunucu şu anda kullanılamıyor.\n($error)';
    } else if (errorString.contains('network')) {
      return 'İnternet bağlantınızı kontrol edin.\n($error)';
    }
    return 'Veri işlenirken bir hata oluştu.\n($error)';
  }

  static String getStorageErrorMessage(dynamic error) {
    String errorString = error.toString().toLowerCase();
    if (errorString.contains('unauthorized')) {
      return 'Dosya yükleme yetkiniz bulunmuyor.\n($error)';
    } else if (errorString.contains('canceled')) {
      return 'Yükleme iptal edildi.\n($error)';
    } else if (errorString.contains('object-not-found')) {
      return 'Dosya bulunamadı.\n($error)';
    } else if (errorString.contains('quota-exceeded')) {
      return 'Depolama alanı dolu.\n($error)';
    }
    return 'Dosya işlenirken bir hata oluştu.\n($error)';
  }
}
