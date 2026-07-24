import 'package:flutter_test/flutter_test.dart';
import 'package:system_commander/models/operating_system.dart';
import 'package:system_commander/data/operating_systems.dart';
import 'package:system_commander/services/lmstudio_service.dart';

void main() {
  group('OperatingSystem model', () {
    test('all OS families have at least one version', () {
      for (final family in allOSFamilies) {
        expect(family.versions.isNotEmpty, isTrue,
            reason: '${family.name} has no versions');
      }
    });

    test('all OS entries have display names', () {
      for (final family in allOSFamilies) {
        for (final os in family.versions) {
          expect(os.displayName.isNotEmpty, isTrue);
        }
      }
    });
  });

  group('LMStudioSettings', () {
    test('default values are correct', () {
      final settings = LMStudioSettings();
      expect(settings.endpoint, 'http://localhost:1234/v1');
      expect(settings.model, '');
      expect(settings.temperature, 0.7);
      expect(settings.maxTokens, 500);
    });

    test('round-trip serialization', () {
      final original = LMStudioSettings(
        endpoint: 'http://test:8080/v1',
        model: 'test-model',
        temperature: 1.2,
        maxTokens: 1000,
      );
      final map = original.toMap();
      final restored = LMStudioSettings.fromMap(map);
      expect(restored.endpoint, original.endpoint);
      expect(restored.model, original.model);
      expect(restored.temperature, original.temperature);
      expect(restored.maxTokens, original.maxTokens);
    });
  });
}
