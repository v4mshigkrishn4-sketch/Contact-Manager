import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contact_provider.dart';
import '../widgets/keypad_tab.dart';
import '../widgets/contacts_tab.dart';
import '../widgets/add_contact_form.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  void _showAddContact(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const AddContactForm(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContactProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contacts"),
        // ✅ Removed global video call and recording buttons
      ),
      body: IndexedStack(
        index: provider.tabIndex,
        children: const [
          KeypadTab(),
          ContactsTab(),
          ContactsTab(favoritesOnly: true),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: provider.tabIndex,
        onDestinationSelected: provider.setTabIndex,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dialpad), label: "Keypad"),
          NavigationDestination(icon: Icon(Icons.person), label: "Contacts"),
          NavigationDestination(icon: Icon(Icons.star), label: "Favorites"),
        ],
      ),
      floatingActionButton: provider.tabIndex == 1
          ? FloatingActionButton(
              backgroundColor: Colors.deepPurple,
              onPressed: () => _showAddContact(context),
              child: const Icon(Icons.person_add, color: Colors.white),
            )
          : null,
    );
  }
}

