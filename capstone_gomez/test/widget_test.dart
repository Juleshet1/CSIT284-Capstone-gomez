import 'package:flutter_test/flutter_test.dart';
import 'package:capstone_gomez/models/book.dart';
import 'package:capstone_gomez/services/auth_service.dart';

void main() {
  group('AuthService', () {
    final auth = AuthService();

    setUp(() => auth.signOut());

    test('valid credentials sign the user in', () async {
      final ok = await auth.signIn('admin@library.com', 'admin123');
      expect(ok, isTrue);
      expect(auth.isLoggedIn.value, isTrue);
    });

    test('wrong password is rejected', () async {
      final ok = await auth.signIn('admin@library.com', 'wrong');
      expect(ok, isFalse);
      expect(auth.isLoggedIn.value, isFalse);
    });

    test('email is trimmed and case-insensitive', () async {
      final ok = await auth.signIn('  ADMIN@Library.com ', 'admin123');
      expect(ok, isTrue);
    });

    test('signOut clears the session', () async {
      await auth.signIn('admin@library.com', 'admin123');
      auth.signOut();
      expect(auth.isLoggedIn.value, isFalse);
    });
  });

  group('Book model', () {
    test('stores borrow state and due date', () {
      final book = Book(
        id: '1',
        title: 'Clean Code',
        author: 'Robert C. Martin',
        category: 'Technology',
        isAvailable: true,
      );
      expect(book.dueDate, isNull);

      book.isAvailable = false;
      book.dueDate = DateTime(2026, 12, 25);
      expect(book.isAvailable, isFalse);
      expect(book.dueDate, DateTime(2026, 12, 25));
    });
  });
}