import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(home: SuryaPortfolio(), debugShowCheckedModeBanner: false),
);

class SuryaPortfolio extends StatelessWidget {
  const SuryaPortfolio({super.key});

  void _openUrl(BuildContext context, String urlString) {
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: const Color(0xFF131B2A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFF00FF9D), width: 0.8),
        ),
        title: const Text(
          "Link",
          style: TextStyle(
            color: Color(0xFF00FF9D),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Copy or open this link:",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 8),
            SelectableText(
              urlString,
              style: const TextStyle(
                color: Color(0xFF00FF9D),
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: const Text(
              "CLOSE",
              style: TextStyle(
                color: Color(0xFF00FF9D),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E17),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (ctx, constraints) {
            final w = constraints.maxWidth;
            final isDesk = w >= 900;
            final pad = isDesk ? 48.0 : 16.0;
            final cardW = isDesk
                ? (w > 1200 ? 1200 : w - (pad * 2) - 40) / 2
                : double.infinity;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: pad, vertical: 24),
                  children: [
                    Wrap(
                      alignment: isDesk
                          ? WrapAlignment.spaceBetween
                          : WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        Column(
                          crossAxisAlignment: isDesk
                              ? CrossAxisAlignment.start
                              : CrossAxisAlignment.center,
                          children: const [
                            Text(
                              "SURYA S",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 3,
                                fontSize: 20,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "FULL STACK DEVELOPER INTERN",
                              style: TextStyle(
                                color: Color(0xFF00FF9D),
                                fontSize: 10,
                                letterSpacing: 1.8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Wrap(
                          spacing: 12,
                          alignment: WrapAlignment.center,
                          children: [
                            _HoverButton(
                              label: "GitHub",
                              icon: Icons.code_rounded,
                              isPrimary: false,
                              onTap: () => _openUrl(
                                ctx,
                                "https://github.com/suryasivanesan",
                              ),
                            ),
                            _HoverButton(
                              label: "LinkedIn",
                              icon: Icons.link_rounded,
                              isPrimary: true,
                              onTap: () => _openUrl(
                                ctx,
                                "https://www.linkedin.com/in/surya-s",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),

                    Flex(
                      direction: isDesk ? Axis.horizontal : Axis.vertical,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: isDesk ? 6 : 0,
                          child: Column(
                            crossAxisAlignment: isDesk
                                ? CrossAxisAlignment.start
                                : CrossAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFF00FF9D,
                                  ).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: const Color(
                                      0xFF00FF9D,
                                    ).withValues(alpha: 0.3),
                                  ),
                                ),
                                child: const Text(
                                  "CURRENT: FULL STACK INTERN • CYBER SECURITY GRADUATE",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xFF00FF9D),
                                    fontSize: 9.5,
                                    letterSpacing: 1.2,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                "Building Scalable,\nSecure Web Apps",
                                textAlign: isDesk
                                    ? TextAlign.start
                                    : TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isDesk ? 48 : 30,
                                  fontWeight: FontWeight.w900,
                                  height: 1.15,
                                  shadows: [
                                    Shadow(
                                      color: const Color(
                                        0xFF00FF9D,
                                      ).withValues(alpha: 0.25),
                                      blurRadius: 20,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                "Motivated and detail-oriented Computer Science and Engineering student specializing in Cyber Security. Solid foundation in network security, ethical hacking principles, and secure software development through academic projects and structured internships.",
                                textAlign: isDesk
                                    ? TextAlign.start
                                    : TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: isDesk ? 36 : 0,
                          height: isDesk ? 0 : 28,
                        ),
                        Expanded(
                          flex: isDesk ? 4 : 0,
                          child: const _HoverCard(
                            padding: EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "ACADEMIC PROFILE",
                                      style: TextStyle(
                                        color: Color(0xFF00FF9D),
                                        fontSize: 11,
                                        letterSpacing: 1.5,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Icon(
                                      Icons.school_outlined,
                                      color: Color(0xFF00FF9D),
                                      size: 18,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 14),
                                Text(
                                  "Muthayammal Engineering College, Rasipuram",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.5,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "B.E CSE (Cyber Security) • 2022 - 2026",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "CGPA: 7.27",
                                  style: TextStyle(
                                    color: Color(0xFF00FF9D),
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Divider(color: Colors.white12, height: 24),
                                Text(
                                  "Bharathiyar Matric Hr Sec School, Attur",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "HSC: 68% (2021-2022) | SSLC: 90% (2019-2020)",
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 36),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF101724),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Wrap(
                        alignment: WrapAlignment.spaceAround,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 20,
                        runSpacing: 16,
                        children: [
                          _SkillItem(
                            label: "CORE LANGUAGES",
                            value: "Java, Python, C++, SQL",
                            isCenter: !isDesk,
                          ),
                          _SkillItem(
                            label: "SOFTWARE CONCEPTS",
                            value: "Frontend Dev, Desktop Logic, Encryption",
                            isCenter: !isDesk,
                          ),
                          _SkillItem(
                            label: "TOOLS & PLATFORMS",
                            value: "GitHub, MS Office, Windows, Linux Basics",
                            isCenter: !isDesk,
                          ),
                          _SkillItem(
                            label: "CORE SECURITY",
                            value: "Network Security, InfoSec Basics",
                            isCenter: !isDesk,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),

                    Center(
                      child: Column(
                        crossAxisAlignment: isDesk
                            ? CrossAxisAlignment.start
                            : CrossAxisAlignment.center,
                        children: [
                          const Text(
                            "FEATURED PROJECT",
                            style: TextStyle(
                              color: Color(0xFF00FF9D),
                              letterSpacing: 2,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "End-to-End Secure Software Application",
                            textAlign: isDesk
                                ? TextAlign.start
                                : TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const _HoverCard(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "2025 • PYTHON • CRYPTOGRAPHY & STEGANOGRAPHY",
                            style: TextStyle(
                              color: Color(0xFF00FF9D),
                              fontSize: 10.5,
                              letterSpacing: 1,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Multi Layered DNA-Based Steganography and Modified RSA Framework for Ultra-Secure Data Transmission",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Architected and implemented a multi-layered security framework in Python, combining DNA-based steganography with a modified RSA algorithm to achieve ultra-secure data transmission and mitigate cryptanalytic attacks.",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12.5,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),

                    Center(
                      child: Column(
                        crossAxisAlignment: isDesk
                            ? CrossAxisAlignment.start
                            : CrossAxisAlignment.center,
                        children: [
                          const Text(
                            "WORK EXPERIENCE",
                            style: TextStyle(
                              color: Color(0xFF00FF9D),
                              letterSpacing: 2,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Development & Security Internships",
                            textAlign: isDesk
                                ? TextAlign.start
                                : TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      alignment: WrapAlignment.center,
                      children: [
                        SizedBox(
                          width: cardW,
                          child: const _HoverCard(
                            isCurrent: true,
                            child: _InternshipContent(
                              year: "SEPT 2026 - PRESENT",
                              location: "Salem",
                              company: "DESAT Infotech",
                              role: "Full Stack Developer (Intern)",
                              desc:
                                  "Developed and deployed a multi-tenant Manufacturing ERP (Next.js, NestJS, Prisma, PostgreSQL) and Flutter mobile interfaces featuring granular RBAC, automated stock deduction, dynamic costing, and billing exports.",
                            ),
                          ),
                        ),
                        SizedBox(
                          width: cardW,
                          child: const _HoverCard(
                            child: _InternshipContent(
                              year: "DEC 2025 - MAR 2026",
                              location: "Chennai",
                              company: "Stellaraa Edutech Pvt Ltd",
                              role: "Cyber Security Intern",
                              desc:
                                  "Gained practical insights into data protection, cryptography basics, and regulatory frameworks to ensure systems align with modern security standards.",
                            ),
                          ),
                        ),
                        SizedBox(
                          width: cardW,
                          child: const _HoverCard(
                            child: _InternshipContent(
                              year: "JUN 2025 - JUL 2025",
                              location: "Chennai",
                              company: "Code Alpha",
                              role: "Cyber Security Intern",
                              desc:
                                  "Executed vulnerability assessments and penetration testing on simulated systems to identify security gaps.",
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),

                    Center(
                      child: Column(
                        crossAxisAlignment: isDesk
                            ? CrossAxisAlignment.start
                            : CrossAxisAlignment.center,
                        children: [
                          const Text(
                            "CREDENTIALS",
                            style: TextStyle(
                              color: Color(0xFF00FF9D),
                              letterSpacing: 2,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Certifications",
                            textAlign: isDesk
                                ? TextAlign.start
                                : TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: isDesk
                          ? WrapAlignment.start
                          : WrapAlignment.center,
                      children: const [
                        _HoverBadge(
                          title: "IBM",
                          cert: "Cybersecurity Fundamentals",
                        ),
                        _HoverBadge(
                          title: "Simplilearn Skillup",
                          cert: "Ethical Hacking",
                        ),
                      ],
                    ),
                    const SizedBox(height: 44),

                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: const BoxDecoration(
                        border: Border(top: BorderSide(color: Colors.white10)),
                      ),
                      child: Wrap(
                        alignment: isDesk
                            ? WrapAlignment.spaceBetween
                            : WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 16,
                        runSpacing: 12,
                        children: [
                          const Text(
                            "SURYA S  •  Attur, Salem",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white38,
                              fontSize: 11.5,
                            ),
                          ),
                          Wrap(
                            spacing: 14,
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              InkWell(
                                onTap: () => _openUrl(
                                  ctx,
                                  "mailto:suryasivanesan14@gmail.com",
                                ),
                                borderRadius: BorderRadius.circular(4),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.email_outlined,
                                        size: 14,
                                        color: Color(0xFF00FF9D),
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        "suryasivanesan14@gmail.com",
                                        style: TextStyle(
                                          color: Color(0xFF00FF9D),
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Text(
                                "•",
                                style: TextStyle(color: Colors.white24),
                              ),
                              InkWell(
                                onTap: () => _openUrl(ctx, "tel:+916382292739"),
                                borderRadius: BorderRadius.circular(4),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.phone_outlined,
                                        size: 14,
                                        color: Colors.white70,
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        "+91 6382292739",
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ---------------- COMPONENTS ----------------

class _HoverCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool isCurrent;
  const _HoverCard({
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.isCurrent = false,
  });

  @override
  State<_HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<_HoverCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hover ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: _hover ? const Color(0xFF141F32) : const Color(0xFF0F1726),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: widget.isCurrent
                ? const Color(0xFF00FF9D)
                : (_hover ? const Color(0xFF00FF9D) : Colors.white12),
            width: widget.isCurrent || _hover ? 1.2 : 0.8,
          ),
          boxShadow: [
            BoxShadow(
              color: (widget.isCurrent || _hover)
                  ? const Color(0xFF00FF9D).withValues(alpha: 0.15)
                  : Colors.transparent,
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(padding: widget.padding, child: widget.child),
      ),
    );
  }
}

class _HoverButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final bool isPrimary;
  final VoidCallback onTap;
  const _HoverButton({
    required this.label,
    this.icon,
    required this.isPrimary,
    required this.onTap,
  });

  @override
  State<_HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<_HoverButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.isPrimary
                ? (_hover ? const Color(0xFF15FFAA) : const Color(0xFF00FF9D))
                : (_hover ? Colors.white12 : const Color(0xFF141C2B)),
            foregroundColor: widget.isPrimary ? Colors.black : Colors.white,
            elevation: _hover ? 6 : 0,
            shadowColor: widget.isPrimary
                ? const Color(0xFF00FF9D).withValues(alpha: 0.5)
                : Colors.transparent,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: widget.isPrimary
                  ? BorderSide.none
                  : const BorderSide(color: Colors.white24),
            ),
          ),
          onPressed: widget.onTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 14),
                const SizedBox(width: 8),
              ],
              Text(
                widget.label,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 1,
                  color: widget.isPrimary ? Colors.black : Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HoverBadge extends StatefulWidget {
  final String title, cert;
  const _HoverBadge({required this.title, required this.cert});

  @override
  State<_HoverBadge> createState() => _HoverBadgeState();
}

class _HoverBadgeState extends State<_HoverBadge> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: _hover ? const Color(0xFF141F32) : const Color(0xFF0F1726),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _hover ? const Color(0xFF00FF9D) : Colors.white12,
            width: _hover ? 1 : 0.8,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified, size: 16, color: Color(0xFF00FF9D)),
              const SizedBox(width: 8),
              Text(
                "${widget.title}: ${widget.cert}",
                style: const TextStyle(color: Colors.white70, fontSize: 11.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkillItem extends StatelessWidget {
  final String label, value;
  final bool isCenter;
  const _SkillItem({
    required this.label,
    required this.value,
    this.isCenter = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isCenter
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          textAlign: isCenter ? TextAlign.center : TextAlign.start,
          style: const TextStyle(
            color: Color(0xFF00FF9D),
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          textAlign: isCenter ? TextAlign.center : TextAlign.start,
          style: const TextStyle(color: Colors.white70, fontSize: 11.5),
        ),
      ],
    );
  }
}

class _InternshipContent extends StatelessWidget {
  final String year, location, company, role, desc;
  const _InternshipContent({
    required this.year,
    required this.location,
    required this.company,
    required this.role,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              year,
              style: const TextStyle(
                color: Color(0xFF00FF9D),
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
            Text(
              location,
              style: const TextStyle(color: Colors.white38, fontSize: 11),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          company,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          role,
          style: const TextStyle(color: Colors.white60, fontSize: 11.5),
        ),
        const SizedBox(height: 10),
        Text(
          desc,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 11.5,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
