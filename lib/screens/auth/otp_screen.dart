import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/motion.dart';

class OtpScreen extends StatefulWidget {
  final FlowController flow;
  const OtpScreen(this.flow, {super.key});
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final controllers = List.generate(6, (_) => TextEditingController());
  final nodes = List.generate(6, (_) => FocusNode());
  String error = '';
  String get _code => controllers.map((controller) => controller.text).join();
  bool get _complete => RegExp(r'^[0-9]{6}$').hasMatch(_code);

  void _verify() {
    if (!_complete) return;
    FocusScope.of(context).unfocus();
    if (!widget.flow.verifyOtp(_code)) {
      setState(() => error = 'Incorrect code. Try again.');
    }
  }

  void _resend() {
    widget.flow.resendOtp();
    for (final controller in controllers) {
      controller.clear();
    }
    setState(() => error = '');
    nodes.first.requestFocus();
  }

  @override
  void dispose() {
    for (final controller in controllers) {
      controller.dispose();
    }
    for (final node in nodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final flow = widget.flow;
    return AuthShell(
      flow: flow, back: flow.recovery ? PageId.forgot : PageId.signup,
      tag: 'DEMO VERIFICATION', first: 'Check your', emphasis: 'inbox.',
      subtitle: 'Enter the six-digit demo code below. No actual email is sent.',
      body: Column(children: [
        const CircleAvatar(radius: 33, backgroundColor: sage,
          child: Icon(Icons.mark_email_unread_outlined, color: forest, size: 32)),
        const SizedBox(height: 15),
        Text(flow.email, textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold, color: forest)),
        const SizedBox(height: 16),
        Row(children: [
          for (var index = 0; index < 6; index++)
            Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Semantics(label: 'Verification digit ${index + 1}',
                child: TextField(
                  key: ValueKey('otp-$index'),
                  controller: controllers[index], focusNode: nodes[index],
                  textAlign: TextAlign.center, keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(1)],
                  onChanged: (value) {
                    setState(() => error = '');
                    if (value.isNotEmpty && index < 5) nodes[index + 1].requestFocus();
                    if (value.isEmpty && index > 0) nodes[index - 1].requestFocus();
                  },
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(vertical: 14), hintText: '–'),
                ),
              ),
            )),
        ]),
        if (error.isNotEmpty)
          Padding(padding: const EdgeInsets.only(top: 8),
            child: Text(error, style: const TextStyle(color: validationError))),
        const SizedBox(height: 18),
        GoldButton('Verify email', _complete ? _verify : null, dark: true),
        TextButton(onPressed: _resend, child: const Text('Resend code')),
        Text('Demo email code: ${flow.otp}', style: const TextStyle(color: muted, fontSize: 12)),
        const DemoNote(),
      ]),
    );
  }
}
