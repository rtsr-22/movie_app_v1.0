import 'package:flutter/material.dart';

PreferredSizeWidget customAppBar() {
  return  AppBar(
        backgroundColor: Colors.black87,
        title: Container(
          height: 55,
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                focusColor: Colors.blueGrey,
                fillColor: Colors.white,

                hintText: 'Search anything...',

                suffixIcon: Icon(Icons.search),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
        ),
        leading: Icon(
          Icons.play_circle_outlined,
          color: Colors.lightBlueAccent,
          size: 36,
        ),
        toolbarHeight: 38,
      );
}
