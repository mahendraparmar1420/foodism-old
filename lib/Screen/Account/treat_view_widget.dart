import 'package:animations/animations.dart';
import 'package:flutter/material.dart';

import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/component_constraint.dart';
import '../../../Constraint/image_constraint.dart';
import '../Home_screen/Events/upcoming_events_view.dart';
import '../Home_screen/Helper/inkwell.dart';
import '../Home_screen/Treats/model/bloc/treat_add_bookmark_bloc.dart';
import '../Home_screen/Treats/model/bloc/treat_remove_bookmark_bloc.dart';
import '../Home_screen/Treats/model/entity/vlog_list_reponse.dart';

class AccountTreatViewWidget extends StatefulWidget {
  final Size size;
  final TreatListData treatList;
  final int index;
  final VoidCallback openContainer;

  const AccountTreatViewWidget(
      {Key? key,
      required this.size,
      required this.treatList,
      required this.index,
      required this.openContainer})
      : super(key: key);

  @override
  State<AccountTreatViewWidget> createState() => _AccountTreatViewWidgetState();
}

class _AccountTreatViewWidgetState extends State<AccountTreatViewWidget> {
  TreatBookMarkAddBloc treatBookMarkAddBloc = TreatBookMarkAddBloc();
  TreatBookMarkRemoveBloc treatBookMarkRemoveBloc = TreatBookMarkRemoveBloc();
  ContainerTransitionType _transitionType = ContainerTransitionType.fade;

  void _showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
    if (isMarkedAsDone ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Marked as done!'),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return InkWellOverlay(
      openContainer: widget.openContainer,
      child: Stack(children: [
        Container(
          decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.all(Radius.circular(10))),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                height: size.height * 0.15,
                width: size.width,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10)),
                  child: ViewImage(
                    url: '${widget.treatList.coverPhoto}',
                  ),
                )),
            Flexible(
              child: Container(
                //  color: Colors.yellow,
                width: size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: size.width * 0.01),
                        child: Container(
                          //  color: Colors.red,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.treatList.title.toString(),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: ProfileConstraint
                                    .profileRecipeNameTextStyle(size),
                              ),
                              // Row(
                              //   children: [
                              //     Text(
                              //       "4.3",
                              //       maxLines: 1,
                              //       style: TextStyle(
                              //           color: AppColors
                              //               .primaryColor,
                              //           fontFamily:
                              //           AppFont.cooperMdBT,
                              //           fontSize:
                              //           size.width * 0.035),
                              //     ),
                              //     Icon(
                              //       Icons.star,
                              //       size: size.width * 0.04,
                              //       color:
                              //       AppColors.primaryColor,
                              //     )
                              //   ],
                              // ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
        IgnorePointer(
          child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              height: size.height * 0.15,
              width: size.width,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.005,
                      horizontal: size.width * 0.01),
                  child: Image.asset(
                    ImageConstraint.videoIcon,
                    width: size.height * 0.05,
                    color: Colors.white,
                  ),
                ),
              )),
        )
      ]),
    );
  }
}
