import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../widgets/partner_widgets.dart';
class DocumentsScreen extends StatefulWidget{
 final FlowController flow;
 const DocumentsScreen(this.flow,{super.key});
 @override State<DocumentsScreen> createState()=>_DocumentsScreenState();
}
class _DocumentsScreenState extends State<DocumentsScreen>{
 String error='';
 @override Widget build(BuildContext context){
 final f=widget.flow;
 return PartnerShell(flow:f,step:2,back:PageId.address,title:'Verify your property.',subtitle:'A trusted stay starts with a verified partner.',onNext:(){if(!f.hasRegistration||!f.hasAuthority){setState(()=>error='Add both sample documents to continue.');return;}f.nextPartner(3,PageId.review);},body:Column(children:[
 const InfoPanel(Icons.lock_outline,'Private and secure','Demo only. Do not upload real identity or business documents.'),
 const SizedBox(height:16),_doc('Hotel registration / licence','registration-demo.pdf',f.hasRegistration,()=>setState(()=>f.hasRegistration=!f.hasRegistration)),
 const SizedBox(height:12),_doc('Ownership / authority proof','authority-demo.pdf',f.hasAuthority,()=>setState(()=>f.hasAuthority=!f.hasAuthority)),
 if(error.isNotEmpty)Padding(padding:const EdgeInsets.only(top:12),child:Text(error,style:const TextStyle(color:Colors.red)))
 ]));
 }
 Widget _doc(String label,String filename,bool added,VoidCallback action)=>Container(width:double.infinity,padding:const EdgeInsets.all(16),decoration:BoxDecoration(color:Colors.white,border:Border.all(color:added?forest:Colors.black12),borderRadius:BorderRadius.circular(16)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Row(children:[Icon(added?Icons.check_circle:Icons.upload_file,color:forest),const SizedBox(width:9),Expanded(child:Text(label,style:const TextStyle(fontWeight:FontWeight.bold)))]),
 const SizedBox(height:8),Text(added?filename:'Use a simulated document for this frontend demo.',style:const TextStyle(fontSize:12,color:muted)),TextButton(onPressed:action,child:Text(added?'Remove document':'Add sample document'))
 ]));
}
