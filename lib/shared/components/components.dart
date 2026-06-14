import 'package:a2zlibrary/shared/style/colors.dart';
import 'package:a2zlibrary/shared/style/icon_broken.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void navigateAndFinish({widget, context}) {
  Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => widget,
      ),
      (route) => false);
}

void navigateTo({context, widget}) {
  Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => widget,
      ));
}

Widget defaultTextButton({
  required String data,
  required Function? function,
  bool isUpperCase = false,
  double size = 14,
  FontWeight weight = FontWeight.w700,
  Color color = Colors.black,
  Color? backgroundColor = Colors.white,
  double? radius = 25,
}) =>
    TextButton(
        style: ButtonStyle(
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius!),
            ),
          ),
        ),
        onPressed: () {
          return function!();
        },
        child: Text(
          isUpperCase ? data.toUpperCase() : data,
          style: TextStyle(fontSize: size, fontWeight: weight, color: color),
        ));

Widget defaultTextForm({
  required TextEditingController controller,
  required String label,
  void Function(String)? onChanged,
  String? Function(String?)? validator,
  String? Function(String)? onSubmitted,
  Function? suffixPressed,
  required TextInputType type,
  IconData? prefix,
  IconData? suffix,
  bool isPassword = false,
  double radius = 25,
  int? maxLines = 1,
  Color? focusColor,
  Color? counterColor,
  Color? color,
}) =>
    TextFormField(
      cursorColor: color ?? defaultColor,
      maxLines: maxLines,
      style: TextStyle(
        color: color ?? defaultColor,
      ),
      controller: controller,
      keyboardType: type,
      obscureText: isPassword,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      validator: validator,
      decoration: InputDecoration(
        fillColor: color,
        focusColor: color,
        prefixIcon: prefix != null ? Icon(prefix, color: color) : null,
        suffixIcon: suffix != null
            ? IconButton(
                onPressed: () => suffixPressed!(),
                icon: Icon(
                  suffix,
                  color: color,
                ))
            : null,
        hoverColor: color ?? defaultColor,
        prefixIconColor: color ?? defaultColor,
        suffixIconColor: color ?? defaultColor,
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white),
          borderRadius: BorderRadius.all(Radius.circular(radius)),
        ),
        floatingLabelStyle: TextStyle(color: color ?? defaultColor),
        counterStyle: TextStyle(color: color ?? defaultColor),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: color ?? defaultColor,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(25))),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: color ?? defaultColor),
          borderRadius: BorderRadius.all(Radius.circular(radius)),
        ),
        label: Text(
          label,
          style: TextStyle(color: color),
        ),
      ),
    );

Widget defaultButton({
  required String text,
  required void Function() onPressed,
  bool isUpperCase = false,
  Color textColor = Colors.white,
  Color? color,
  double raduis = 4,
  double height = 50,
  double width = double.infinity,
  double fontSize = 14,
  FontWeight? fontWeight,
}) =>
    Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(raduis),
        color: color ?? defaultColor,
      ),
      child: MaterialButton(
        child: Text(
          isUpperCase ? text.toUpperCase() : text,
          style: TextStyle(
              color: textColor, fontWeight: fontWeight, fontSize: fontSize),
        ),
        onPressed: onPressed,
      ),
    );

Widget mySeparator(
        {Color color = Colors.grey,
        double padding = 10,
        bool isVertical = false}) =>
    Container(
      padding: EdgeInsets.symmetric(horizontal: padding),
      width: isVertical ? 1 : double.infinity,
      height: isVertical ? double.infinity : 1,
      color: color,
    );
Widget myCondition({
  required bool condition,
  required Widget builder,
  Widget? fallback,
  Color? color,
  context,
}) =>
    ConditionalBuilder(
      condition: condition,
      builder: (context) => builder,
      fallback: (context) => Container(
        color: Colors.white,
        child: fallback ??
            Center(
                child: CircularProgressIndicator(
              color: color ?? defaultColor1,
              backgroundColor: defaultColor,
            )),
      ),
    );
double defaultFontSize = 18;
FontWeight defaultFontWeight = FontWeight.w800;
PreferredSizeWidget? defaultAppBar(
        {required BuildContext context,
        String? title,
        IconData? icon,
        List<Widget>? actions}) =>
    AppBar(
      leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(icon)),
      titleSpacing: 5,
      title: Text(
        title!,
        style: Theme.of(context)
            .textTheme
            .titleLarge!
            .copyWith(fontWeight: FontWeight.bold),
      ),
      actions: actions,
    );

Future<bool?> showToast(
        {required String message, required ToastStates state}) =>
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 5,
      backgroundColor: chooseToastColor(state),
      textColor: Colors.white,
      fontSize: 16.0,
    );

enum ToastStates { SUCCESS, ERROR, WARNING }

Color chooseToastColor(ToastStates state) {
  Color color;
  switch (state) {
    case ToastStates.SUCCESS:
      color = defaultColor;
      break;
    case ToastStates.ERROR:
      color = Colors.red;
      break;
    case ToastStates.WARNING:
      color = defaultColor1;
      break;
  }
  return color;
}

Widget itemBuilder({
  context,
  String? name,
  Widget? widget,
  Widget? seasonWidget,
  Function()? onTap,
  void Function()? deletePressed,
  Function()? firstButtonFunction,
  Function()? secondButtonFunction,
  IconData icon = IconBroken.Arrow___Left,
  double containerHeight = 50,
  double sizedBoxWidth = 10,
  double fontSize = 18,
  FontWeight fontWeight = FontWeight.w800,
  double margin = 8,
  bool isExpanded = false,
  bool noIcon = true,
  bool isAdmin = false,
  TextAlign textAlign = TextAlign.start,
}) {
  return InkWell(
    onTap: onTap ??
        () {
          navigateTo(context: context, widget: widget);
        },
    child: Card(
      margin: EdgeInsets.all(margin),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 21, 71, 112), defaultColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            height: containerHeight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (noIcon) ...[
                        const Icon(
                          IconBroken.Paper,
                          color: Colors.white,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                      ],
                      Container(
                        width: 200,
                        child: Text(
                          name ?? "",
                          textAlign: textAlign,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              overflow: TextOverflow.ellipsis,
                              fontSize: fontSize,
                              fontWeight: fontWeight,
                              color: Colors.white),
                        ),
                      ),
                      const Spacer(),
                      if (isAdmin) ...[
                        IconButton(
                          onPressed: deletePressed,
                          icon: const Icon(
                            IconBroken.Delete,
                            color: Colors.white,
                          ),
                        )
                      ],
                      if (noIcon) ...[
                        Icon(
                          icon,
                          color: Colors.white,
                        ),
                      ]
                    ]),
                if (isExpanded) ...[
                  const Spacer(),
                  if (seasonWidget == null)
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: defaultTextButton(
                                data: 'الفصل الأول',
                                function: firstButtonFunction,
                                color: Colors.white),
                          ),
                          Expanded(
                              child: defaultTextButton(
                                  data: 'الفصل الثاني',
                                  function: secondButtonFunction,
                                  color: Colors.white))
                        ]),
                  if (seasonWidget != null) seasonWidget,
                ]
              ],
            ),
          ),
        ),
      ),
    ),
  );
}


// Widget screenBuilder(){
//   return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//           child: ListView.builder(
//               itemBuilder: (context, index) => itemBuilder(
//                   context: context,
//                   name: cubit.specializationNames[index],
//                   widget: cubit.specializationScreen[index]),
//               itemCount: cubit.specializationNames.length),
//         );
// }