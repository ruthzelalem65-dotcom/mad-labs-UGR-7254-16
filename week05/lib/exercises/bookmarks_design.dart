
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() => runApp(const ProviderScope(child: BookmarksApp()));

class Talk {
  const Talk({required this.id, required this.title});

  final String id;
  final String title;
}

const talks = [
  Talk(id: 't1', title: 'Flutter on low-cost phones'),
  Talk(id: 't2', title: 'Amharic text input'),
  Talk(id: 't3', title: 'Testing with fakes'),
  Talk(id: 't4', title: 'Offline-first apps'),
];

// Shared state: a Set containing the IDs of bookmarked talks.
class BookmarksNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void toggle(String talkId) {
    final updated = {...state};

    if (!updated.add(talkId)) {
      updated.remove(talkId);
    }

    state = updated;
  }
}

final bookmarksProvider =
    NotifierProvider<BookmarksNotifier, Set<String>>(
  BookmarksNotifier.new,
);

class BookmarksApp extends StatelessWidget {
  const BookmarksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Talks', home: TalksPage());
  }
}

class TalksPage extends StatelessWidget {
  const TalksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Talks'),
        actions: [
          const BookmarkCount(),
          IconButton(
            tooltip: 'Saved',
            icon: const Icon(Icons.bookmarks_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => const SavedPage(),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          for (final talk in talks)
            ListTile(
              title: Text(talk.title),
              trailing: BookmarkButton(talk: talk),
            ),
        ],
      ),
    );
  }
}

// Watches the shared provider to display the correct icon.
class BookmarkButton extends ConsumerWidget {
  const BookmarkButton({required this.talk, super.key});

  final Talk talk;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(bookmarksProvider).contains(talk.id);

    return IconButton(
      tooltip: saved ? 'Remove bookmark' : 'Bookmark',
      icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
      onPressed: () {
        ref.read(bookmarksProvider.notifier).toggle(talk.id);
      },
    );
  }
}

// Watches the shared provider to display the current count.
class BookmarkCount extends ConsumerWidget {
  const BookmarkCount({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(bookmarksProvider).length;

    return Center(child: Text('Bookmarks: $count'));
  }
}

// Watches the same provider to display all bookmarked talks.
class SavedPage extends ConsumerWidget {
  const SavedPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedIds = ref.watch(bookmarksProvider);
    final savedTalks = talks
        .where((talk) => savedIds.contains(talk.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: savedTalks.isEmpty
          ? const Center(child: Text('No bookmarks yet.'))
          : ListView(
              children: [
                for (final talk in savedTalks)
                  ListTile(
                    title: Text(talk.title),
                    trailing: BookmarkButton(talk: talk),
                  ),
              ],
            ),
    );
  }
}

