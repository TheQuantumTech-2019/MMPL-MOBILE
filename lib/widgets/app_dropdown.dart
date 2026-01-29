import 'package:flutter/material.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/widgets/app_text.dart';

class AppDropDown extends StatefulWidget {
   AppDropDown({Key? key,this.onChange,required this.listItem,required this.selectedItem,this.hintText,this.isBorder,this.hintColor}) : super(key: key);
  String selectedItem='';
  bool? isBorder=true;
  List<String> listItem=[];
  String? hintText='';
  Color? hintColor;
  Function? onChange;

  @override
  State<AppDropDown> createState() => _AppDropDownState();
}

class _AppDropDownState extends State<AppDropDown> {
  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 51,
      decoration: BoxDecoration(color: ColorConstraint.listCardColor,borderRadius: BorderRadius.all(Radius.circular(12)),border:widget.isBorder! ? Border.all(color: ColorConstraint.appPrimaryColor):null),

      child: DropdownButtonHideUnderline(
        child: DropdownButtonFormField(
          isExpanded: true,
          hint: Text(widget.hintText!.isNotEmpty && widget.hintText!=''?widget.hintText.toString():'Select',style: TextStyle(color: widget.hintColor !=null ?widget.hintColor:null  )),
          //   value: 'Male',
          padding: const EdgeInsets.symmetric(horizontal: 12),
          style: TextStyle(color: ColorConstraint.primarygrey, fontSize: 14, ),
          icon: const Icon(
            Icons.keyboard_arrow_down_outlined,
            color: ColorConstraint.primarygrey,
            size: 16,
          ),

          decoration: const InputDecoration(

            border: InputBorder.none,

          ),
          onChanged: (newValue) {
            setState(() {
              widget.onChange!(newValue);
              widget.selectedItem = newValue!;
            });
            print(widget.selectedItem);
          },
          dropdownColor: ColorConstraint.listCardColor,
          items: widget.listItem.map<DropdownMenuItem<String>>((String value) {

            return DropdownMenuItem<String>(

              value: value,
              child: AppText(text: value,size: 16,),

            );

          }).toList(),
        ),
      ),
    );
  }
}
