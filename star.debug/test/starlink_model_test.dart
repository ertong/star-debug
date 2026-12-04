import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:star_debug/utils/starlink_model.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('models without a CADY clock generator skip the CADY ready state', () {
    for (var hw in [
      'rev4_prod1',
      'rev_mini_prod1',
      'mini1_panda_prod1',
      'rev5_prod1',
      'rev_mini2_prod1',
      'rev_mini2_prod2',
    ]) {
      expect(StarlinkModel.hasCady(hw), isFalse, reason: hw);
    }
    for (var hw in ['rev3_proto2', 'hp1_proto1', 'rev_mini_prod2']) {
      expect(StarlinkModel.hasCady(hw), isTrue, reason: hw);
    }
  });

  const images = 'assets/images/devices';

  test('dish images follow hardware families by prefix', () {
    final expected = {
      'rev1_production': 'dishy_v2.png',
      'rev2_proto4': 'dishy_v2.png',
      'rev3_proto2': 'dishy_v3.png',
      'hp1_proto1': 'dishy_hp.png',
      'hp_flat': 'dishy_hp_flat.png',
      'rev4_prod1': 'dishy_v4.png',
      'rev4_prod3': 'dishy_v4.png',
      'rev4_hp_prod1': 'dishy_v4_hp.png',
      'rev5_prod1': 'dishy_v5.png',
      'mini1_panda_prod1': 'dishy_mini.png',
      'mini1_prod3': 'dishy_mini.png',
      'rev_mini_prod1': 'dishy_mini.png',
      'rev_mini2_prod2': 'dishy_mini.png',
      'mini2_prod1': 'dishy_mini.png',
      'synthetic-dish': 'dishy_v2.png',
      '': 'dishy_v2.png',
    };
    expected.forEach((hw, image) {
      expect(StarlinkModel.dishImage(hw), '$images/$image', reason: hw);
    });
    expect(
      StarlinkModel.dishImage('hp1_proto1', actuated: false),
      '$images/dishy_hp_flat.png',
    );
    expect(StarlinkModel.defaultDishImage, '$images/dishy_v2.png');
  });

  test('router images follow the Starlink app hardware mapping', () {
    final expected = {
      'v1': 'router_gen1.png',
      'v2': 'router_gen2.png',
      'v3': 'router_gen3.png',
      'v4': 'dishy_mini.png',
      'mini_cohoused_1': 'dishy_mini.png',
      'v5': 'router_mini.png',
      'v6': 'dishy_mini.png',
      'v7': 'router_gen4.png',
      'v7_prod2': 'router_gen4.png',
      'synthetic-router': 'router_gen2.png',
      '': 'router_gen2.png',
    };
    expected.forEach((hw, image) {
      expect(StarlinkModel.routerImage(hw), '$images/$image', reason: hw);
    });
    expect(StarlinkModel.defaultRouterImage, '$images/router_gen2.png');
  });

  test('every device image is a bundled asset', () async {
    final paths = {
      StarlinkModel.defaultDishImage,
      StarlinkModel.defaultRouterImage,
      StarlinkModel.dishImage('hp1_proto1', actuated: false),
      for (var hw in [
        'rev1',
        'rev3',
        'hp1',
        'rev4',
        'rev4_hp',
        'rev5',
        'mini1',
      ])
        StarlinkModel.dishImage(hw),
      for (var hw in ['v1', 'v2', 'v3', 'v4', 'v5', 'v6', 'v7'])
        StarlinkModel.routerImage(hw),
    };
    for (var path in paths) {
      // loads through the asset bundle, as Image.asset does: fails unless pubspec.yaml bundles it
      final data = await rootBundle.load(path);
      expect(data.lengthInBytes, greaterThan(0), reason: path);
    }
  });
}
