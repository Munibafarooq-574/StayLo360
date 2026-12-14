import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/partner_widgets.dart';

class AddressScreen extends StatefulWidget {
  final FlowController flow;
  const AddressScreen(this.flow, {super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final _form = GlobalKey<FormState>();
  final _edited = <String>{};
  static const _regions = ['Khyber Pakhtunkhwa', 'Punjab', 'Sindh',
    'Balochistan', 'Gilgit-Baltistan', 'Azad Jammu & Kashmir',
    'Islamabad Capital Territory'];
  late String _phone;
  FlowController get flow => widget.flow;

  @override
  void initState() {
    super.initState();
    _phone = mobileNationalNumber(flow.prop('hotelPhone'));
  }

  void _change(String key, String value) => setState(() {
    _edited.add(key);
    flow.setProp(key, value);
  });

  bool get _valid => _regions.contains(flow.prop('province')) &&
    requiredText(flow.prop('city')) == null &&
    requiredText(flow.prop('address')) == null &&
    pakistanMobileCheck(_phone) == null &&
    mapsLinkCheck(flow.prop('mapLink')) == null;

  @override
  Widget build(BuildContext context) => PartnerShell(
    flow: flow, step: 1, back: PageId.property,
    title: 'Where are you located?', subtitle: 'Help guests find your property.',
    onNext: _valid ? () {
      if (!_form.currentState!.validate()) return;
      flow.setProp('hotelPhone', '+92$_phone');
      flow.setProp('mapLink', flow.prop('mapLink').trim());
      flow.nextPartner(2, PageId.documents);
    } : null,
    body: Form(key: _form, child: Column(children: [
      PropertyDropdown(label: 'Province / region', initial: flow.prop('province'),
        options: _regions, onChanged: (v) => _change('province', v)),
      LabeledField(label: 'City / district', hint: 'e.g. Swat',
        fieldKey: const ValueKey('property-city'), initial: flow.prop('city'),
        onChanged: (v) => _change('city', v), validator: requiredText,
        errorText: _edited.contains('city') ? requiredText(flow.prop('city')) : null),
      LabeledField(label: 'Complete address', hint: 'Street, area and landmark',
        fieldKey: const ValueKey('property-address'), initial: flow.prop('address'),
        onChanged: (v) => _change('address', v), maxLines: 2,
        validator: requiredText,
        errorText: _edited.contains('address') ? requiredText(flow.prop('address')) : null),
      LabeledField(label: 'Property phone', hint: '300 1234567',
        fieldKey: const ValueKey('property-phone'), initial: _phone,
        prefixText: '+92', keyboard: TextInputType.phone,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (v) => setState(() {
          _edited.add('hotelPhone');
          _phone = v;
          flow.setProp('hotelPhone', v);
        }),
        errorText: _edited.contains('hotelPhone') || _phone.isNotEmpty
          ? pakistanMobileCheck(_phone) : null),
      LabeledField(label: 'Google Maps link', hint: 'https://maps.app.goo.gl/...',
        fieldKey: const ValueKey('property-map-link'), initial: flow.prop('mapLink'),
        keyboard: TextInputType.url, onChanged: (v) => _change('mapLink', v),
        errorText: _edited.contains('mapLink') || flow.prop('mapLink').isNotEmpty
          ? mapsLinkCheck(flow.prop('mapLink')) : null),
      const InfoPanel(Icons.location_on_outlined, 'Share your property pin',
        'Open Google Maps, select your property, tap Share and paste the link here. '
        'Demo only: the destination is not verified.'),
    ])),
  );
}
