import 'package:flutter_test/flutter_test.dart';
import 'package:staylo360/core/flow.dart';

void main(){
 test('Traveller signup proceeds to traveller dashboard boundary',(){
  final flow=FlowController();
  flow.selectRole(Role.traveller);
  flow.startOtp('test@example.com',reset:false);
  expect(flow.verifyOtp('000000'),false);
  expect(flow.verifyOtp('246810'),true);
  expect(flow.page,PageId.accountVerified);
  flow.openDashboard();
  expect(flow.page,PageId.travellerDashboard);
  flow.dispose();
 });
 test('Partner must complete verification route',(){
  final flow=FlowController();
  flow.selectRole(Role.partner);
  flow.startOtp('hotel@example.com',reset:false);
  flow.verifyOtp('246810');
  flow.openDashboard();
  expect(flow.page,PageId.property);
  flow.nextPartner(1,PageId.address);
  flow.nextPartner(2,PageId.documents);
  flow.hasRegistration=true;
  flow.hasAuthority=true;
  flow.nextPartner(3,PageId.review);
  flow.submitProperty();
  expect(flow.page,PageId.pending);
  flow.approveProperty();
  flow.openDashboard();
  expect(flow.page,PageId.partnerDashboard);
  flow.dispose();
 });
 test('Recovery verifies code before showing reset form',(){
  final flow=FlowController();
  flow.startOtp('test@example.com',reset:true);
  expect(flow.verifyOtp('246810'),true);
  expect(flow.page,PageId.resetPassword);
  flow.dispose();
 });
}
