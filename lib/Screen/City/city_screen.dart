import 'package:flutter/material.dart';
import 'package:foodism/Constraint/font_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Utils/app_utils.dart';

import '../../Constraint/component_constraint.dart';
import '../../Utils/buildRedButton.dart';
import 'entity/city_response.dart';

class CityScreen extends StatefulWidget {
  const CityScreen({Key? key}) : super(key: key);

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  TextEditingController searchController = TextEditingController();
  CityData cityData = CityData();
  List<CityData> listedData = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    filterCity("");
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBarShow.appBarShow(color: Colors.white),
      body: Column(
        children: [
          Container(
              color: Colors.grey.shade200,
              height: size.height * 0.13,
              width: size.width,
              child: LayoutBuilder(builder: (context, constraint) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            StringConstraint.city,
                            style: TextStyle(
                                fontFamily: AppFont.latoRegular,
                                fontSize: constraint.maxWidth * 0.06),
                          ),
                          InkWell(
                              onTap: () {
                                AppUtils.instance.popScreen(context);
                              },
                              child: Icon(Icons.close,
                                  size: constraint.maxWidth * 0.07)),
                        ],
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: TextField(
                          cursorColor: Colors.black,
                          style: ProfileConstraint.searchTextStyle(size),
                          controller: searchController,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            border: InputBorder.none,
                            hintText: "Eg.ahmedabad",
                            hintStyle:
                            ProfileConstraint.searchHintTextStyle(size),
                            filled: true,
                            prefixIcon: Icon(
                              Icons.search,
                              color: Colors.grey,
                            ),
                          ),
                          onChanged: (value) {
                            filterCity(value);
                          },
                        ),
                      ),
                    ],
                  ),
                );
              })),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                  vertical: size.height * 0.015,
                  horizontal: size.width * 0.03),
              child: Container(
                height: size.height,
                width: size.width,
                child: ListView.builder(
                    itemCount:listedData.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.007),
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(
                              context,
                              listedData[index],
                            );
                          },
                          child: Text(
                           listedData[index].name.toString(),
                            style: ProfileConstraint.searchTextStyle(size),
                          ),
                        ),
                      );
                    }),
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: Container(
      //   height: size.height * 0.1,
      //   child: Padding(
      //     padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
      //     child: Center(
      //       child: buildButton(
      //         size: MediaQuery.of(context).size,
      //         fontSize: 0.05,
      //         heightSize: 0.08,
      //         widthSize: 0.9,
      //         text: StringConstraint.save,
      //         onTap: () {
      //           Navigator.pop(context, searchController.text);
      //         },
      //       ),
      //     ),
      //   ),
      // ),
    );
  }
  filterCity(value) {
    listedData.clear();
    if (searchController.text.isEmpty || value=="") {
      for (int i = 0; i < StringListConstraint.cityData.length; i++) {

          listedData.add(CityData(
            id: StringListConstraint.cityData[i].id,
            state: StringListConstraint.cityData[i].state,
            name: StringListConstraint.cityData[i].name,
          )
          );
        if (mounted) {
          setState(() {});
        }
      }
    }
    else {
      for (int i = 0; i < StringListConstraint.cityData.length; i++) {
        if (StringListConstraint.cityData[i].name.toString()
            .toLowerCase()
            .contains(searchController.text.toLowerCase())) {
          listedData.add(CityData(
            id: StringListConstraint.cityData[i].id,
            state: StringListConstraint.cityData[i].state,
            name: StringListConstraint.cityData[i].name,
          )
          );
        }
        if (mounted) {
          setState(() {});
        }
      }
    }
  }
}
