import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';

class AddNewPhotoPage extends StatefulWidget {
  const AddNewPhotoPage({super.key});

  @override
  State<AddNewPhotoPage> createState() => _AddNewPhotoPageState();
}

class _AddNewPhotoPageState extends State<AddNewPhotoPage> {
  String selectedType = 'Kid Creations';
  String selectedPrivacy = 'Share With Others';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       // light lavender background
      appBar: AppBar(
        backgroundColor: ConstColor.primary,
        elevation: 0,
        leading: IconButton(
          icon:  Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Add New Photo',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black.withOpacity(0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Upload Media Button
              OutlinedButton.icon(
                onPressed: () {
                  // TODO: Implement image picker
                },
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Upload Media'),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.black),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
              const SizedBox(height: 24),

              // Type Section
              const Text(
                'Type',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Column(
                children: [
                  RadioListTile(
                    title: const Text('Memories'),
                    value: 'Memories',
                    groupValue: selectedType,
                    onChanged: (value) {
                      setState(() => selectedType = value!);
                    },
                  ),
                  RadioListTile(
                    title: const Text('Kid\'s Creations'),
                    value: 'Kid\'s Creations',
                    groupValue: selectedType,
                    onChanged: (value) {
                      setState(() => selectedType = value!);
                    },
                  ),
                  RadioListTile(
                    title: const Text('Achievements'),
                    value: 'Achievements',
                    groupValue: selectedType,
                    onChanged: (value) {
                      setState(() => selectedType = value!);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Privacy Section
              const Text(
                'Privacy',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Column(
                children: [
                  RadioListTile(
                    title: const Text('Private Only Admins'),
                    value: 'Private Only Admins',
                    groupValue: selectedPrivacy,
                    onChanged: (value) {
                      setState(() => selectedPrivacy = value!);
                    },
                  ),
                  RadioListTile(
                    title: const Text('Share With Others'),
                    value: 'Share With Others',
                    groupValue: selectedPrivacy,
                    onChanged: (value) {
                      setState(() => selectedPrivacy = value!);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Submit Button
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Submit form
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ConstColor.buttons,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Submit',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
