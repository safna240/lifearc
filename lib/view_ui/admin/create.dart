import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/core/utils.dart';
import 'package:life_arcs/features/auth_controllers/auth_controller.dart';
import 'package:life_arcs/features/view/widgets/custom_textformf.dart';
import 'package:life_arcs/view_ui/child/homepage/home_page.dart';


class CreateFamilyPage extends StatefulWidget {
  const CreateFamilyPage({super.key});

  @override
  State<CreateFamilyPage> createState() => _CreateFamilyPageState();
}

class _CreateFamilyPageState extends State<CreateFamilyPage> {
  final TextEditingController fullNameController = TextEditingController();
  String? selectedRole;
  bool isLoading = false;

  final CreateFamilyController _controller = CreateFamilyController();

  Future<void> _createFamily() async {
    if (fullNameController.text.isEmpty || selectedRole == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      String familyId = await _controller.handleCreateFamily(
        fullName: fullNameController.text.trim(),
        role: selectedRole!,
        context: context,
      );

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title:  Text("Family Created"),
          content: Text(
              "Your Family ID: $familyId\n\nShare this ID with family members so they can join."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        ),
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
              "Let's Build\nOur Arc",
              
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
             controller: fullNameController,
             
            ),
            
            
             SizedBox(
              height: 15
              ),
            
            // Role Dropdown (Only Parents/Other)
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              hint:  Text('Select Role'),
              items: ['Father', 'Mother', 'Other']
                  .map((role) => DropdownMenuItem(
                        value: role,
                        child: Text(role),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => selectedRole = value),
            ),
            
             SizedBox(
              height: 20
              ),
            
            // Create Button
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
                            'Create',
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
