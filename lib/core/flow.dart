import 'package:flutter/foundation.dart';

enum PageId {
  splash, discover, roomTour, bookingIntro, login, role, signup, otp,
  accountVerified, forgot, resetPassword, passwordUpdated,
  property, address, documents, review, pending, approved,
  travellerDashboard, partnerDashboard,
}
enum Role { traveller, partner }

class FlowController extends ChangeNotifier {
  PageId page = PageId.splash;
  Role? role;
  bool recovery = false;
  String email = 'traveller@example.com';
  String otp = '246810';
  final Map<String, Role> _demoRoles = {'partner@example.com': Role.partner};
  final Map<String, Map<String, String>> _partnerRecords = {};
  final Map<String, String> fields = {};
  Map<String, String> property = {};
  bool hasRegistration = false;
  bool hasAuthority = false;
  String status = 'draft';
  int stage = 0;

  void go(PageId next) { page = next; notifyListeners(); }
  void selectRole(Role value) { role = value; go(PageId.signup); }
  bool get partner => role == Role.partner;
  String field(String key) => fields[key] ?? '';
  void setField(String key, String value) { fields[key] = value; }
  String prop(String key, [String fallback = '']) => property[key] ?? fallback;
  void setProp(String key, String value) { property[key] = value; }
  String get _key => email.trim().toLowerCase();
  void rememberRole() { _demoRoles[_key] = role ?? Role.traveller; }
  void startOtp(String value, {required bool reset}) {
    email = value.trim(); recovery = reset; otp = '246810'; go(PageId.otp);
  }
  void resendOtp() {
    otp = (100000 + DateTime.now().millisecondsSinceEpoch % 900000).toString();
    notifyListeners();
  }
  bool verifyOtp(String code) {
    if (code != otp) return false;
    if (recovery) { go(PageId.resetPassword); }
    else { rememberRole(); loadProperty(); go(PageId.accountVerified); }
    return true;
  }
  void login(String address) {
    email = address.trim();
    role = _demoRoles[_key] ?? Role.traveller;
    loadProperty();
    openDashboard();
  }
  void google({required bool signup}) {
    email = 'google-demo@example.com';
    if (signup) { role ??= Role.traveller; rememberRole(); loadProperty(); go(PageId.accountVerified); }
    else { login(email); }
  }
  void loadProperty() {
    property = Map<String,String>.from(_partnerRecords[_key] ?? {});
    status = property['status'] ?? (_key == 'partner@example.com' ? 'approved' : 'draft');
    stage = int.tryParse(property['stage'] ?? '') ?? 0;
    hasRegistration = property['registration'] == 'true';
    hasAuthority = property['authority'] == 'true';
  }
  void saveProperty() {
    property['status'] = status; property['stage'] = '$stage';
    property['registration'] = '$hasRegistration';
    property['authority'] = '$hasAuthority';
    _partnerRecords[_key] = Map<String,String>.from(property);
  }
  void openDashboard() {
    if (!partner) { go(PageId.travellerDashboard); return; }
    if (status == 'approved') { go(PageId.partnerDashboard); return; }
    if (status == 'pending') { go(PageId.pending); return; }
    go([PageId.property, PageId.address, PageId.documents, PageId.review][stage.clamp(0,3).toInt()]);
  }
  void logoutTraveller() {
    if (partner) return;
    role = null;
    recovery = false;
    email = 'traveller@example.com';
    otp = '246810';
    fields.clear();
    go(PageId.login);
  }
  void nextPartner(int next, PageId page) { stage = next; saveProperty(); go(page); }
  void submitProperty() { status = 'pending'; saveProperty(); go(PageId.pending); }
  void approveProperty() { status = 'approved'; saveProperty(); go(PageId.approved); }
}
