import 'package:flutter/material.dart';
import 'package:inspire_me/constants/app_list.dart';
import 'package:inspire_me/providers/theme_provider.dart';
import 'package:inspire_me/providers/user_provider.dart';
import 'package:inspire_me/screens/login.dart';
import 'package:inspire_me/screens/master.dart';
import 'package:inspire_me/screens/splash.dart';
import 'package:inspire_me/utils/app_assets_path.dart';
import 'package:inspire_me/utils/app_colors.dart';
import 'package:inspire_me/utils/app_dialogs.dart';
import 'package:provider/provider.dart';

class CustomDrawer extends StatelessWidget {
  CustomDrawer({super.key});
  final List<Map<String, dynamic>> pages = [
    {
      "label": "Home",
      "icon": Icon(Icons.home, color: AppColors.appWhiteColor),
      "screen": MasterScreen(),
    },
  ];

  void onDialogTap(BuildContext context) {
    Navigator.of(context).pop();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  void logout(BuildContext context) {
    AppDialogs.showCustomDialog(
      context,
      "Success",
      "Logout Successfully",
      onDialogTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.appGradientColor1, AppColors.appGradientColor2],
          ),
        ),
        child: DrawerHeader(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.appWhiteColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: IconButton(
                    onPressed: () {
                      print("close the drawer ");
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.close, color: AppColors.appQouteBoxColor),
                  ),
                ),
              ),

              Transform.translate(
                offset: Offset(0, -31),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage(AppAssetsPath.appDefaultImg),
                    ),

                    Text(
                      userProvider.userEmail,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(),
              Column(
                children:
                    ListTile.divideTiles(
                      color: AppColors.appWhiteColor,
                      context: context,
                      tiles:
                          pages.map<Widget>((page) {
                            return ListTile(
                              dense: true,
                              leading: page['icon'],
                              title: Text(
                                page['label'],
                                style: TextStyle(
                                  color: AppColors.appWhiteColor,
                                ),
                              ),
                              onTap: () {
                                print(
                                  "drawer selected function ${page['screen']}",
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => page['screen'],
                                  ),
                                );
                              },
                            );
                          }).toList(),
                    ).toList(),
              ),
              Divider(),
              SizedBox(height: 30),
              Spacer(),
              Align(
                alignment: Alignment.bottomLeft,

                child: Padding(
                  padding: EdgeInsets.only(left: 16, bottom: 20),
                  child: Container(
                    width: 160,
                    height: 40,
                    padding: EdgeInsets.only(left: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: AppColors.appWhiteColor,
                    ),
                    child: Row(
                      children: [
                        Text("Light"),
                        Consumer<ThemeProvider>(
                          builder: (context, child, provider) {
                            return Switch(
                              value: themeProvider.isDark,
                              onChanged: (value) {
                                themeProvider.toggleTheme(value);
                              },
                            );
                          },
                        ),

                        Text("Dark"),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),
              InkWell(
                onTap: () => logout(context),
                child: Align(
                  alignment: Alignment.bottomLeft,

                  child: Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: Container(
                      width: 120,
                      height: 40,
                      padding: EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: AppColors.appQouteBoxColor,
                      ),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.appBtnColor,

                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(
                              Icons.power_settings_new,
                              color: AppColors.appQouteBoxColor,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            "Logout",
                            style: TextStyle(color: AppColors.appWhiteColor),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
