import 'package:flutter_test/flutter_test.dart';
import 'package:sanad/features/account/data/mock_user.dart';
import 'package:sanad/features/account/data/profile_store.dart';
import 'package:sanad/features/account/domain/user_profile.dart';

class _FakeStorage implements ProfileStorage {
  _FakeStorage([this.saved]);

  UserProfile? saved;
  int writes = 0;

  @override
  Future<UserProfile?> read() async => saved;

  @override
  Future<void> write(UserProfile profile) async {
    saved = profile;
    writes++;
  }
}

void main() {
  test('starts with the default profile when nothing is saved', () async {
    final store = ProfileStore(storage: _FakeStorage());
    await store.load();
    expect(store.profile.value.name, kMockUser.name);
  });

  test('update changes the value, notifies listeners and saves', () async {
    final storage = _FakeStorage();
    final store = ProfileStore(storage: storage);
    var notified = 0;
    store.profile.addListener(() => notified++);

    await store.update(
      const UserProfile(name: 'أحمد', phone: '01012345678', area: 'طنطا'),
    );

    expect(store.profile.value.name, 'أحمد');
    expect(notified, 1);
    expect(storage.writes, 1);
    expect(storage.saved?.area, 'طنطا');
  });

  test('a new store (app restart) loads what was saved', () async {
    final storage = _FakeStorage(
      const UserProfile(name: 'منى', phone: '01199999999'),
    );
    final store = ProfileStore(storage: storage);
    await store.load();
    expect(store.profile.value.name, 'منى');
    expect(store.profile.value.phone, '01199999999');
  });
}
