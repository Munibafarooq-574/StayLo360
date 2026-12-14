import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../core/validation.dart';
import '../../widgets/partner_widgets.dart';

class ReviewScreen extends StatefulWidget {
  final FlowController flow;
  final Future<bool> Function(Uri)? openMapLink;
  const ReviewScreen(this.flow, {super.key, this.openMapLink});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  bool agree = false;
  String error = '';

  Future<void> _openMapLink(String value) async {
    final link = value.trim();
    if (mapsLinkCheck(link) != null) return;
    var opened = false;
    try {
      final uri = Uri.parse(link);
      final opener = widget.openMapLink;
      opened = opener != null
        ? await opener(uri)
        : await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // An unavailable platform handler also receives the fallback message.
      opened = false;
    }
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open Google Maps link.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.flow;
    final mapLink = f.prop('mapLink');
    return PartnerShell(
      flow: f, step: 3, back: PageId.documents,
      title: 'One last look.',
      subtitle: 'Review your property before submitting.',
      button: 'Submit for verification',
      onNext: () {
        if (!agree) {
          setState(() => error = 'Confirm your information first.');
          return;
        }
        if (!f.hasRegistration || !f.hasAuthority) {
          f.go(PageId.documents);
          return;
        }
        f.submitProperty();
      },
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _ReviewCard(
          title: 'Property details', icon: Icons.hotel_outlined,
          editKey: const ValueKey('review-edit-property'),
          onEdit: () => f.go(PageId.property),
          children: [
            _ReviewField('Property name', f.prop('hotel')),
            _ReviewField('Property type', f.prop('type')),
            _ReviewField('Total rooms', f.prop('rooms')),
            _ReviewField('About your property', f.prop('description')),
          ],
        ),
        _ReviewCard(
          title: 'Address', icon: Icons.location_on_outlined,
          editKey: const ValueKey('review-edit-address'),
          onEdit: () => f.go(PageId.address),
          children: [
            _ReviewField('Province / region', f.prop('province')),
            _ReviewField('City / district', f.prop('city')),
            _ReviewField('Complete address', f.prop('address')),
            _ReviewField('Property phone', f.prop('hotelPhone')),
            _ReviewField('Google Maps link', mapLink,
              onTap: mapsLinkCheck(mapLink) == null
                ? () => _openMapLink(mapLink) : null),
          ],
        ),
        _ReviewCard(
          title: 'Verification documents', icon: Icons.description_outlined,
          editKey: const ValueKey('review-edit-documents'),
          onEdit: () => f.go(PageId.documents),
          children: [
            _ReviewDocument(
              title: 'Hotel registration / licence',
              fileName: 'registration-demo.pdf', attached: f.hasRegistration),
            _ReviewDocument(
              title: 'Ownership / authority proof',
              fileName: 'authority-demo.pdf', attached: f.hasAuthority),
            const Text('Sample documents only — no real verification.',
              style: TextStyle(fontSize: 12, color: muted)),
          ],
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero, value: agree,
          onChanged: (v) => setState(() => agree = v ?? false),
          title: const Text(
            'I confirm the information is accurate and I have authority to list this property.',
            style: TextStyle(fontSize: 12)),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        if (error.isNotEmpty)
          Text(error, style: const TextStyle(color: validationError)),
      ]),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Key editKey;
  final VoidCallback onEdit;
  final List<Widget> children;

  const _ReviewCard({required this.title, required this.icon,
    required this.editKey, required this.onEdit, required this.children});

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 12),
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16), side: const BorderSide(color: sage)),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(color: sage, borderRadius: BorderRadius.circular(11)),
            child: Icon(icon, color: forest, size: 21),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(title,
            style: const TextStyle(color: forest, fontSize: 16, fontWeight: FontWeight.bold))),
          TextButton(
            key: editKey,
            onPressed: onEdit,
            style: TextButton.styleFrom(foregroundColor: forest,
              minimumSize: const Size(48, 48),
              padding: const EdgeInsets.symmetric(horizontal: 8)),
            child: const Text('Edit'),
          ),
        ]),
        const Divider(color: sage, height: 18),
        for (int i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          children[i],
        ],
      ]),
    ),
  );
}

class _ReviewField extends StatelessWidget {
  final String label, value;
  final VoidCallback? onTap;
  const _ReviewField(this.label, this.value, {this.onTap});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: muted, fontSize: 12,
        fontWeight: FontWeight.w600)),
      const SizedBox(height: 3),
      if (onTap != null)
        TextButton(
          key: const ValueKey('review-map-link'),
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: Colors.blue.shade800,
            minimumSize: const Size(48, 48),
            padding: EdgeInsets.zero,
            alignment: Alignment.centerLeft,
            textStyle: const TextStyle(fontSize: 14, height: 1.4),
          ),
          child: Text(value.trim(), softWrap: true,
            style: TextStyle(color: Colors.blue.shade800,
              decoration: TextDecoration.underline,
              decorationColor: Colors.blue.shade800)),
        )
      else
        Text(value.trim().isEmpty ? 'Not provided' : value,
          style: const TextStyle(color: ink, fontSize: 14, height: 1.4)),
    ],
  );
}

class _ReviewDocument extends StatelessWidget {
  final String title, fileName;
  final bool attached;
  const _ReviewDocument({required this.title, required this.fileName,
    required this.attached});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: mist, borderRadius: BorderRadius.circular(12)),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(attached ? Icons.check_circle_outline : Icons.info_outline,
        size: 22, color: attached ? validationSuccess : validationError),
      const SizedBox(width: 9),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: ink,
          fontWeight: FontWeight.w600, fontSize: 13)),
        const SizedBox(height: 4),
        if (attached) ...[
          Text(fileName, style: const TextStyle(color: muted, fontSize: 12)),
          const SizedBox(height: 3),
        ],
        Text(attached ? 'Attached' : 'Not attached',
          style: TextStyle(color: attached ? validationSuccess : validationError,
            fontWeight: FontWeight.w600, fontSize: 12)),
      ])),
    ]),
  );
}
