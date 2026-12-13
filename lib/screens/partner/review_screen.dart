import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../widgets/partner_widgets.dart';
class ReviewScreen extends StatefulWidget{
 final FlowController flow;
 const ReviewScreen(this.flow,{super.key});
 @override State<ReviewScreen> createState()=>_ReviewScreenState();
}
class _ReviewScreenState extends State<ReviewScreen>{
 bool agree=false; String error='';
 @override Widget build(BuildContext context){
 final f=widget.flow;
 return PartnerShell(flow:f,step:3,back:PageId.documents,title:'One last look.',subtitle:'Review your property before submitting.',button:'Submit for verification',onNext:(){if(!agree){setState(()=>error='Confirm your information first.');return;}if(!f.hasRegistration||!f.hasAuthority){f.go(PageId.documents);return;}f.submitProperty();},body:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 _card('Property details','${f.prop('hotel')} · ${f.prop('type')}\n${f.prop('rooms')} rooms',()=>f.go(PageId.property)),
 _card('Address','${f.prop('address')}\n${f.prop('city')}, ${f.prop('province')}\n${f.prop('hotelPhone')}',()=>f.go(PageId.address)),
 _card('Verification documents',f.hasRegistration&&f.hasAuthority?'2 sample documents attached':'Documents missing',()=>f.go(PageId.documents)),
 CheckboxListTile(contentPadding:EdgeInsets.zero,value:agree,onChanged:(v)=>setState(()=>agree=v??false),title:const Text('I confirm the information is accurate and I have authority to list this property.',style:TextStyle(fontSize:12)),controlAffinity:ListTileControlAffinity.leading),
 if(error.isNotEmpty)Text(error,style:const TextStyle(color:Colors.red))
 ]));
 }
 Widget _card(String title,String detail,VoidCallback edit)=>Card(color:Colors.white,child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[Expanded(child:Text(title,style:const TextStyle(fontWeight:FontWeight.bold,color:forest))),TextButton(onPressed:edit,child:const Text('Edit'))]),Text(detail,style:const TextStyle(color:muted,height:1.5))])));
}
