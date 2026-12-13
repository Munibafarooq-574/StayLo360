import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/partner_widgets.dart';
class AddressScreen extends StatelessWidget{
 final FlowController flow;
 const AddressScreen(this.flow,{super.key});
 @override Widget build(BuildContext context){
 final form=GlobalKey<FormState>();
 return PartnerShell(flow:flow,step:1,back:PageId.property,title:'Where are you located?',subtitle:'Help guests find your property.',onNext:(){if(form.currentState!.validate())flow.nextPartner(2,PageId.documents);},body:Form(key:form,child:Column(children:[
 PropertyDropdown(label:'Province / region',initial:flow.prop('province'),options:const ['Khyber Pakhtunkhwa','Punjab','Sindh','Balochistan','Gilgit-Baltistan','Azad Jammu & Kashmir','Islamabad Capital Territory'],onChanged:(v)=>flow.setProp('province',v)),
 LabeledField(label:'City / district',hint:'e.g. Swat',initial:flow.prop('city'),onChanged:(v)=>flow.setProp('city',v),validator:requiredText),
 LabeledField(label:'Complete address',hint:'Street, area and landmark',initial:flow.prop('address'),onChanged:(v)=>flow.setProp('address',v),maxLines:2,validator:requiredText),
 LabeledField(label:'Property phone',hint:'+92 300 0000000',initial:flow.prop('hotelPhone'),onChanged:(v)=>flow.setProp('hotelPhone',v),keyboard:TextInputType.phone,validator:requiredText),
 const InfoPanel(Icons.location_on_outlined,'Location preview','The final app can connect to a map to verify your property pin.')
 ])));
 }
}
