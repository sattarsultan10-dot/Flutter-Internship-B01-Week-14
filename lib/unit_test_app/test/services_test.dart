import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:testing_quality_assurance/unit_test_app/test/api_service.dart';

class MockApiService extends Mock implements ApiService {}

void main() {
  late MockApiService mockApiService;

  setUp(() {
    mockApiService = MockApiService();
  });

  test('Mock API test', () async {
    when(mockApiService.fetchData()).thenAnswer((_) async => 'Mock Data');

    final result = await mockApiService.fetchData();

    expect(result, 'Mock Data');
  });
}
