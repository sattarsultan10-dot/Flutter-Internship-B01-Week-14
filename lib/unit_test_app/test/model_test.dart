import 'package:flutter_test/flutter_test.dart';
import 'package:testing_quality_assurance/unit_test_app/models/user_model.dart';

void main() {
  test('UserModel fromJson test', () {
    final json = {'id': 1, 'name': 'Ali'};

    final user = UserModel.fromJson(json);

    expect(user.id, 1);
    expect(user.name, 'Ali');
  });

  test('UserModel toJson test', () {
    final user = UserModel(id: 1, name: 'Ali');

    final json = user.toJson();

    expect(json['id'], 1);
    expect(json['name'], 'Ali');
  });
}
