import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contact_provider.dart';
import '../models/contact.dart';

class KeypadTab extends StatelessWidget {
  const KeypadTab({super.key});

  void _alert(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContactProvider>();
    final keys = ["1","2","3","4","5","6","7","8","9","","0",""];

    return Column(
      children: [
        const SizedBox(height: 30),
        Text(
          provider.dialPadNumber,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: 20),

        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
            ),
            itemCount: keys.length,
            itemBuilder: (context, i) {
              final key = keys[i];
              if (key.isEmpty) return const SizedBox.shrink();
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: const CircleBorder(),
                  backgroundColor: Colors.deepPurple.shade100,
                  foregroundColor: Colors.deepPurple.shade900,
                  elevation: 4,
                  padding: const EdgeInsets.all(20),
                ),
                onPressed: () => provider.appendDialPadNumber(key),
                child: Text(
                  key,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingActionButton.large(
              backgroundColor: Colors.green,
              onPressed: () {
                if (provider.dialPadNumber.isNotEmpty) {
                  _alert(context, "Calling ${provider.dialPadNumber}...");
                  provider.clearDialPadNumber();
                } else {
                  _alert(context, "Enter a number first!");
                }
              },
              child: const Icon(Icons.call, color: Colors.white),
            ),
            const SizedBox(width: 20),
            IconButton(
              icon: const Icon(Icons.backspace_outlined, size: 30),
              onPressed: provider.backspaceDialPadNumber,
            ),
            const SizedBox(width: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text("Save"),
              onPressed: () {
                if (provider.dialPadNumber.isNotEmpty) {
                  provider.addContact(Contact(
                    name: "New Contact",
                    phone: provider.dialPadNumber,
                  ));
                  _alert(context, "Saved ${provider.dialPadNumber} to contacts.");
                  provider.clearDialPadNumber();
                } else {
                  _alert(context, "Enter a number first!");
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

