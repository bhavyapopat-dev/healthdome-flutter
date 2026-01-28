import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white, // Background color for the search bar
        hintText: 'Search health records...', // Placeholder text
        prefixIcon: Icon(
          Icons
              .insert_drive_file_outlined, // Left icon similar to the document icon
          color: Color(0xFF647067), // Color for the icon
          size: 20, // Size of the icon
        ),
        suffixIcon: Icon(
          Icons.search, // Search icon on the right
          color: Color(0xFF647067), // Color for the search icon
          size: 20, // Size of the icon
        ),
        hintStyle: TextStyle(
          color: Color(0xFF647067), // Color for the placeholder text
          fontSize: 16, // Font size for the placeholder
          fontWeight: FontWeight.w500, // Font weight for the placeholder
        ),
        contentPadding:
            EdgeInsets.symmetric(vertical: 14), // Padding inside the text field
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16), // Rounded corners
          borderSide: BorderSide.none, // No border
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(16), // Rounded corners when focused
          borderSide: BorderSide.none, // No border when focused
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(32), // Rounded corners when enabled
          borderSide: BorderSide.none, // No border when enabled
        ),
      ),
      style: TextStyle(
        color: Color(0xFF647067), // Color for the entered text
        fontSize: 16, // Font size for the text
        fontWeight: FontWeight.w500, // Font weight for the text
      ),
    );
  }
}
