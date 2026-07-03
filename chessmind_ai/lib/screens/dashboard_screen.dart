import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(context),
              
              const SizedBox(height: 24),
              
              // Quick Stats
              _buildQuickStats(),
              
              const SizedBox(height: 24),
              
              // Weakness Radar
              _buildWeaknessSection(),
              
              const SizedBox(height: 24),
              
              // Training Plan
              _buildTrainingPlan(),
              
              const SizedBox(height: 24),
              
              // Recent Activity
              _buildRecentActivity(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }
  
  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back,',
              style: TextStyle(
                fontSize: 16,
                color: ChessMindTheme.darkTextSecondary,
              ),
            ),
            const Text(
              'Alex Chen',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: ChessMindTheme.darkText,
              ),
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () {},
            ),
            CircleAvatar(
              backgroundColor: ChessMindTheme.primaryColor,
              radius: 20,
              child: const Text(
                'AC',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildQuickStats() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your Progress',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            StatCardWidget(
              title: 'Current Rating',
              value: '1450',
              icon: Icons.sports_esports,
              trend: '+50 this month',
              trendPositive: true,
            ),
            StatCardWidget(
              title: 'Puzzles Solved',
              value: '342',
              icon: Icons.puzzle,
              trend: '+28 this week',
              trendPositive: true,
            ),
            StatCardWidget(
              title: 'Win Rate',
              value: '64%',
              icon: Icons.emoji_events,
              trend: '+3% this month',
              trendPositive: true,
            ),
            StatCardWidget(
              title: 'Training Hours',
              value: '47h',
              icon: Icons.schedule,
              trend: '12h this week',
              trendPositive: true,
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildWeaknessSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Skill Analysis',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () => context.go('/analysis'),
                  child: const Text('View Details'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Center(
              child: WeaknessRadarChart(
                weaknesses: {
                  'Tactics': 0.7,
                  'Strategy': 0.5,
                  'Endgame': 0.4,
                  'Openings': 0.6,
                  'Calculation': 0.55,
                  'Vision': 0.65,
                },
                size: 250,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildWeaknessChip('Endgame', 0.4, ChessMindTheme.criticalWeakness),
                _buildWeaknessChip('Strategy', 0.5, ChessMindTheme.moderateWeakness),
                _buildWeaknessChip('Calculation', 0.55, ChessMindTheme.moderateWeakness),
                _buildWeaknessChip('Openings', 0.6, ChessMindTheme.minorWeakness),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildWeaknessChip(String label, double score, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '$label (${(score * 100).toInt()}%)',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildTrainingPlan() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Today\'s Training',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () => context.go('/training'),
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTrainingItem(
              'Tactical Patterns',
              'Bishop sacrifices in open positions',
              15,
              Icons.flash_on,
              ChessMindTheme.accentColor,
            ),
            const Divider(),
            _buildTrainingItem(
              'Endgame Practice',
              'King and pawn endings',
              20,
              Icons.hourglass_bottom,
              ChessMindTheme.primaryColor,
            ),
            const Divider(),
            _buildTrainingItem(
              'Game Review',
              'Analyze your last game',
              30,
              Icons.analytics,
              ChessMindTheme.secondaryColor,
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildTrainingItem(
    String title,
    String description,
    int minutes,
    IconData icon,
    Color color,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: color),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(description),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.access_time, size: 16, color: ChessMindTheme.darkTextSecondary),
          const SizedBox(width: 4),
          Text(
            '${minutes} min',
            style: TextStyle(
              fontSize: 12,
              color: ChessMindTheme.darkTextSecondary,
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right, color: ChessMindTheme.darkTextSecondary),
        ],
      ),
      onTap: () {},
    );
  }
  
  Widget _buildRecentActivity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Games',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 5,
          itemBuilder: (context, index) {
            return _buildGameItem(index);
          },
        ),
      ],
    );
  }
  
  Widget _buildGameItem(int index) {
    final results = ['W', 'L', 'W', 'W', 'D'];
    final colors = [
      ChessMindTheme.successColor,
      ChessMindTheme.errorColor,
      ChessMindTheme.successColor,
      ChessMindTheme.successColor,
      Colors.grey,
    ];
    final opponents = ['Player123', 'GrandmasterX', 'ChessKing', 'QueenGambit', 'KnightRider'];
    final ratings = [1420, 1580, 1390, 1445, 1450];
    
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors[index],
          radius: 20,
          child: Text(
            results[index],
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        title: Text(opponents[index]),
        subtitle: Text('${ratings[index]} • Rapid'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.go('/game/${index}'),
      ),
    );
  }
  
  Widget _buildBottomNav(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      onDestinationSelected: (index) {
        switch (index) {
          case 1:
            context.go('/train');
            break;
          case 2:
            context.go('/analyze');
            break;
          case 3:
            context.go('/profile');
            break;
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.dashboard_outlined),
          label: 'Dashboard',
          selectedIcon: Icon(Icons.dashboard),
        ),
        NavigationDestination(
          icon: Icon(Icons.school_outlined),
          label: 'Train',
          selectedIcon: Icon(Icons.school),
        ),
        NavigationDestination(
          icon: Icon(Icons.analytics_outlined),
          label: 'Analyze',
          selectedIcon: Icon(Icons.analytics),
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
          selectedIcon: Icon(Icons.person),
        ),
      ],
    );
  }
}

// Import widgets
import '../widgets/stats_widgets.dart';
