import 'package:flutter/material.dart';

/// Static profile screen.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: isPortrait ? _buildPortrait(context) : _buildLandscape(context),
      ),
    );
  }

  Widget _buildPortrait(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildProfilePicture(),
        const SizedBox(height: 12),
        _buildProfileDetails(),
        const SizedBox(height: 24),
        _buildStats(),
        const SizedBox(height: 24),
        _buildActions(),
        const SizedBox(height: 16),
        _buildOrientationText('portrait'),
      ],
    );
  }

  Widget _buildLandscape(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildProfilePicture()),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildProfileDetails(),
              const SizedBox(height: 16),
              _buildStats(),
              const SizedBox(height: 16),
              _buildActions(),
              const SizedBox(height: 12),
              _buildOrientationText('landscape'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfilePicture() {
    return const CircleAvatar(
      radius: 55,
      backgroundImage: AssetImage('assets/images/logo.png'),
    );
  }

  Widget _buildProfileDetails() {
    return Column(
      children: [
        const Text(
          'Sara Bekele',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(color: Colors.black, fontSize: 14),
            children: [
              TextSpan(
                text: 'B.Sc. Computer Science',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(text: ' · 3rd year'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStats() {
    return Row(
      children: [
        _buildStat('12', 'Events'),
        _buildStat('34', 'Notes'),
        _buildStat('3', 'Posts'),
      ],
    );
  }

  Widget _buildStat(String number, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(label, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildActions() {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.edit),
          label: const Text('Edit profile'),
        ),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.share),
          label: const Text('Share'),
        ),
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.logout),
          label: const Text('Sign out'),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.settings),
          tooltip: 'Settings',
        ),
      ],
    );
  }

  Widget _buildOrientationText(String orientation) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.shade200,
      ),
      child: Text('Orientation: $orientation'),
    );
  }
}
