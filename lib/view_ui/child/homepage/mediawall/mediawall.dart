import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/core/utils.dart';
import 'package:life_arcs/view_ui/child/homepage/home_page.dart';
import 'package:life_arcs/view_ui/child/homepage/mediawall/add_new_media.dart';

class MediaWallPage extends StatelessWidget {
  MediaWallPage({super.key});

  final List<String> imageUrls = [
    images.img1,
    images.img2,
    images.img3,
    images.img4,
    images.img5,
    images.img6,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColor.primary,
      body: Column(
        children: [
           SizedBox(height: 16),
          
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: 16.0
            ),
            child: Row(
                children: [
                    IconButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePageParents()));
                    }, 
                    icon: Icon(Icons.arrow_back,
                    color: Colors.black,
                    )
                    ),
                    SizedBox(
                        width: 8,
                    ),
                    Text(
                        'Media Wall',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 24,
                            fontWeight: FontWeight.bold
                        ),
                    )
                ],
            ),
            ),


           SizedBox(height: 16),
      
          // Container area with image grid and button
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                border: Border.all(
                  color: ConstColor.primary,
                  width: 2,
                ),
              ),
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: ConstColor.primary,
                    width: 2.0,
                  ),
                ),
                padding: const EdgeInsets.all(6.0),
                child: Stack(
                  children: [
                    // GridView content
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                              childAspectRatio: 1,
                            ),
                            itemCount: imageUrls.length,
                            itemBuilder: (context, index) {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  imageUrls[index],
                                  fit: BoxFit.cover,
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 72), // Ensure content is not hidden by button
                        ],
                      ),
                    ),
      
                    // Positioned ElevatedButton
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>AddNewPhotoPage()));
                        },
                        style: ElevatedButton.styleFrom(
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(14),
                          backgroundColor: ConstColor.buttons,
                        ),
                        child: const Icon(Icons.add, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
