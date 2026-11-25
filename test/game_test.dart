import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_bosta_uzay/oyun_bosta_uzay.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(bostaUzayConfig.title.length, 33);
    expect(bostaUzayConfig.tagline.length, 33);
    for (final s in bostaUzayConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(bostaUzayConfig.gameId, bostaUzayId);
    expect(bostaUzayRules.gameId, bostaUzayId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(bostaUzayRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: bostaUzayId, optionalMechanics: bostaUzayRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(bostaUzayRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
