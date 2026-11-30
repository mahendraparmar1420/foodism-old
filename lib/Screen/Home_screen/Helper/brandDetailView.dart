import 'package:flutter/material.dart';

import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../Recipes/model/entity/recipe_detailed_response.dart';

class BrandDetailedView extends StatefulWidget {
  BrandDetailedView({Key? key, required this.brandController})
      : super(key: key);
  List<Brands>? brandController;

  @override
  State<BrandDetailedView> createState() => _BrandDetailedViewState();
}

class _BrandDetailedViewState extends State<BrandDetailedView> {
  List<int> selectedIndex = [];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.all(0),
        physics: NeverScrollableScrollPhysics(),
        itemCount: widget.brandController!.length,
        itemBuilder: (context, index) {
          return ListTileTheme(
              contentPadding: EdgeInsets.zero,
              dense: true,
              child: ExpansionTile(
                tilePadding: EdgeInsets.all(0),
                onExpansionChanged: (bool) {
                  if (selectedIndex.contains(index)) {
                    selectedIndex.remove(index);
                  } else {
                    selectedIndex.add(index);
                  }
                  print(selectedIndex);
                  setState(() {});
                },
                trailing: selectedIndex.contains(index)
                    ? Icon(
                        Icons.keyboard_arrow_up_sharp,
                        color: AppColors.appRedColor,
                      )
                    : Icon(Icons.keyboard_arrow_down_sharp),
                title: Text(
                  widget.brandController![index].title.toString(),
                  // TextStyle(color: selectedIndex.contains(index) ? AppColors.appRedColor : Colors.black),
                  style: BrandControllerTheme.brandName(
                      MediaQuery.of(context).size,
                      selectedIndex.contains(index)
                          ? AppColors.appRedColor
                          : Colors.black),
                ),
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.025,
                        bottom: MediaQuery.of(context).size.height * 0.01),
                    child: Row(
                      children: [
                        Text(
                          widget.brandController![index].description
                                          .toString() ==
                                      "" ||
                                  widget.brandController![index].description
                                          .toString() ==
                                      "null"
                              ? ""
                              : widget.brandController![index].description
                                  .toString(),
                          style: BrandControllerTheme.brandDetails(
                              MediaQuery.of(context).size),
                        ),
                      ],
                    ),
                  ),
                ],
              ));
        });
  }
}
