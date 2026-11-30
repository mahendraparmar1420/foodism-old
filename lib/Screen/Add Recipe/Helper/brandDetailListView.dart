import 'package:flutter/material.dart';
import 'package:foodism/Constraint/string_constraint.dart';

import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../Home_screen/model.dart';

 class BrandController extends StatefulWidget {
    BrandController({Key? key,required this.brandController}) : super(key: key);
    List<RecipeBrands> brandController;

   @override
   State<BrandController> createState() => _BrandControllerState();
 }

 class _BrandControllerState extends State<BrandController> {

   List<int> selectedIndex = [];

   @override
   Widget build(BuildContext context) {
     return ListView.builder(
           shrinkWrap: true,
           padding: EdgeInsets.all(0),
           physics: NeverScrollableScrollPhysics(),
           itemCount: widget.brandController.length,
           itemBuilder: (context,index){
             return  ListTileTheme(
                 contentPadding: EdgeInsets.zero,
                 dense: true,
                 child: ExpansionTile(
               tilePadding: EdgeInsets.all(0),
               onExpansionChanged: (bool){
                 if(selectedIndex.contains(index)){
                   selectedIndex.remove(index);
                 }
                 else{
                   selectedIndex.add(index);
                 }
                 print(selectedIndex);
                 setState((){});
               },
                   trailing: selectedIndex.contains(index) ? Icon(Icons.keyboard_arrow_up_sharp,color: AppColors.appRedColor,) : Icon(Icons.keyboard_arrow_down_sharp),
               title: Text(widget.brandController[index].brandName!.text.toString(),
                 // TextStyle(color: selectedIndex.contains(index) ? AppColors.appRedColor : Colors.black),
                 style: BrandControllerTheme.brandName(MediaQuery.of(context).size,selectedIndex.contains(index) ? AppColors.appRedColor : Colors.black),
               ),
               children: <Widget>[
                 Padding(
                   padding:  EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.025,bottom: MediaQuery.of(context).size.height * 0.01),
                   child: Row(
                     children: [
                       Expanded(
                         child: Text(widget.brandController[index].brandDetails!.text.toString() == "" || widget.brandController[index].brandDetails!.text.toString() == "null" ? "" : widget.brandController[index].brandDetails!.text.toString(),
                           maxLines: 3,
                           style: BrandControllerTheme.brandDetails(MediaQuery.of(context).size),
                         ),
                       ),
                     ]
                   ),
                 ),
               ],
             ));
           });

   }
 }
