import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/partner_widgets.dart';
class PropertyScreen extends StatelessWidget{
 final FlowController flow;
 const PropertyScreen(this.flow,{super.key});
 @override Widget build(BuildContext context){
 final form=GlobalKey<FormState>();
 return PartnerShell(flow:flow,step:0,back:PageId.accountVerified,title:'Tell us about your hotel.',subtitle:'Let’s build your property profile.',onNext:(){if(form.currentState!.validate())flow.nextPartner(1,PageId.address);},body:Form(key:form,child:Column(children:[
 LabeledField(label:'Property name',hint:'e.g. Pine Valley Lodge',initial:flow.prop('hotel'),onChanged:(v)=>flow.setProp('hotel',v),validator:requiredText),
 PropertyDropdown(label:'Property type',initial:flow.prop('type'),options:const ['Hotel','Resort','Guest house','Lodge','Apartment','Villa'],onChanged:(v)=>flow.setProp('type',v)),
 LabeledField(label:'Total rooms',hint:'e.g. 12',initial:flow.prop('rooms'),onChanged:(v)=>flow.setProp('rooms',v),keyboard:TextInputType.number,validator:(v)=>(int.tryParse(v??'')??0)>0?null:'Enter a positive number'),
 LabeledField(label:'About your property',hint:'Describe your property',initial:flow.prop('description'),onChanged:(v)=>flow.setProp('description',v),maxLines:3),
 const InfoPanel(Icons.hotel_outlined,'Make your listing stand out','You can add rooms, photos and 360° tours after approval.')
 ])));
 }
}
