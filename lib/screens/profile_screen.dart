import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swifty_companion_cluster/models/user.dart';

class ProfileScreen extends StatelessWidget {
  final User user;

  const ProfileScreen({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    final bool isOnline = user.location != null && user.location!.isNotEmpty;
    final Color statusColor =
        isOnline ? const Color(0xFF34D399) : const Color(0xFFF87171);

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleSpacing: 0,
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Center(
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xFF334155),
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(100),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.chevron_left, size: 24),
                color: const Color(0xFFF8FAFC),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    // Header Profile Card Section
                    Center(
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFF00BABC),
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF00BABC).withValues(alpha: 0.4),
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                )
                              ],
                            ),
                            child: CircleAvatar(
                              radius: 55,
                              backgroundColor: const Color(0xFF1E293B),
                              backgroundImage: user.imageUrl.isNotEmpty
                                  ? NetworkImage(user.imageUrl)
                                  : null,
                              child: user.imageUrl.isEmpty
                                  ? const Icon(
                                      Icons.person,
                                      size: 50,
                                      color: Color(0xFF94A3B8),
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            user.fullName,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              color: const Color(0xFFF8FAFC),
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '@${user.login.toLowerCase()}',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF00BABC),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor.withValues(alpha: 0.1),
                              border: Border.all(
                                color: statusColor.withValues(alpha: 0.3),
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.radio_button_on,
                                  color: statusColor,
                                  size: 13,
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    isOnline ? 'Online' : 'Unavailable',
                                    style: GoogleFonts.inter(
                                      color: statusColor,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Stat Cards
                    Row(
                      children: [
                        Expanded(
                          child: _detailsCard(
                            icon: Icons.trending_up,
                            label: 'Level',
                            value: user.level.toString(),
                            isCurrency: false,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _detailsCard(
                            icon: Icons.account_balance_wallet_rounded,
                            label: 'Wallet',
                            value: user.wallet.toString(),
                            isCurrency: true,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _detailsCard(
                            icon: Icons.emoji_events,
                            label: 'Eval. Points',
                            value: user.correctionPoints.toString(),
                            isCurrency: false,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _detailsCard(
                            icon: Icons.location_on_rounded,
                            label: 'Location',
                            value: user.location ?? 'Unavailable',
                            isCurrency: false,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Details Section Title
                    Text(
                      'STUDENT INFORMATION',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF94A3B8),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // User Info Stack Card List
                    _buildInfoTile(
                      icon: Icons.alternate_email_rounded,
                      label: 'Email Address',
                      value: user.email,
                    ),
                    _buildInfoTile(
                      icon: Icons.phone_android_rounded,
                      label: 'Phone Contact',
                      value: user.phone ?? 'N/A',
                    ),

                    const SizedBox(height: 12),
                    Text(
                      'SKILLS',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF94A3B8),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Single Container Card for Skills
                    _buildSkillsSection(user.skills),
                    const SizedBox(height: 24),

                    Text(
                      'PROJECTS',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF94A3B8),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Projects List
                    _buildProjectsSection(user.projects),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSkillsSection(List<dynamic> skills) {
    if (skills.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: const Color(0xFF334155).withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        child: Text(
          'No skills reported',
          style: GoogleFonts.inter(
            color: const Color(0xFF64748B),
            fontSize: 14,
          ),
        ),
      );
    }

    final List<Color> skillColors = [
      const Color(0xFF14B8A6),
      const Color(0xFF3B82F6),
      const Color(0xFF8B5CF6),
      const Color(0xFF10B981),
      const Color(0xFFF59E0B),
      const Color(0xFFEC4899),
      const Color(0xFF6366F1),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF334155).withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Column(
        children: skills.asMap().entries.map((entry) {
          final int index = entry.key;
          final skill = entry.value;

          final String skillName = skill['name']?.toString() ?? 'Unknown';
          final double rawLevel = (skill['level'] is num)
              ? (skill['level'] as num).toDouble()
              : 0.0;

          const double maxSkillLevel = 21.0;
          final double progressRatio =
              (rawLevel / maxSkillLevel).clamp(0.0, 1.0);
          final int percentage = (progressRatio * 100).round();

          final Color barColor = skillColors[index % skillColors.length];

          return Padding(
            padding: EdgeInsets.only(
              bottom: index == skills.length - 1 ? 0 : 20.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        skillName,
                        style: GoogleFonts.inter(
                          color: const Color(0xFFF8FAFC),
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Text(
                          'lvl ${rawLevel.toStringAsFixed(2)}  •  $percentage%',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF94A3B8),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: LinearProgressIndicator(
                    value: progressRatio,
                    minHeight: 8,
                    backgroundColor: const Color(0xFF0F172A),
                    valueColor: AlwaysStoppedAnimation<Color>(barColor),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildProjectsSection(List<dynamic> projects) {
    if (projects.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: const Color(0xFF334155).withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        child: Text(
          'No projects found',
          style: GoogleFonts.inter(
            color: const Color(0xFF64748B),
            fontSize: 14,
          ),
        ),
      );
    }

    return Column(
      children: projects.map((project) {
        final String projectName =
            project['project']?['name']?.toString() ?? 'Unknown Project';
        final bool? isValidated = project['validated?'];
        final String status = project['status']?.toString() ?? '';
        final int? finalMark = project['final_mark'] is num
            ? (project['final_mark'] as num).toInt()
            : null;

        Color badgeColor;
        Color badgeBg;
        IconData statusIcon;
        String badgeText;

        if (isValidated == true) {
          badgeText = 'Passed';
          badgeColor = const Color(0xFF34D399);
          badgeBg = const Color(0xFF059669).withValues(alpha: 0.18);
          statusIcon = Icons.check_circle_outline_rounded;
        } else if (isValidated == false) {
          badgeText = 'Failed';
          badgeColor = const Color(0xFFF87171);
          badgeBg = const Color(0xFFDC2626).withValues(alpha: 0.18);
          statusIcon = Icons.highlight_off_rounded;
        } else {
          badgeText = status.isNotEmpty ? status : 'In Progress';
          badgeColor = const Color(0xFFF59E0B);
          badgeBg = const Color(0xFFD97706).withValues(alpha: 0.18);
          statusIcon = Icons.hourglass_empty_rounded;
        }

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(
              color: const Color(0xFF334155).withValues(alpha: 0.5),
              width: 1,
            ),
          ),
          child: Table(
            columnWidths: const {
              0: FixedColumnWidth(28), // Icon width
              1: FlexColumnWidth(1), // Project Name fills available space
              2: IntrinsicColumnWidth(), // Badge takes ONLY required text width
              3: FixedColumnWidth(34), // Score locks into neat aligned column
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              TableRow(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Icon(statusIcon, color: badgeColor, size: 20),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      projectName,
                      style: GoogleFonts.jetBrainsMono(
                        color: const Color(0xFFF8FAFC),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        badgeText,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: badgeColor,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    finalMark != null ? '$finalMark' : '-',
                    textAlign: TextAlign.right,
                    style: GoogleFonts.jetBrainsMono(
                      color: const Color(0xFFF8FAFC),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _detailsCard({
    required IconData icon,
    required String label,
    required String value,
    bool isCurrency = false,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF334155).withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF00BABC).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(icon, color: const Color(0xFF48DADC), size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: GoogleFonts.inter(
              color: const Color(0xFF94A3B8),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value + (isCurrency ? ' ₳' : ''),
            style: GoogleFonts.inter(
              color: const Color(0xFFF8FAFC),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF334155).withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF48DADC), size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    color: const Color(0xFF94A3B8),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFF8FAFC),
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
