import 'package:flutter/material.dart';
import '../core/api.dart';
import '../core/palette.dart';
import '../ui/common.dart';

class ProgrammationsMetaScreen extends StatefulWidget {
  const ProgrammationsMetaScreen({super.key});
  @override State<ProgrammationsMetaScreen> createState()=>_ProgrammationsMetaScreenState();
}
class _ProgrammationsMetaScreenState extends State<ProgrammationsMetaScreen>{
  Map<String,dynamic>? cache; bool busy=true; String error='';
  @override void initState(){super.initState();load();}
  Future<void> load() async {setState(()=>busy=true);error='';try{cache=await Api.readObj('inbox/programmations_meta.json');}catch(e){error=Api.hint(e);}if(mounted)setState(()=>busy=false);}
  String date(String s){final d=DateTime.tryParse(s);if(d==null)return s;return d.toLocal().toString().replaceFirst(RegExp(r'\.\d+'),'');}
  @override Widget build(BuildContext context){final c=context.p;final posts=asArr(cache?['posts']);return RefreshIndicator(onRefresh:load,color:c.accent,child:ListView(padding:const EdgeInsets.all(14),children:[
    Text('Publications programmées depuis Meta Business Suite',style:T.body(c).copyWith(fontWeight:FontWeight.w700)),
    Text('Synchronisation en lecture seule. Aucun contrôle de publication ou suppression.',style:T.caption(c)),
    if(cache?['updated']!=null)Padding(padding:const EdgeInsets.only(top:8),child:Text('Dernière synchronisation : ${date(cache!['updated'].toString())}',style:T.caption(c))),
    if(busy)const Padding(padding:EdgeInsets.all(20),child:Center(child:CircularProgressIndicator())),
    if(error.isNotEmpty)Padding(padding:const EdgeInsets.only(top:12),child:ErrBox(error)),
    if(!busy&&posts.isEmpty)Padding(padding:const EdgeInsets.all(24),child:Text('Aucune programmation Meta trouvée.',style:T.body(c))),
    for(final raw in posts)if(raw is Map<String,dynamic>)_card(c,raw),
  ]));}
  Widget _card(Palette c,Map<String,dynamic> p){final attachments=asArr(p['attachments']);final types=attachments.map((e)=>asObj(e).os('type')).where((x)=>x.isNotEmpty).toSet();final type=types.isEmpty?'Publication texte':types.join(', ');return Container(margin:const EdgeInsets.only(top:12),padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:c.card,border:Border.all(color:c.line),borderRadius:BorderRadius.circular(17)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Row(children:[Icon(Icons.schedule_rounded,color:c.accent),const SizedBox(width:8),Expanded(child:Text(date(p.os('scheduled_publish_time')),style:T.body(c).copyWith(fontWeight:FontWeight.w800))),Text('Meta',style:T.caption(c))]),
    const SizedBox(height:9),Text(p.os('message').isEmpty?'Publication sans texte':p.os('message'),style:T.body(c)),const SizedBox(height:8),Text(type,style:T.caption(c))
  ]));}
}