import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'contact_detail_screen.dart';

class ContactListScreen extends StatelessWidget {
  const ContactListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contacts',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppTheme.primary, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppTheme.primary),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.add_circle, color: AppTheme.primary),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        itemCount: _mockContacts.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16), // Breathable gap rule (No dividers)
        itemBuilder: (context, index) {
          final contact = _mockContacts[index];
          return _buildContactCard(context, contact);
        },
      ),
    );
  }

  Widget _buildContactCard(BuildContext context, Map<String, dynamic> contact) {
    Color tagBgColor;
    Color tagTextColor;
    if (contact['tag'] == 'Lead') {
      tagBgColor = AppTheme.tertiaryContainer.withOpacity(0.1);
      tagTextColor = AppTheme.tertiaryContainer;
    } else if (contact['tag'] == 'Paid') {
      tagBgColor = AppTheme.secondaryContainer;
      tagTextColor = AppTheme.onSecondaryContainer;
    } else {
      tagBgColor = AppTheme.surfaceContainerHighest;
      tagTextColor = AppTheme.onSurfaceVariant;
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ContactDetailScreen(contactName: contact['name'])));
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppTheme.onSurface.withOpacity(0.02),
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.person, color: AppTheme.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(contact['name'],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: tagBgColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(contact['tag'].toUpperCase(),
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: tagTextColor)),
                      ),
                      const SizedBox(width: 8),
                      Text(contact['time'],
                          style: const TextStyle(
                              color: AppTheme.outlineVariant,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppTheme.outlineVariant),
          ],
        ),
      ),
    );
  }
}

final List<Map<String, dynamic>> _mockContacts = [
  {'name': 'Alex Thompson', 'tag': 'Lead', 'time': '2m ago'},
  {'name': 'Urban Bloom Floral', 'tag': 'Paid', 'time': '1h ago'},
  {'name': 'Elena Rodriguez', 'tag': 'Pending', 'time': 'Yesterday'},
  {'name': 'Creative Spark Ltd', 'tag': 'Lead', 'time': '2d ago'},
];
