import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/core/utils.dart';
import 'package:life_arcs/features/auth_controllers/auth_controller.dart';
import 'package:life_arcs/features/view/widgets/custom_textformf.dart';

import 'package:life_arcs/view_ui/child/homepage/home_page.dart';

class JoinFamilyPage extends StatefulWidget {
  const JoinFamilyPage({super.key});

  @override
  State<JoinFamilyPage> createState() => _JoinFamilyPageState();
}

class _JoinFamilyPageState extends State<JoinFamilyPage> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController familyIdController = TextEditingController();
  String? selectedRole; // kids or others
  bool isLoading = false;

  final JoinFamilyController _controller = JoinFamilyController();

  Future<void> _joinFamily() async {
    if (fullNameController.text.isEmpty ||
        familyIdController.text.isEmpty ||
        selectedRole == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await _controller.handleJoinFamily(
        fullName: fullNameController.text.trim(),
        familyId: familyIdController.text.trim(),
        role: selectedRole!,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Joined successfully!")),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePageParents()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColor.primary,
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 60,
            ),
           Text(
              "Let's Join to\nOur World",
              
              style: TextStyle(
                fontSize: 48, 
                color: Colors.black,
                fontWeight: FontWeight.bold
                ),
            ),

             SizedBox(
              height: 23
              ),
            
            Image(image: AssetImage(images.connection),
             height: 340,
             width: 336,
             ),
             SizedBox(
              height: 24
              ),
            
            // Full Name
            CustomTextFormField(
              hintText: 'Full Name',
             controller: fullNameController
           
            ),
             SizedBox(
              height: 15
              ),
            
            // Family ID
            CustomTextFormField(
              hintText: 'FamilD',
             controller: familyIdController,
              
            ),

             SizedBox(
              height: 15
              ),
            
            // Role Dropdown
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              hint: const Text("Select Role"),
              items: const [
                DropdownMenuItem(value: "Kid", child: Text("Kid")),
                DropdownMenuItem(value: "Other", child: Text("Other")),
              ],
              onChanged: (val) => setState(() => selectedRole = val),
            ),
            const SizedBox(height: 24),
            
            // Join Button
            InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HomePageParents(),));
                },
                child: Container(
                  width: 170,
                  height: 64,
                  decoration: BoxDecoration(
                      color: ConstColor.buttons,
                    borderRadius: BorderRadius.circular(24)
                  ),
                  child:  Center(
                    child: Text(
                            'Join',
                            style: TextStyle(
                                fontSize: 24,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
