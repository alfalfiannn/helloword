import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {

    Widget boxKecil() {
      return Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          SizedBox(height: 5),
          Text("Option"),
        ],
      );
    }

    Widget dot() {
      return Container(
        margin: EdgeInsets.only(right: 5),
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        title: Text("Widget Dasar"),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  SizedBox(width: 10),
                  dot(),
                  dot(),
                  dot(),
                ],
              ),
            ),

            SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 80,
                    margin: EdgeInsets.all(5),
                    child: Placeholder(),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 80,
                    margin: EdgeInsets.all(5),
                    child: Placeholder(),
                  ),
                ),
              ],
            ),

            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                boxKecil(),
                boxKecil(),
                boxKecil(),
              ],
            ),

            SizedBox(height: 20),

            Text("Assignment 2"),
            Text("Radja Zain Nuur Rofiif/240103174"),
            Text("Widget dasar, membuat tampilan seperti wireframe"),
          ],
        ),
      ),
    );
  }
}