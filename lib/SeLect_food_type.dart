import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:h2/ChineseItems.dart';
import 'package:h2/FastFood.dart';
import 'package:h2/Italian_Items.dart';
import 'package:h2/Dasi_Items.dart';
import 'package:h2/main.dart';

class ADDPICTURES extends StatelessWidget{

  var RestruentsNames=['Chinese','Desi','Fast Food','Italian'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
backgroundColor: Colors.pink,
        title: Text("SELECT RESTURENT",style: TextStyle(fontSize: 20),),
        centerTitle: true,
    ),
      body:FutureBuilder<ListResult>(
          future: FirebaseStorage.instance.ref('Resturents Images/').listAll(),
          builder: (context, snapshot) {
            if(snapshot.connectionState==ConnectionState.waiting){
              return Center(child: CircularProgressIndicator(),);
            }
            if(snapshot.hasError){
              return Center(child: Text("ERROR :${snapshot.hasError.toString()}"),);
            }
            if(!snapshot.hasData ||snapshot.data!.items.isEmpty){
              return Center(child: Text("ENTER DATA"),);
            }

            List<Reference> images=snapshot.data!.items;
            return ListView.builder(
              itemCount: images.length,
              itemBuilder: (context, index) {

              return FutureBuilder(
                  future: images[index].getDownloadURL(),
                  builder: (context, Urlsnapshot) {
                    if(Urlsnapshot.connectionState==ConnectionState.waiting){
                      return Center(child: CircularProgressIndicator(),);
                    }
                    if(Urlsnapshot.hasError){
                      return Center(child: Text("ERROR :${Urlsnapshot.hasError.toString()}"),);
                    }

                    return Container(

                      color: Colors.pinkAccent,


                     child: InkWell(
                       onTap: (){

                         if(index==0){
                           Navigator.push(context, MaterialPageRoute(builder: (context) => Chinese(),));
                         }
                         else if(index==1){
                           Navigator.push(context, MaterialPageRoute(builder:(context) =>Menu()));
                         }
                         else if(index==2){
                           Navigator.push(context, MaterialPageRoute(builder: (context) => FastFoodMenu(),));
                         }
                         else if(index==3){
                           Navigator.push(context, MaterialPageRoute(builder: (context) => ItalianItems(),));
                         }

                       },
                       child: Card(
                          color: Colors.pink.shade200,
                            margin: EdgeInsets.all(8),
                            child: ListTile(
                              title: Container(child: Image.network(Urlsnapshot.data!),),
                              subtitle:Center(child: Text("${RestruentsNames[index]}",style: TextStyle(fontSize: 17),)),
                              ),


                            ),



                         ),
                    );



                  },);
            },);
          },)
    );
  }

}