import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'responsive.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _subject = TextEditingController();
  final _message = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _subject.dispose();
    _message.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: AppColors.accent,
          content: Text(
            "Thanks! I'll get back to you soon.",
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
      _name.clear();
      _email.clear();
      _subject.clear();
      _message.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final padding = responsiveHorizontalPadding(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: padding.horizontal,
        vertical: Responsive.isMobile(context) ? 60 : 100,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 800;
          final left = const _ContactInfo();
          final right = _ContactForm(
            formKey: _formKey,
            name: _name,
            email: _email,
            subject: _subject,
            message: _message,
            onSubmit: _submit,
          );
          if (isMobile) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [left, const SizedBox(height: 40), right],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 4, child: left),
              const SizedBox(width: 60),
              Expanded(flex: 6, child: right),
            ],
          );
        },
      ),
    );
  }
}

class _ContactInfo extends StatelessWidget {
  const _ContactInfo();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Get In Touch',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 16),
            Container(width: 60, height: 1, color: AppColors.accent),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'Let\'s Build\nSomething Great.',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: Responsive.isMobile(context) ? 28 : 36,
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Have a project in mind or want to collaborate? Drop me a line and '
          'I will get back to you as soon as possible.',
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 14,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 36),
        _InfoRow(
          icon: Icons.location_on_outlined,
          label: 'Address',
          value: 'Chittagong, Bangladesh',
        ),
        const SizedBox(height: 20),
        _InfoRow(
          icon: Icons.phone_outlined,
          label: 'Phone',
          value: '+880 1XXX-XXXXXX',
        ),
        const SizedBox(height: 20),
        _InfoRow(
          icon: Icons.email_outlined,
          label: 'Email',
          value: 'nazmul@example.com',
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, color: AppColors.accent, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactForm extends StatelessWidget {
  const _ContactForm({
    required this.formKey,
    required this.name,
    required this.email,
    required this.subject,
    required this.message,
    required this.onSubmit,
  });
  final GlobalKey<FormState> formKey;
  final TextEditingController name;
  final TextEditingController email;
  final TextEditingController subject;
  final TextEditingController message;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: name,
                  decoration: const InputDecoration(hintText: 'Your Name'),
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Please enter your name' : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: email,
                  decoration: const InputDecoration(hintText: 'Your Email'),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Enter your email';
                    if (!v.contains('@')) return 'Enter a valid email';
                    return null;
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: subject,
            decoration: const InputDecoration(hintText: 'Subject'),
            validator: (v) =>
                v == null || v.isEmpty ? 'Please enter a subject' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: message,
            maxLines: 6,
            decoration: const InputDecoration(hintText: 'Your Message'),
            validator: (v) =>
                v == null || v.isEmpty ? 'Please enter a message' : null,
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: ElevatedButton(
              onPressed: onSubmit,
              child: const Text('SEND MESSAGE'),
            ),
          ),
        ],
      ),
    );
  }
}