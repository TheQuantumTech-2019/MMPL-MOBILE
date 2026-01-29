
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:product_delivery_app/Constraint/image_constraints.dart';
import 'package:product_delivery_app/Constraint/string_constraints.dart';
import 'package:product_delivery_app/Screens/auth_screen/login_screen.dart';
import 'package:product_delivery_app/Screens/cart_view/my_cart.dart';
import 'package:product_delivery_app/Screens/cart_view/OrderListDeatils.dart';
import 'package:product_delivery_app/Screens/customer/customer_list.dart';
import 'package:product_delivery_app/Screens/home_screen/home_details.dart';
import 'package:product_delivery_app/Screens/profile/user_profile.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';




class HomeScreen extends StatefulWidget {


  HomeScreen({Key? key,this.page}) : super(key: key);

  int? page;

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int currentPage = 0;

  DateTime timeBackPressed = DateTime.now();

@override
  void initState() {
    widget.page !=null?currentPage=widget.page!:null;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final difference = DateTime.now().difference(timeBackPressed);
        final isExitwarning = difference >= Duration(seconds: 2);
        timeBackPressed = DateTime.now();

        if (isExitwarning) {
          Fluttertoast.showToast(msg: 'Press back again to exit');

          return false;
        } else {
          return true;
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        /*body: Stack(
          children: [
            _onPageChanged(currentPage),
            buildMyNavBar(context),
          ],


        ),*/
        bottomNavigationBar:  Stack(
          children: [
            _onPageChanged(currentPage),
            buildMyNavBar(context),
          ],


        ),
      ),
    );
  }

  Widget _onPageChanged(int page) {
    switch (page) {
      case 0:
        return HomeDetails();
      case 1:
        return CustomerList();
      case 2:
        return Myprofile();


      default:
        return Container();
    }
  }

  Container buildMyNavBar(BuildContext context) {
    return Container(

      child: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 60,
              decoration: BoxDecoration(borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10)),boxShadow:[BoxShadow(blurRadius: 8.0)] , color: ColorConstraint.bottomBarColor),
            ),
          ),
          Container(
            height: double.infinity,
            padding: const EdgeInsets.only(left: 0, right: 0, bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TabItem(index: 0, icon: ImagesConstrains.iconHomeDisable, title: StringConstrains.home,secondaryIcon: ImagesConstrains.iconHome),
                TabItem(
                  index: 1,
                  icon: ImagesConstrains.iconcart,
                  secondaryIcon: ImagesConstrains.iconcartActive,
                  title: StringConstrains.cart,
                ),
                TabItem(
                  index: 2,
                  icon: ImagesConstrains.iconperson,
                  secondaryIcon: ImagesConstrains.iconpersonActive,
                  title: StringConstrains.me,
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget TabItem({required String icon,required String secondaryIcon ,required String title, required int index}) {
    late final AnimationController _controller = AnimationController(duration: const Duration(milliseconds: 400), vsync: this);
    late final Animation<double> _animation = Tween<double>(begin: 0.0, end: 1).animate(_controller);
    _controller.forward();
    return GestureDetector(
      onTap: () {
        setState(() {
          currentPage = index;
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          currentPage == index
              ? FadeTransition(
            opacity: _animation,
            child: Container(
              height: 45,
           width: 45,
           //   margin: const EdgeInsets.only(bottom: 1),
              decoration:  BoxDecoration(color: ColorConstraint.tabbarColor, shape: BoxShape.circle,border:Border.all(color: ColorConstraint.primaryWhite,width: 4), boxShadow: [
                BoxShadow(offset: Offset(0, 3), blurRadius: 5.0),
              ]),
              padding: const EdgeInsets.all(7),
              child: Image.asset(
                currentPage == index ?secondaryIcon:icon,


                fit: BoxFit.fill,
              ),
            ),
          )
              : Container(
            decoration: const BoxDecoration(color: Colors.transparent, shape: BoxShape.circle),
            child: Image.asset(
              icon,
              width: 24,
              height: 24,
              fit: BoxFit.fill,
            ),
          ),
          Text(title, style: TextStyle(color: currentPage == index ? ColorConstraint.primaryblack : ColorConstraint.primaryblack, fontSize: currentPage == index ?20:15, fontWeight: FontWeight.bold), maxLines: 1),
        ],
      ),
    );
  }
}
