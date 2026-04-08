import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ContactDetailScreen extends StatelessWidget {
  final String contactName;

  const ContactDetailScreen({super.key, required this.contactName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Icon(Icons.person, color: AppTheme.primary, size: 40),
            ),
            const SizedBox(height: 16),
            Text(contactName,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.tertiaryContainer.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('LEAD',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.tertiaryContainer)),
            ),
            const SizedBox(height: 32),
            _buildActionButtons(),
            const SizedBox(height: 32),
            _buildNotesSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primary, AppTheme.primaryContainer],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(9999), // full radius rule
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(9999),
                onTap: () {},
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.chat, color: AppTheme.onPrimary, size: 20),
                      SizedBox(width: 8),
                      Text('WhatsApp',
                          style: TextStyle(
                              color: AppTheme.onPrimary,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
             decoration: BoxDecoration(
              color: AppTheme.surfaceContainerLowest,
              border: Border.all(color: AppTheme.primary.withOpacity(0.1)),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(9999),
                onTap: () {},
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.notifications_active_outlined, color: AppTheme.primary, size: 20),
                      SizedBox(width: 8),
                      Text('Remind Me',
                          style: TextStyle(
                              color: AppTheme.primary,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNotesSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Notes',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              Icon(Icons.edit, color: AppTheme.outlineVariant, size: 18),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            '"Requested pricing for the premium plan last Tuesday. Need to send PDF catalog."',
            style: TextStyle(
                color: AppTheme.onSurfaceVariant,
                fontSize: 14,
                fontStyle: FontStyle.italic,
                height: 1.5),
          ),
          const SizedBox(height: 16),
          Divider(color: AppTheme.outlineVariant.withOpacity(0.2)),
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(
              hintText: 'Add quick note...',
              hintStyle: const TextStyle(color: AppTheme.outlineVariant),
              border: InputBorder.none,
              filled: true,
              fillColor: AppTheme.surfaceContainerLowest,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppTheme.primary.withOpacity(0.2)),
              ),
            ),
          )
        ],
      ),
    );
  }
}
