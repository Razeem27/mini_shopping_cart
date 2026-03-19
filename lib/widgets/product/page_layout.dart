import 'package:flutter/material.dart';

class PageLayout extends StatelessWidget {
  final Widget header;
  final Widget mainContent;
  PageLayout({super.key, required this.header, required this.mainContent});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFFF5A623),),
      child: Stack(
            children: [
              header,
      
              Positioned.fill(
                top: 120,
                child: Container(
                  padding: EdgeInsets.only(top: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50),
                      topRight: Radius.circular(50),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50),
                      topRight: Radius.circular(50),
                    ),
                    child: mainContent,
                  ),
                ),
              ),
            ],
          ),
    );
  }
}
