// import 'package:flutter_test/flutter_test.dart';
// import 'package:hcm_gui/hcm_gui.dart';
// import 'package:hcm_gui/hcm_gui_platform_interface.dart';
// import 'package:hcm_gui/hcm_gui_method_channel.dart';
// import 'package:plugin_platform_interface/plugin_platform_interface.dart';
//
// class MockHcmGuiPlatform
//     with MockPlatformInterfaceMixin
//     implements HcmGuiPlatform {
//
//   @override
//   Future<String?> getPlatformVersion() => Future.value('42');
// }
//
// void main() {
//   final HcmGuiPlatform initialPlatform = HcmGuiPlatform.instance;
//
//   test('$MethodChannelHcmGui is the default instance', () {
//     expect(initialPlatform, isInstanceOf<MethodChannelHcmGui>());
//   });
//
//   test('getPlatformVersion', () async {
//     HcmGui hcmGuiPlugin = HcmGui();
//     MockHcmGuiPlatform fakePlatform = MockHcmGuiPlatform();
//     HcmGuiPlatform.instance = fakePlatform;
//
//     expect(await hcmGuiPlugin.getPlatformVersion(), '42');
//   });
// }
