import 'package:flutter/material.dart';

import '../../../core/layout/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/link_launcher.dart';
import '../../../data/portfolio_data.dart';
import '../../navigation/portfolio_section.dart';
import '../../widgets/gradient_text.dart';
import '../../widgets/pill_button.dart';
import '../../widgets/reveal.dart';
import '../../widgets/section_container.dart';
import '../../widgets/social_icon_button.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final number = PortfolioSection.contact.index.toString().padLeft(2, '0');

    return ContentWidth(
      padding: EdgeInsets.fromLTRB(20, mobile ? 64 : 120, 20, mobile ? 64 : 100),
      child: Column(
        children: [
          Reveal(child: Text("$number. What's next?", style: AppText.label(size: 16))),
          const SizedBox(height: 20),
          Reveal(
            delay: const Duration(milliseconds: 100),
            child: GradientText(
              "Let's build something\ntogether",
              textAlign: TextAlign.center,
              style: AppText.heading(mobile ? 36 : 60),
            ),
          ),
          const SizedBox(height: 24),
          Reveal(
            delay: const Duration(milliseconds: 200),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Text(
                "I'm currently open to new opportunities. Whether you have a project in mind, "
                'a question, or just want to say hi, my inbox is always open.',
                textAlign: TextAlign.center,
                style: AppText.body(size: mobile ? 16 : 18),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Reveal(
            delay: const Duration(milliseconds: 300),
            child: PillButton(
              label: 'Say Hello',
              icon: Icons.send_rounded,
              onPressed: () => openLink('mailto:${PortfolioData.email}'),
            ),
          ),
          const SizedBox(height: 40),
          Reveal(
            delay: const Duration(milliseconds: 400),
            child: Wrap(
              spacing: 14,
              children: [
                for (final link in PortfolioData.socials) SocialIconButton(link: link),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Text(
        'Designed & built with Flutter by ${PortfolioData.name} · © ${DateTime.now().year}',
        textAlign: TextAlign.center,
        style: AppText.label(size: 13, color: AppColors.textSecondary),
      ),
    );
  }
}
