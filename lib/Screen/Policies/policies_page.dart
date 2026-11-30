import 'package:flutter/material.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/component_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/appbar_global.dart';
import '../../Utils/buildRowWidget.dart';

class PoliciesScreen extends StatefulWidget {
  const PoliciesScreen({Key? key}) : super(key: key);

  @override
  State<PoliciesScreen> createState() => _PoliciesScreenState();
}

class _PoliciesScreenState extends State<PoliciesScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar:buildAppBar(name: StringConstraint.policies, context: context, size: size,backGroundColor: AppColors.scaffoldBackGroundColor,textColor: AppColors.appBarBlackText),

      // appBar: AppBarShow.appBarShow(color: Colors.white),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(15),
              topLeft: Radius.circular(15)),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.04,
              vertical: size.height * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Privacy Policy
              buildRowWidget(
                  size: size,
                  onTap: () async {
                    await launchUrl(
                        Uri.parse(StringConstraint.privacyPolicyUrl));
                  },
                  text: StringConstraint.privacyPolicy,
                  image: ImageConstraint.privacyPolicy),
              SizedBox(
                height: size.height * 0.025,
              ),



              /// Terms & Condition
              buildRowWidget(
                  size: size,
                  onTap: () async {
                    await launchUrl(
                        Uri.parse(StringConstraint.termsConditionUrl));
                  },
                  text: StringConstraint.termsCondition,
                  image: ImageConstraint.termsCondition),
              SizedBox(
                height: size.height * 0.025,
              ),
              /// Cookie Policy
              buildRowWidget(
                  size: size,
                  onTap: () async {
                    await launchUrl(
                        Uri.parse(StringConstraint.cookiePolicyUrl));
                  },
                  text: StringConstraint.cookiePolicy,
                  image: ImageConstraint.cookiePolicy),
              SizedBox(
                height: size.height * 0.025,
              ),
              /// Community Guidelines
              buildRowWidget(
                  size: size,
                  onTap: () async {
                    await launchUrl(Uri.parse(
                        StringConstraint.communityGuidelinesUrl));
                  },
                  text: StringConstraint.communityGuidelines,
                  image: ImageConstraint.communityGuidelines),
            ],
          ),
        ),
      ),
    );
  }
}
