import 'package:flutter/material.dart';
import 'package:iwellhub/theme/theme_helper.dart';
import 'package:iwellhub/utils/size_utils.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class CustomSearchView extends StatefulWidget {
  CustomSearchView({
    Key? key,
    this.alignment,
    this.width,
    this.boxDecoration,
    this.suggestionList = const [],
    this.onAddSymptom,
    this.hintText,
    this.onTextChanged, // Add a new callback
  }) : super(key: key);

  final Alignment? alignment;
  final double? width;
  final BoxDecoration? boxDecoration;
  final List<String> suggestionList;
  final Function(String)? onAddSymptom;
  final Function(String)? onTextChanged; // New callback for text change
  final String? hintText;

  @override
  _CustomSearchViewState createState() => _CustomSearchViewState();
}

class _CustomSearchViewState extends State<CustomSearchView> {
  TextEditingController? _fieldController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fieldController?.addListener(() {
      if (widget.onTextChanged != null) {
        widget.onTextChanged!(_fieldController!.text);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.alignment != null
            ? Align(
                alignment: widget.alignment ?? Alignment.center,
                child: searchViewWidget(context))
            : searchViewWidget(context),
      ],
    );
  }

  Widget searchViewWidget(BuildContext context) => Container(
        width: widget.width ?? double.maxFinite,
        decoration: widget.boxDecoration,
        child: Autocomplete<String>(
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return const Iterable<String>.empty();
            }
            return widget.suggestionList.where((String option) {
              return option.toLowerCase().contains(
                    textEditingValue.text.toLowerCase(),
                  );
            });
          },
          displayStringForOption: (String option) => option,
          fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
            _fieldController = controller;
            return TextFormField(
              controller: controller,
              focusNode: focusNode,
              autofocus: false,
              decoration: InputDecoration(
                suffixIcon: GestureDetector(
                  onTap: () {
                    if (widget.onTextChanged != null) {
                      widget.onTextChanged!(controller.text);
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.all(16.h),
                    child: CustomImageView(
                      imagePath: "assets/icons/search.png",
                      height: 24.h,
                      width: 24.h,
                    ),
                  ),
                ),
                hintText: widget.hintText ?? '',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: BorderSide(
                    color: Colors.grey,
                    width: 1.0,
                  ),
                ),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4.0,
                child: Container(
                  width:
                      widget.width ?? MediaQuery.of(context).size.width * 0.9,
                  height: 200.0,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.all(8.0),
                    itemCount: options.length,
                    itemBuilder: (BuildContext context, int index) {
                      final String option = options.elementAt(index);
                      return ListTile(
                        title: Text(option),
                        trailing: IconButton(
                          icon: Icon(Icons.add),
                          onPressed: () {
                            widget.onAddSymptom?.call(option);
                            _fieldController?.clear();
                            FocusScope.of(context).unfocus();
                          },
                        ),
                        onTap: () {
                          onSelected(option);
                        },
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      );
}
