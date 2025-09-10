import 'package:flutter/material.dart';
import 'package:life_arcs/core/local_data.dart';
import 'package:life_arcs/features/view/auth/create_join.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Ongoing1 extends StatefulWidget {
   Ongoing1({super.key});

  @override
  State<Ongoing1> createState() => _Ongoing1State();
}

class _Ongoing1State extends State<Ongoing1> {
PageController pagecontroller=PageController();

int currentIndex=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: PageView.builder(
          controller: pagecontroller,
          onPageChanged: (value) {
          
            
            setState(() {
              currentIndex=value;
            });
          },
          itemCount: onborbing.length,
          itemBuilder:(context, index) {
            return     Column(
            children: [
              // Image
              Container(
                color: const Color(0xFFFFDDC1),
                child: Center(
                  child: Image.asset(
                     onborbing[currentIndex]["image"],
                    fit: BoxFit.cover,
                  ),
                ),
              ),
          
              const SizedBox(
                height: 20,
              ),
             SmoothPageIndicator(
              controller: pagecontroller,
              count: onborbing.length,
              effect: ExpandingDotsEffect(
                dotHeight: 6,
                dotWidth: 6,
                spacing: 5,
                activeDotColor: Colors.blue,
                dotColor: Colors.blueAccent,
                paintStyle: PaintingStyle.fill
              ),
              ),
                
              // Content
              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: const Color(0xFFF5E6A0),
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      spreadRadius: 2,
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children:  [
                    Text(
                    onborbing[currentIndex]["tittle"],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      onborbing[currentIndex]["des"],
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
                
              // Button
              Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:  Color(0xFFFAD5E9),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding:  EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                  onPressed: () {
                    if(currentIndex==onborbing.length-1){
                      Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Connection()),
                    );
                    }
                    pagecontroller.nextPage(duration: Duration(milliseconds: 300), curve: Curves.ease);
                
                  },
                  
                  child:Text(currentIndex==onborbing.length-1 ? 'Get Started':'skip',style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold
                  ),)
                ),
              ),
            ],
          );
          }
       
        ),
      ),
    );
  }
}
