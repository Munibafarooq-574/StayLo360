import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/motion.dart';

class SignupScreen extends StatefulWidget {
  final FlowController flow;
  const SignupScreen(this.flow, {super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  late String _name = widget.flow.field('name');
  late String _email = widget.flow.field('email');
  late String _phone = mobileNationalNumber(widget.flow.field('phone'));
  String _password = '', _confirm = '';
  bool _nameTouched = false, _emailTouched = false, _phoneTouched = false;
  bool _confirmTouched = false;

  bool get _valid => requiredText(_name) == null &&
      emailCheck(_email) == null && pakistanMobileCheck(_phone) == null &&
      passwordCheck(_password) == null &&
      confirmPasswordCheck(_confirm, _password) == null;

  void _submit() {
    if (!_valid) return;
    FocusScope.of(context).unfocus();
    widget.flow.setField('name', _name.trim());
    widget.flow.setField('email', _email.trim());
    widget.flow.setField('phone', '+92$_phone');
    // Credentials are never persisted in the demo controller.
    widget.flow.startOtp(_email, reset: false);
  }

  @override
  Widget build(BuildContext context) => AuthShell(
    flow: widget.flow, back: PageId.role,
    tag: widget.flow.partner ? 'HOTEL PARTNER' : 'TRAVELLER ACCOUNT',
    first: 'Let’s get', emphasis: 'started.',
    subtitle: 'Create your account.', compact: true,
    body: Column(children: [
      LabeledField(
        fieldKey: const ValueKey('signup-name'),
        label: 'Full name', hint: 'Your full name', initial: _name,
        keyboard: TextInputType.name, textInputAction: TextInputAction.next,
        errorText: _nameTouched ? requiredText(_name) : null,
        onChanged: (value) => setState(() {
          _name = value;
          _nameTouched = true;
          widget.flow.setField('name', value);
        }),
      ),
      LabeledField(
        fieldKey: const ValueKey('signup-email'),
        label: 'Email address', hint: 'you@example.com', initial: _email,
        keyboard: TextInputType.emailAddress, textInputAction: TextInputAction.next,
        errorText: _emailTouched ? emailCheck(_email) : null,
        onChanged: (value) => setState(() {
          _email = value;
          _emailTouched = true;
          widget.flow.setField('email', value);
        }),
      ),
      LabeledField(
        fieldKey: const ValueKey('signup-phone'),
        label: 'Phone number', prefixText: '+92', hint: '3001234567', initial: _phone,
        keyboard: TextInputType.phone, textInputAction: TextInputAction.next,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(10)],
        errorText: _phoneTouched ? pakistanMobileCheck(_phone) : null,
        onChanged: (value) => setState(() {
          _phone = value;
          _phoneTouched = true;
          widget.flow.setField('phone', value);
        }),
      ),
      LabeledField(
        fieldKey: const ValueKey('signup-password'),
        label: 'Password', hint: 'Create password', password: true,
        textInputAction: TextInputAction.next,
        onChanged: (value) => setState(() => _password = value),
      ),
      PasswordChecklist(_password),
      LabeledField(
        fieldKey: const ValueKey('signup-confirm'),
        label: 'Confirm password', hint: 'Repeat password', password: true,
        textInputAction: TextInputAction.done,
        errorText: _confirmTouched ? confirmPasswordCheck(_confirm, _password) : null,
        onChanged: (value) => setState(() {
          _confirm = value;
          _confirmTouched = true;
        }),
      ),
      GoldButton('Create account', _valid ? _submit : null, dark: true),
      const OrDivider(),
      GoogleButton('Sign up with Google', () => widget.flow.google(signup: true)),
      const DemoNote(),
    ]),
  );
}
