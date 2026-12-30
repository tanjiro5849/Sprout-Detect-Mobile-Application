import 'package:flutter/material.dart';

import 'login_screen.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  static const Color green = Color(0xFF205D46);
  static const Color background = Color(0xFFF8F7F2);
  static const Color lightGreen = Color(0xFFEEF3EC);
  static const Color ink = Color(0xFF202B25);

  int selectedIndex = 0;
  String searchQuery = '';
  bool weekendOnly = false;
  bool isSaved = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool get _jobMatches {
    final query = searchQuery.trim().toLowerCase();
    final matchesText =
        query.isEmpty ||
        'weekend barista frankie coffee mission district'.contains(query);
    // The sample job is a weekend role, so it stays visible with this filter on.
    const jobIsWeekend = true;
    return matchesText && (!weekendOnly || jobIsWeekend);
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _dashboardPage(),
      _searchPage(),
      _myJobsPage(),
      _profilePage(),
    ];

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) => setState(() => selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: green,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            activeIcon: Icon(Icons.bookmark),
            label: 'My Jobs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _dashboardPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(),
          const SizedBox(height: 12),
          const Text(
            "Let's grow, Alex.",
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
              color: ink,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Find your next fit. Keep every step in view.',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _statCard('24', 'Local jobs'),
              const SizedBox(width: 9),
              _statCard('2', 'Applications'),
              const SizedBox(width: 9),
              _statCard(isSaved ? '3' : '2', 'Saved jobs'),
            ],
          ),
          const SizedBox(height: 16),
          _searchBar(),
          const SizedBox(height: 19),
          _sectionHeading('Picked for you', 'See all jobs', () {
            setState(() => selectedIndex = 1);
          }),
          const SizedBox(height: 7),
          if (_jobMatches)
            _jobCard()
          else
            _emptyJobsMessage('No jobs match “$searchQuery”.'),
          const SizedBox(height: 18),
          _sectionHeading('Your applications', 'Track all', () {
            setState(() => selectedIndex = 2);
          }),
          const SizedBox(height: 7),
          _applicationsCard(),
          const SizedBox(height: 9),
          Center(
            child: TextButton(
              onPressed: _openEmployerLogin,
              child: const Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Hiring a team? ',
                      style: TextStyle(color: Colors.black54, fontSize: 12),
                    ),
                    TextSpan(
                      text: 'Employer login  →',
                      style: TextStyle(
                        color: green,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Image.asset(
          'assets/images/sprout_logo.png',
          width: 108,
          height: 48,
          fit: BoxFit.contain,
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color: lightGreen,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'Job seeker',
            style: TextStyle(
              color: green,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Material(
          color: Colors.white,
          shape: const CircleBorder(),
          child: IconButton(
            tooltip: 'Notifications',
            onPressed: _showNotifications,
            icon: const Icon(Icons.notifications_none, color: green),
          ),
        ),
      ],
    );
  }

  Widget _statCard(String number, String title) {
    return Expanded(
      child: Container(
        constraints: const BoxConstraints(minHeight: 78),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: lightGreen,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              number,
              style: const TextStyle(
                fontSize: 23,
                height: 1.1,
                fontWeight: FontWeight.bold,
                color: green,
              ),
            ),
            const SizedBox(height: 5),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                title,
                style: const TextStyle(fontSize: 10, color: green),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _searchBar() {
    return Container(
      height: 50,
      padding: const EdgeInsets.only(left: 14, right: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE5E5DE)),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: green, size: 21),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => searchQuery = value),
              textInputAction: TextInputAction.search,
              decoration: const InputDecoration(
                hintText: 'Job title, company or keyword',
                hintStyle: TextStyle(fontSize: 12, color: Colors.black45),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Filters',
            onPressed: _showFilters,
            icon: const Icon(Icons.tune, color: green, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(String title, String action, VoidCallback onTap) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: ink,
            ),
          ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
          child: Text(
            action,
            style: const TextStyle(fontSize: 12, color: green),
          ),
        ),
      ],
    );
  }

  Widget _jobCard() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5E5DE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 142,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/images/cafe_image.png', fit: BoxFit.cover),
                Positioned(
                  left: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.bolt, color: green, size: 15),
                        SizedBox(width: 3),
                        Text(
                          'Apply in 2 minutes',
                          style: TextStyle(
                            color: green,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 11, 15, 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Weekend barista',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: ink,
                        ),
                      ),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: isSaved ? 'Remove saved job' : 'Save job',
                      onPressed: () => setState(() => isSaved = !isSaved),
                      icon: Icon(
                        isSaved ? Icons.bookmark : Icons.bookmark_border,
                        color: green,
                      ),
                    ),
                  ],
                ),
                const Text(
                  'Frankie Coffee  ·  Mission District',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'NPR 20–24',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: green,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'per hour + tips  ·  Sat–Sun',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: _confirmApplication,
                      icon: const Icon(Icons.arrow_forward, size: 16),
                      label: const Text(
                        'Apply now',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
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
    );
  }

  Widget _applicationsCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE5E5DE)),
      ),
      child: Column(
        children: [
          _applicationItem(
            icon: Icons.work_outline,
            title: 'Weekend barista',
            company: 'Frankie Coffee',
            subtitle: 'Sent today',
            status: 'Applied',
            onTap: () => _showApplicationDetails(
              'Weekend barista',
              'Frankie Coffee',
              'Applied',
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE5E5DE)),
          _applicationItem(
            icon: Icons.calendar_month_outlined,
            title: 'Front desk host',
            company: 'Form Studio',
            subtitle: 'Nov 9, 10:00 am',
            status: 'Interview',
            onTap: () => _showApplicationDetails(
              'Front desk host',
              'Form Studio',
              'Interview',
            ),
          ),
        ],
      ),
    );
  }

  Widget _applicationItem({
    required IconData icon,
    required String title,
    required String company,
    required String subtitle,
    required String status,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: lightGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: green, size: 20),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: ink,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '$company  ·  $subtitle',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 7),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
              decoration: BoxDecoration(
                color: lightGreen,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                status,
                style: const TextStyle(
                  fontSize: 10,
                  color: green,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _searchPage() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
      children: [
        const Text(
          'Find work that fits',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: ink,
          ),
        ),
        const SizedBox(height: 16),
        _searchBar(),
        const SizedBox(height: 20),
        Text(
          _jobMatches ? 'Recommended jobs' : 'Search results',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: ink,
          ),
        ),
        const SizedBox(height: 8),
        if (_jobMatches)
          _jobCard()
        else
          _emptyJobsMessage('No jobs match “$searchQuery”.'),
      ],
    );
  }

  Widget _myJobsPage() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
      children: [
        const Text(
          'My jobs',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: ink,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Saved jobs and application updates',
          style: TextStyle(color: Colors.black54, fontSize: 13),
        ),
        const SizedBox(height: 20),
        if (isSaved)
          _jobCard()
        else
          _emptyJobsMessage('Jobs you save will show up here.'),
        const SizedBox(height: 22),
        const Text(
          'Applications',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: ink,
          ),
        ),
        const SizedBox(height: 8),
        _applicationsCard(),
      ],
    );
  }

  Widget _profilePage() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
      children: [
        const Text(
          'Profile',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: ink,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE5E5DE)),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: lightGreen,
                child: Icon(Icons.person_outline, color: green, size: 27),
              ),
              SizedBox(width: 13),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Alex Morgan',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: ink,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Job seeker',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _profileOption(
          Icons.notifications_none,
          'Notifications',
          _showNotifications,
        ),
        _profileOption(
          Icons.business_outlined,
          'Employer login',
          _openEmployerLogin,
        ),
      ],
    );
  }

  Widget _profileOption(IconData icon, String title, VoidCallback onTap) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFE5E5DE)),
      ),
      child: ListTile(
        leading: Icon(icon, color: green),
        title: Text(title, style: const TextStyle(color: ink, fontSize: 14)),
        trailing: const Icon(Icons.chevron_right, color: green),
        onTap: onTap,
      ),
    );
  }

  Widget _emptyJobsMessage(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E5DE)),
      ),
      child: Text(
        message,
        style: const TextStyle(color: Colors.black54, fontSize: 13),
      ),
    );
  }

  void _showNotifications() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Notifications'),
        content: const Text(
          'You’re all caught up. New job and application updates will appear here.',
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it', style: TextStyle(color: green)),
          ),
        ],
      ),
    );
  }

  void _showFilters() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, updateSheet) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Job filters',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: ink,
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Weekend jobs',
                    style: TextStyle(color: ink),
                  ),
                  subtitle: const Text('Show roles with weekend shifts'),
                  value: weekendOnly,
                  activeThumbColor: green,
                  onChanged: (value) {
                    updateSheet(() => weekendOnly = value);
                    setState(() {});
                  },
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: green,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Show jobs'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _confirmApplication() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Apply for Weekend barista?'),
        content: const Text(
          'Your profile will be shared with Frankie Coffee. You can track your application in My Jobs.',
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: green)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(this.context).showSnackBar(
                const SnackBar(
                  content: Text('Application sent to Frankie Coffee.'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _showApplicationDetails(String title, String company, String status) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text('$company\nStatus: $status'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close', style: TextStyle(color: green)),
          ),
        ],
      ),
    );
  }

  void _openEmployerLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(role: 'Employer'),
      ),
    );
  }
}
