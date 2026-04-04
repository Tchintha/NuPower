import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  final teamMembers = const [
    _TeamMember(
      name: 'Meduletu Kamati',
      role: 'Co-founder',
      email: 'meduletu.kamati@gmail.com',
      organisation: 'Tech Hackers',
    ),
    _TeamMember(
      name: 'Ra\'hab Mukirai',
      role: 'Co-founder',
      email: 'rahabmukirai@gmail.com',
      organisation: 'Tech Hacker',
    ),
    _TeamMember(
      name: 'Tchintha Mkandawire',
      role: 'Co-founder',
      email: 'tchinthamk@gmail.com',
      organisation: 'Tech Hacker',
    ),
    _TeamMember(
      name: 'Foibe Eriki',
      role: 'Co-founder',
      email: 'erikifoibe@gmail.com',
      organisation: 'Tech Hacker',
    ),
    _TeamMember(
      name: 'Panashe Mushaninga',
      role: 'Co-founder',
      email: 'pbmushaninga@gmail.com',
      organisation: 'Tech Hacker',
    ),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submit() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Message captured locally (demo).')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration:
            const BoxDecoration(gradient: PortalGradients.pageBackground),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            const PortalSectionHeroCard(
              title: 'Contact Us',
              description:
                  'Reach the team for questions about uranium mining, educational content, or collaboration opportunities.',
            ),
            const SizedBox(height: 18),
            _ContactInfoCard(
              onSubmit: _submit,
              nameController: _nameController,
              emailController: _emailController,
              subjectController: _subjectController,
              messageController: _messageController,
            ),
            const SizedBox(height: 18),
            const PortalStatusNotice(
              text:
                  'The form is kept local in this mobile build. Email delivery can be wired in later if needed.',
            ),
            const SizedBox(height: 18),
            _ContactDetailsCard(teamMembers: teamMembers),
            const SizedBox(height: 18),
            const _OfficeHoursCard(),
          ],
        ),
      ),
    );
  }
}

class _ContactInfoCard extends StatelessWidget {
  const _ContactInfoCard({
    required this.onSubmit,
    required this.nameController,
    required this.emailController,
    required this.subjectController,
    required this.messageController,
  });

  final VoidCallback onSubmit;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController subjectController;
  final TextEditingController messageController;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Send us a Message',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: emailController,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: subjectController,
            decoration: const InputDecoration(labelText: 'Subject'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: messageController,
            minLines: 4,
            maxLines: 6,
            decoration: const InputDecoration(labelText: 'Message'),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onSubmit,
              icon: const Icon(Icons.send_rounded),
              label: const Text('Send Message'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactDetailsCard extends StatelessWidget {
  const _ContactDetailsCard({required this.teamMembers});

  final List<_TeamMember> teamMembers;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Contact Information',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          const SizedBox(height: 12),
          const _InfoRow(
            icon: Icons.mail_rounded,
            title: 'Email',
            value: 'info@bytecode.com',
          ),
          const SizedBox(height: 10),
          const _InfoRow(
            icon: Icons.phone_rounded,
            title: 'Phone',
            value: '+264 61 111 111 1',
          ),
          const SizedBox(height: 10),
          const _InfoRow(
            icon: Icons.location_on_rounded,
            title: 'Address',
            value: 'International University of Management\nWindhoek, Namibia',
          ),
          const SizedBox(height: 16),
          const Text(
            'Our Team',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          const SizedBox(height: 12),
          for (final member in teamMembers)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _TeamMemberCard(member: member),
            ),
        ],
      ),
    );
  }
}

class _OfficeHoursCard extends StatelessWidget {
  const _OfficeHoursCard();

  @override
  Widget build(BuildContext context) {
    final hours = [
      ('Monday - Friday', '8:00 AM - 5:00 PM'),
      ('Saturday', '9:00 AM - 1:00 PM'),
      ('Sunday', 'Closed'),
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Office Hours',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          const SizedBox(height: 12),
          for (final entry in hours)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(entry.$1),
                  Text(
                    entry.$2,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: PortalColors.brandPrimary, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: PortalColors.textSoft,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TeamMemberCard extends StatelessWidget {
  const _TeamMemberCard({required this.member});

  final _TeamMember member;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAF8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: PortalGradients.brand,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person_rounded, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                Text(
                  member.role,
                  style: const TextStyle(color: PortalColors.brandPrimary),
                ),
                Text(
                  member.organisation,
                  style: const TextStyle(color: PortalColors.textSoft),
                ),
                Text(
                  member.email,
                  style: const TextStyle(color: PortalColors.textSoft),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TeamMember {
  const _TeamMember({
    required this.name,
    required this.role,
    required this.email,
    required this.organisation,
  });

  final String name;
  final String role;
  final String email;
  final String organisation;
}
