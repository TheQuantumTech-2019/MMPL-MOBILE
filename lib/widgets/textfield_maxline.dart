import 'package:flutter/material.dart';
import 'package:product_delivery_app/Utils/color_constraint.dart';
import 'package:product_delivery_app/widgets/display_toast.dart';

class TextFieldMaxLine extends StatefulWidget {
  TextFieldMaxLine(
      {Key? key, this.errorMsg,this.borderColor, this.onChange, this.textAlign1, this.onTap, this.readOnly, this.controller, required this.hintText, required this.maxLine, this.hintColor, this.suffixIcon})
      : super(key: key);
  int maxLine = 0;
  String hintText = '';
  Color? hintColor;
  Widget? suffixIcon;
  bool? readOnly;
  TextEditingController? controller;
  Function? onTap;
  TextAlign? textAlign1;
  Function? onChange;
  String? errorMsg;

  Color? borderColor;

  @override
  State<TextFieldMaxLine> createState() => _TextFieldMaxLineState();
}

class _TextFieldMaxLineState extends State<TextFieldMaxLine> {
  @override
  Widget build(BuildContext context) {
    return Container(
      /*  decoration: BoxDecoration(
          color: ColorConstraint.listCardColor,
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
          border: Border.all(color: widget.borderColor != null ? widget.borderColor! : ColorConstraint.transperent)),
 */
      child: TextFormField(
          onTap: () {
            widget.onTap!();
          },
          textAlign: widget.textAlign1 ?? TextAlign.start,
          readOnly: widget.readOnly ?? false,
          controller: widget.controller,
          maxLines: widget.maxLine,
          onChanged: (value) {
            widget.onChange!(value) ?? '';
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: ColorConstraint.listCardColor,
            hintText: widget.hintText.toString(),
            focusColor: ColorConstraint.primaryblack,
            hoverColor: ColorConstraint.primaryblack,
            labelStyle: const TextStyle(
              color: ColorConstraint.black54,
              fontSize: 14,
            ),
            hintStyle: TextStyle(
              color: widget.hintColor == null ? ColorConstraint.black54 : widget.hintColor,
              fontSize: 16,
              fontFamily: 'Poppins-Regular',
            ),
            contentPadding: const EdgeInsets.all(8),
            border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor != null ? widget.borderColor! : ColorConstraint.transperent,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(12))),


            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor != null ? widget.borderColor! : ColorConstraint.transperent,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(12))),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color:widget.borderColor != null ? widget.borderColor! : ColorConstraint.transperent,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(12))),
            suffix: widget.suffixIcon != null ? widget.suffixIcon : null,
          ),
          validator: (value) {

            if(widget.errorMsg !=null) {
              if (value!.isEmpty) {
                setState(() {});
                //  displayToast('displayMsg');

                return widget.errorMsg;
              }
            }
            return null;
          }),
    );
  }
}
