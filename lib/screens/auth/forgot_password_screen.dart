import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/motion.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final FlowController flow;
  const ForgotPasswordScreen(this.flow, {super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late String _email = widget.flow.field('loginEmail');
  bool _touched = false;
  bool get _valid => emailCheck(_email) == null;

  void _submit() {
    if (!_valid) return;
    FocusScope.of(context).unfocus();
    widget.flow.startOtp(_email, reset: true);
  }

  @override
  Widget build(BuildContext context) => AuthShell(
    flow: widget.flow, back: PageId.login, tag: 'ACCOUNT RECOVERY',
    first: 'Forgot your', emphasis: 'password?',
    subtitle: 'Enter your email to simulate a password reset.',
    body: Column(children: [
      LabeledField(
        fieldKey: const ValueKey('recovery-email'),
        label: 'Email address', hint: 'you@example.com', initial: _email,
        onChanged: (value) => setState(() {
          _email = value;
          _touched = true;
        }),
        errorText: _touched ? emailCheck(_email) : null,
        keyboard: TextInputType.emailAddress, textInputAction: TextInputAction.done,
      ),
      GoldButton('Send verification code', _valid ? _submit : null, dark: true),
      const DemoNote(),
    ]),
  );
}
