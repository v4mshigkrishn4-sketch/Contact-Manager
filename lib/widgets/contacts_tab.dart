import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contact_provider.dart';
import '../models/contact.dart';

class ContactsTab extends StatelessWidget {
  final bool favoritesOnly;
  const ContactsTab({super.key, this.favoritesOnly = false});

  void _alert(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContactProvider>();
    final list = favoritesOnly
        ? provider.allContacts.where((c) => c.isFav).toList()
        : provider.filteredContacts;

    return Column(
      children: [
        if (!favoritesOnly)
          Padding(
            padding: const EdgeInsets.all(12),
            child: SearchBar(
              controller: provider.searchController,
              hintText: "Search...",
              leading: const Icon(Icons.search),
            ),
          ),
        Expanded(
          child: list.isEmpty
              ? const Center(child: Text("No data found 📭"))
              : ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final contact = list[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 3,
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.deepPurple.shade200,
                          child: Text(contact.name[0].toUpperCase(),
                              style: const TextStyle(color: Colors.white)),
                        ),
                        title: Text(contact.name,
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(contact.phone),
                        trailing: Wrap(
                          spacing: 8,
                          children: [
                            IconButton(
                              icon: Icon(
                                contact.isFav ? Icons.star : Icons.star_border,
                                color: Colors.amber,
                              ),
                              onPressed: () => provider.toggleFavorite(contact),
                            ),
                            IconButton(
                              icon: const Icon(Icons.videocam, color: Colors.blue),
                              onPressed: () => _alert(
                                  context, "Starting video call with ${contact.name}..."),
                            ),
                            IconButton(
                              icon: const Icon(Icons.radio_button_checked,
                                  color: Colors.red),
                              onPressed: () => _alert(
                                  context, "Recording session with ${contact.name}..."),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.grey),
                              onPressed: () {
                                provider.deleteContact(contact);
                                _alert(context, "${contact.name} deleted.");
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

