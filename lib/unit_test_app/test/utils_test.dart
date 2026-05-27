import 'package:flutter_test/flutter_test.dart';
import 'package:testing_quality_assurance/unit_test_app/utils/validation_utils.dart';

void main() {
  test('Valid email test', () {
    expect(ValidationUtils.isEmailValid('test@gmail.com'), true);
  });

  test('Invalid email test', () {
    expect(ValidationUtils.isEmailValid('testgmail.com'), false);
  });

  test('Valid password test', () {
    expect(ValidationUtils.isPasswordValid('123456'), true);
  });

  test('Invalid password test', () {
    expect(ValidationUtils.isPasswordValid('123'), false);
  });
}
