import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contact_provider.dart';
import '../models/contact.dart';

class AddContactForm extends StatelessWidget {
  const AddContactForm({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();

    return Padding(
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const CircleAvatar(radius: 40, child: Icon(Icons.person)),
        TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name")),
        TextField(
            controller: phoneController,
            decoration: const InputDecoration(labelText: "Phone Number"),
            keyboardType: TextInputType.phone),
        const SizedBox(height: 20),
        ElevatedButton(
            onPressed: () {
              context.read<ContactProvider>().addContact(
                  Contact(name: nameController.text, phone: phoneController.text));
              Navigator.pop(context);
            },
            child: const Text("Save")),
        const SizedBox(height: 30),
      ]),
    );
  }
}
