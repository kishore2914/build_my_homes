import 'package:flutter/material.dart';
import 'theme.dart';
import 'widgets.dart';
import 'models.dart';
import 'add_phase_dialog.dart';

class PhasesScreen extends StatefulWidget {
  const PhasesScreen({super.key});

  @override
  State<PhasesScreen> createState() => _PhasesScreenState();
}

class _PhasesScreenState extends State<PhasesScreen> {
  bool _isGanttView = false;
  String _selectedProject = 'All Projects';
  String _selectedTime = 'All Time';


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeader(),
        Expanded(
          child: _isGanttView ? _buildGanttView() : _buildListView(),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const AddPhaseDialog(),
                  );
                },
                icon: const Icon(Icons.add, size: 20),
                label: const Text('Create Phase'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
              ),
              const Spacer(),
              _buildViewToggle(),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              if (_isGanttView) ...[
                Expanded(
                  child: _buildSimpleFilter(
                    ['All Time', 'This Month', 'This Year'],
                    _selectedTime,
                    (val) => setState(() => _selectedTime = val!),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(child: _buildProjectFilter()),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search phases...',
              prefixIcon: const Icon(Icons.search, size: 20),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.withAlpha(50)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.withAlpha(50)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleFilter(List<String> items, String value, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withAlpha(50)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down, size: 18),
          style: const TextStyle(color: AppTheme.textDark, fontSize: 11),
          items: items.map((String val) {
            return DropdownMenuItem<String>(
              value: val,
              child: Text(val),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }


  Widget _buildViewToggle() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withAlpha(50)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.list, color: !_isGanttView ? AppTheme.primaryBlue : AppTheme.textMedium),
            onPressed: () => setState(() => _isGanttView = false),
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            padding: EdgeInsets.zero,
          ),
          Container(width: 1, height: 16, color: Colors.grey.withAlpha(50)),
          IconButton(
            icon: Icon(Icons.bar_chart, color: _isGanttView ? AppTheme.primaryBlue : AppTheme.textMedium),
            onPressed: () => setState(() => _isGanttView = true),
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  Widget _buildProjectFilter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withAlpha(50)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: _selectedProject,
          icon: const Icon(Icons.keyboard_arrow_down, size: 18),
          style: const TextStyle(color: AppTheme.textDark, fontSize: 12),
          items: ['All Projects', 'Cineplex', 'KG Mall'].map((String val) {
            return DropdownMenuItem<String>(
              value: val,
              child: Text(val, overflow: TextOverflow.ellipsis),
            );
          }).toList(),
          onChanged: (val) => setState(() => _selectedProject = val!),
        ),
      ),
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: MockData.phases.length,
      itemBuilder: (context, index) {
        final phase = MockData.phases[index];
        return _buildPhaseCard(context, phase);
      },
    );
  }

  Widget _buildPhaseCard(BuildContext context, Phase phase) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: CustomCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Section: Title & Actions
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        phase.title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Project: ${phase.projectTitle}',
                        style: const TextStyle(color: AppTheme.textMedium, fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      // Info Rows
                      _buildInfoRow(Icons.calendar_today_outlined, '10 Sept - 17 Sept', phase.status),
                      const SizedBox(height: 4),
                      _buildInfoRow(Icons.person_outline, 'Contractor: ${phase.contractor}', null),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Actions Wrap
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildTinyActionButton(context, 'View Details', AppTheme.accentEmerald, () {}),
                _buildTinyActionButton(context, 'Edit', AppTheme.primaryBlue, () {}),
                _buildTinyActionButton(context, 'Delete', AppTheme.errorRed, () {}),
              ],
            ),
            const SizedBox(height: 16),
            // Financial Grid (2x2)
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 2.2,
              children: [
                _buildStatMiniCard('Budget', '₹5,000', null, null, Icons.attach_money),
                _buildStatMiniCard('Income', '₹3,170', '7 trans', AppTheme.accentEmerald, Icons.trending_up),
                _buildStatMiniCard('Expenses', '₹4,226', '8 trans', AppTheme.errorRed, Icons.trending_down),
                _buildStatMiniCard('Spent', '₹4,226', null, null, Icons.payments_outlined),
              ],
            ),
            const SizedBox(height: 16),
            // Progress Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Budget Usage', style: TextStyle(color: AppTheme.textMedium, fontSize: 11, fontWeight: FontWeight.bold)),
                Text('${(phase.progress * 100).toInt()}%', style: const TextStyle(color: AppTheme.textMedium, fontSize: 11, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: phase.progress,
                backgroundColor: Colors.grey.withAlpha(30),
                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                minHeight: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text, String? status) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Icon(icon, size: 12, color: AppTheme.textLight),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(color: AppTheme.textMedium, fontSize: 11),
          overflow: TextOverflow.ellipsis,
        ),
        if (status != null) ...[
          const SizedBox(width: 6),
          _buildStatusBadge(status),
        ],
      ],
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color = AppTheme.warningGold;
    if (status == 'Completed') color = AppTheme.accentEmerald;
    if (status == 'Ongoing') color = AppTheme.primaryBlue;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        status,
        style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildTinyActionButton(BuildContext context, String label, Color color, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        minimumSize: const Size(0, 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        elevation: 0,
        visualDensity: VisualDensity.compact,
      ),
      child: Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildStatMiniCard(String label, String value, String? subValue, Color? subColor, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: subColor != null ? subColor.withAlpha(10) : AppTheme.backgroundGray.withAlpha(100),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: subColor != null ? subColor.withAlpha(30) : Colors.grey.withAlpha(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: Text(label, style: const TextStyle(color: AppTheme.textMedium, fontSize: 9), overflow: TextOverflow.ellipsis)),
              Icon(icon, size: 10, color: subColor ?? AppTheme.textLight),
            ],
          ),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
          if (subValue != null)
            Text(subValue, style: TextStyle(color: subColor ?? AppTheme.textMedium, fontSize: 8)),
        ],
      ),
    );
  }

  Widget _buildGanttView() {
    final Map<String, List<Phase>> projectGroups = _groupPhasesByProject();
    final timelineStart = DateTime(2025, 9, 1);
    const dayWidth = 12.0;
    const leftPanelWidth = 120.0;
    const timelineWidth = 122 * dayWidth; // ~4 months

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: projectGroups.entries.map((entry) {
          return _buildProjectGanttCard(entry.key, entry.value, timelineStart, dayWidth, leftPanelWidth, timelineWidth);
        }).toList()
          ..add(_buildGanttLegend()),
      ),
    );
  }

  Map<String, List<Phase>> _groupPhasesByProject() {
    final Map<String, List<Phase>> groups = {};
    for (var phase in MockData.phases) {
      if (!groups.containsKey(phase.projectTitle)) {
        groups[phase.projectTitle] = [];
      }
      groups[phase.projectTitle]!.add(phase);
    }
    return groups;
  }

  Widget _buildProjectGanttCard(String projectTitle, List<Phase> phases, DateTime start, double dayWidth, double leftWidth, double timelineWidth) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: CustomCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(projectTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(bottom: 20),
              child: Stack(
                children: [
                   // Timeline Header & Today Line
                  _buildTimelineBackground(start, dayWidth, timelineWidth, leftWidth, phases.length),
                  
                  // Phase Rows
                  Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: Column(
                      children: phases.map((phase) {
                        return _buildGanttRow(phase, start, dayWidth, leftWidth);
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineBackground(DateTime start, double dayWidth, double width, double leftWidth, int rowCount) {
    final totalHeight = rowCount * 80.0 + 40.0;
    final today = DateTime(2025, 10, 20); // Static today from screenshot
    final todayOffset = today.difference(start).inDays * dayWidth + leftWidth;

    return SizedBox(
      width: width + leftWidth,
      height: totalHeight,
      child: Stack(
        children: [
          // Sub-header dates
          Positioned(
            top: 0,
            left: leftWidth,
            child: Row(
              children: [
                _buildTimelineDate('03 Sept 2025', (DateTime(2025, 9, 3).difference(start).inDays * dayWidth)),
                _buildTimelineDate('26 Sept 2025', (DateTime(2025, 9, 26).difference(start).inDays * dayWidth)),
                _buildTimelineDate('20 Oct 2025', (DateTime(2025, 10, 20).difference(start).inDays * dayWidth)),
                _buildTimelineDate('13 Nov 2025', (DateTime(2025, 11, 13).difference(start).inDays * dayWidth)),
                _buildTimelineDate('07 Dec 2025', (DateTime(2025, 12, 7).difference(start).inDays * dayWidth)),
              ],
            ),
          ),
          // Vertical Today Line
          Positioned(
            left: todayOffset,
            top: 25,
            bottom: 0,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(color: AppTheme.errorRed, borderRadius: BorderRadius.circular(4)),
                  child: const Text('Today', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
                ),
                Expanded(child: Container(width: 1.5, color: AppTheme.errorRed.withAlpha(200))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineDate(String date, double offset) {
    return Container(
      width: 150, // Arbitrary spacing
      padding: EdgeInsets.only(left: offset > 150 ? 0 : offset), // Simplified offset
      child: Text(date, style: const TextStyle(color: AppTheme.textLight, fontSize: 10)),
    );
  }

  Widget _buildGanttRow(Phase phase, DateTime start, double dayWidth, double leftWidth) {
    final startOffset = phase.startDate.difference(start).inDays * dayWidth + leftWidth;
    final durationWidth = phase.endDate.difference(phase.startDate).inDays * dayWidth;
    
    // Status color
    Color color = AppTheme.textMedium;
    if (phase.status == 'Completed') color = AppTheme.accentEmerald;
    else if (phase.status == 'In Progress') color = AppTheme.primaryBlue;

    return Container(
      height: 80,
      width: 2000, // Large enough for horizontal scroll
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Stack(
        children: [
          // Phase info on left
          Positioned(
            left: 20,
            top: 0,
            bottom: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(phase.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text(
                  '${phase.startDate.day} ${_getMonth(phase.startDate)} - ${phase.endDate.day} ${_getMonth(phase.endDate)}',
                  style: const TextStyle(color: AppTheme.textLight, fontSize: 10),
                ),
              ],
            ),
          ),
          // Background track
          Positioned(
            left: leftWidth,
            top: 8,
            right: 0,
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: AppTheme.backgroundGray.withAlpha(50),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          // Progress bar
          Positioned(
            left: startOffset,
            top: 8,
            child: Container(
              width: durationWidth.clamp(40.0, 500.0), // Ensure visible
              height: 36,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  phase.status == 'Completed' ? 'Completed' : (phase.status == 'In Progress' ? 'In Progress' : ''),
                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
          // Stats below
          Positioned(
            left: startOffset,
            top: 48,
            child: Row(
              children: [
                if (phase.spent > 0) ...[
                  const Icon(Icons.trending_down, size: 10, color: AppTheme.errorRed),
                  Text(' ₹${phase.spent.toInt()}', style: const TextStyle(color: AppTheme.textMedium, fontSize: 9)),
                  const SizedBox(width: 8),
                ],
                if (phase.budget > phase.spent) ...[
                  const Icon(Icons.trending_up, size: 10, color: AppTheme.accentEmerald),
                  Text(' ₹${(phase.budget - phase.spent).toInt()}', style: const TextStyle(color: AppTheme.textMedium, fontSize: 9)),
                  const SizedBox(width: 8),
                ],
                const Icon(Icons.person_outline, size: 10, color: AppTheme.textLight),
                Text(' ${phase.contractor}', style: const TextStyle(color: AppTheme.textMedium, fontSize: 9)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGanttLegend() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 20,
        runSpacing: 8,
        children: [
          _buildLegendItem(AppTheme.accentEmerald, 'Completed'),
          _buildLegendItem(AppTheme.primaryBlue, 'In Progress'),
          _buildLegendItem(AppTheme.textMedium, 'Not Started'),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: AppTheme.textMedium, fontSize: 12)),
      ],
    );
  }

  String _getMonth(DateTime date) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sept', 'Oct', 'Nov', 'Dec'];
    return months[date.month - 1];
  }

}
