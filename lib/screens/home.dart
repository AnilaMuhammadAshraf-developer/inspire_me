import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:inspire_me/providers/qoute_provider.dart';
import 'package:inspire_me/providers/theme_provider.dart';
import 'package:inspire_me/utils/app_colors.dart';
import 'package:inspire_me/utils/app_dialogs.dart';
import 'package:inspire_me/widgets/gradient_background.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _loading = false;
  String quote = "Click the button to generate a quote!";
  String author = "";
  bool _defaultShow = false;
  bool _isFavIconColor = false;

  Future<void> getQoute() async {
    setState(() {
      _loading = true;
    });

    final url = Uri.parse("https://zenquotes.io/api/random");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      setState(() {
        _loading = false;
        _defaultShow = true;
        _isFavIconColor = false;
        quote = data[0]['q'];
        author = data[0]['a'];
      });
    } else {
      setState(() {
        _loading = false;
        quote = "Failed to fetch Quote!";
        author = "";
      });
    }
  }

  void onDialogTap(BuildContext context) {
    Navigator.of(context).pop();
  }

  void makeFav(qouteProvider) {
    qouteProvider.add(quote, author);
    if (qouteProvider.isAdd == 1) {
      AppDialogs().showCustomDialog(
        context,
        "Success",
        "Qoute added to your favorite list Successfully.",
        (context) => onDialogTap(context),
      );
      setState(() {
        _isFavIconColor = true;
      });
    } else {
      AppDialogs().showCustomDialog(
        context,
        "Success",
        "Qoute removed from your favorite list Successfully.",
        (context) => onDialogTap(context),
      );
      setState(() {
        _isFavIconColor = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final qouteProvider = Provider.of<QouteProvider>(context, listen: false);
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    return GradientBackground(
      child: Column(
        children: [
          SizedBox(height: 9),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Home",
                style: TextStyle(
                  color: AppColors.appWhiteColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
            SizedBox(width: 20,),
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
            ],
          ),
          SizedBox(height: 20),
          qouteBox(context, qouteProvider),
          SizedBox(height: 20),
          _loading
              ? CircularProgressIndicator(color: AppColors.appWhiteColor)
              : SizedBox.shrink(),
          SizedBox(height: 10),
          customButton(context),
        ],
      ),
    );
  }

  Widget qouteBox(BuildContext context, qouteProvider) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 250,
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: [
            AppColors.appQouteBoxColor,
            const Color.fromARGB(255, 125, 64, 147),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 35, right: 5, left: 5),
                child: Text(
                  quote,
                  style: TextStyle(
                    color: AppColors.appWhiteColor,
                    fontSize: 19,
                  ),
                  textAlign: TextAlign.start,
                ),
              ),
              _defaultShow
                  ? Positioned(
                    top: 0,
                    right: 0,

                    child: IconButton(
                      onPressed: () => makeFav(qouteProvider),
                      icon: Icon(
                        _isFavIconColor
                            ? Icons.favorite
                            : Icons.favorite_outline,
                        color: AppColors.appWhiteColor,
                      ),
                    ),
                  )
                  : SizedBox.shrink(),
            ],
          ),
          SizedBox(height: 5),
          Spacer(),
          Padding(
            padding: EdgeInsets.only(bottom: 9),
            child: Center(
              child: Text(
                author,
                style: TextStyle(color: AppColors.appWhiteColor),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget customButton(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 50,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: AppColors.appBtnColor,
      ),
      child: InkWell(
        onTap: getQoute,
        child: Center(
          child: Text(
            "Get New Qoute",
            style: TextStyle(
              color: AppColors.appWhiteColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
