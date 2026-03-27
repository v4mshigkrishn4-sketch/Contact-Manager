import 'package:flutter/material.dart';
import '../models/contact.dart';

class ContactProvider extends ChangeNotifier {
  final List<Contact> _allContacts = [
    Contact(name: "Alice Smith", phone: "111-222-3333", isFav: true),
    Contact(name: "Bob Johnson", phone: "444-555-6666"),
    Contact(name: "Charlie Brown", phone: "777-888-9999", isFav: true),
    Contact(name: "David Lee", phone: "000-111-2222"),
  ];

  List<Contact> _filteredContacts = [];
  String _dialPadNumber = "";
  int _tabIndex = 1;
  String _searchQuery = "";
  final TextEditingController _searchCtrl = TextEditingController();

  ContactProvider() {
    _sortAndRefresh();
    _searchCtrl.addListener(_onSearchQueryChanged);
  }

  List<Contact> get allContacts => _allContacts;
  List<Contact> get filteredContacts => _filteredContacts;
  String get dialPadNumber => _dialPadNumber;
  int get tabIndex => _tabIndex;
  TextEditingController get searchController => _searchCtrl;
  String get searchQuery => _searchQuery;

  void _onSearchQueryChanged() {
    _searchQuery = _searchCtrl.text;
    _filterContacts(_searchQuery);
    notifyListeners();
  }

  void addContact(Contact contact) {
    _allContacts.add(contact);
    _sortAndRefresh();
    notifyListeners();
  }

  void deleteContact(Contact contact) {
    _allContacts.removeWhere((c) => c == contact);
    _sortAndRefresh();
    notifyListeners();
  }

  void toggleFavorite(Contact contact) {
    final int index = _allContacts.indexOf(contact);
    if (index != -1) {
      _allContacts[index] = contact.copyWith(isFav: !contact.isFav);
      _sortAndRefresh();
      notifyListeners();
    }
  }

  void _sortAndRefresh() {
    _allContacts.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    _filterContacts(_searchQuery);
  }

  void _filterContacts(String query) {
    _filteredContacts = _allContacts
        .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  void appendDialPadNumber(String digit) {
    _dialPadNumber += digit;
    notifyListeners();
  }

  void backspaceDialPadNumber() {
    if (_dialPadNumber.isNotEmpty) {
      _dialPadNumber = _dialPadNumber.substring(0, _dialPadNumber.length - 1);
      notifyListeners();
    }
  }

  void clearDialPadNumber() {
    _dialPadNumber = "";
    notifyListeners();
  }

  void setTabIndex(int index) {
    _tabIndex = index;
    notifyListeners();
  }

  @override
  void dispose() {
    _searchCtrl.removeListener(_onSearchQueryChanged);
    _searchCtrl.dispose();
    super.dispose();
  }
}

