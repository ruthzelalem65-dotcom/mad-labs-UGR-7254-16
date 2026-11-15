import 'package:flutter/material.dart';

import '../models/event.dart';

/// Full-screen detail for one event. Pushed on the root navigator.
class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({required this.event, super.key});

  final Event? event;

  @override
  Widget build(BuildContext context) {
    final event = this.event;

    if (event == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Event not found')),
      );
    }

    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(event.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(event.title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.schedule),
            title: Text('${event.start}'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.place),
            title: Text(event.venue.label),
            subtitle: Text(event.venue.location),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.confirmation_number),
            title: Text(event.isFree ? 'Free' : 'Paid'),
          ),
          if (event.description.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(event.description, style: theme.textTheme.bodyLarge),
          ],
        ],
      ),

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              tooltip: 'Share',
              onPressed: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Share ${event.title}')));
              },
              icon: const Icon(Icons.share),
            ),
            IconButton(
              tooltip: 'Add to calendar',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Add ${event.title} to calendar')),
                );
              },
              icon: const Icon(Icons.calendar_today),
            ),
            IconButton(
              tooltip: 'Bookmark',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Bookmarked ${event.title}')),
                );
              },
              icon: const Icon(Icons.bookmark_border),
            ),
          ],
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Registered for ${event.title}')),
          );
        },
        icon: const Icon(Icons.confirmation_number),
        label: const Text('Register'),
      ),
    );
  }
}
