import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/motion.dart';

class LoginScreen extends StatefulWidget {
  final FlowController flow;
  const LoginScreen(this.flow, {super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late String _email = widget.flow.field('loginEmail');
  String _password = '';
  bool _emailTouched = false, _passwordTouched = false;
  bool get _valid => emailCheck(_email) == null &&
      loginPasswordCheck(_password) == null;

  void _submit() {
    if (!_valid) return;
    FocusScope.of(context).unfocus();
    widget.flow.setField('loginEmail', _email.trim());
    widget.flow.login(_email);
  }

  @override
  Widget build(BuildContext context) => AuthShell(
    flow: widget.flow, back: PageId.bookingIntro,
    tag: 'WELCOME BACK', first: 'Good to', emphasis: 'see you.',
    subtitle: 'Sign in to your StayLo account.',
    body: Column(children: [
      LabeledField(
        fieldKey: const ValueKey('login-email'),
        label: 'Email address', hint: 'you@example.com', initial: _email,
        keyboard: TextInputType.emailAddress, textInputAction: TextInputAction.next,
        errorText: _emailTouched ? emailCheck(_email) : null,
        onChanged: (value) => setState(() {
          _email = value;
          _emailTouched = true;
        }),
      ),
      LabeledField(
        fieldKey: const ValueKey('login-password'),
        label: 'Password', hint: 'Enter password', password: true,
        textInputAction: TextInputAction.done,
        errorText: _passwordTouched ? loginPasswordCheck(_password) : null,
        onChanged: (value) => setState(() {
          _password = value;
          _passwordTouched = true;
        }),
      ),
      Align(alignment: Alignment.centerRight, child: TextButton(
        onPressed: () {
          widget.flow.setField('loginEmail', _email.trim());
          widget.flow.go(PageId.forgot);
        },
        child: const Text('Forgot password?'),
      )),
      GoldButton('Log in', _valid ? _submit : null, dark: true),
      const OrDivider(),
      GoogleButton('Continue with Google', () => widget.flow.google(signup: false)),
      TextButton(onPressed: () => widget.flow.go(PageId.role),
        child: const Text('New to StayLo? Create account', textAlign: TextAlign.center)),
      const DemoNote(),
    ]),
  );
}
