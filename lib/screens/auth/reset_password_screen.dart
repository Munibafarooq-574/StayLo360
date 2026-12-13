import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/motion.dart';

class ResetPasswordScreen extends StatefulWidget {
  final FlowController flow;
  const ResetPasswordScreen(this.flow, {super.key});
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  String _password = '', _confirm = '';
  bool _confirmTouched = false;
  bool get _valid => passwordCheck(_password) == null &&
      confirmPasswordCheck(_confirm, _password) == null;

  void _submit() {
    if (!_valid) return;
    FocusScope.of(context).unfocus();
    widget.flow.go(PageId.passwordUpdated);
  }

  @override
  Widget build(BuildContext context) => AuthShell(
    flow: widget.flow, back: PageId.forgot, tag: 'NEW PASSWORD',
    first: 'A fresh', emphasis: 'start.', subtitle: 'Create a new demo password.',
    body: Column(children: [
      LabeledField(
        fieldKey: const ValueKey('reset-password'),
        label: 'New password', hint: 'Create password', password: true,
        onChanged: (value) => setState(() => _password = value),
        textInputAction: TextInputAction.next,
      ),
      PasswordChecklist(_password),
      LabeledField(
        fieldKey: const ValueKey('reset-confirm'),
        label: 'Confirm password', hint: 'Repeat password', password: true,
        onChanged: (value) => setState(() {
          _confirm = value;
          _confirmTouched = true;
        }),
        errorText: _confirmTouched ? confirmPasswordCheck(_confirm, _password) : null,
        textInputAction: TextInputAction.done,
      ),
      GoldButton('Reset password', _valid ? _submit : null, dark: true),
      const DemoNote(),
    ]),
  );
}
