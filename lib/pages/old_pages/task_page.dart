
import 'package:flutter/material.dart';

class TaskHomeScreen extends StatelessWidget {
  const TaskHomeScreen({super.key});

  static const Color primary = Color(0xFF635BFF);
  static const Color background = Color(0xFFF7F8FC);
  static const Color dark = Color(0xFF202338);
  static const Color muted = Color(0xFF9296A8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        // Élimine l'espace par défaut à gauche pour aligner parfaitement l'avatar
        titleSpacing: 16,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            // backgroundImage: const NetworkImage('https://unsplash.com'),
          ),
        ), // Espace entre l'avatar et la barre de recherche
        title: SizedBox(
          height: 40,
          child: SearchBar(
            hintText: 'Recherche',
            hintStyle: WidgetStateProperty.all(
              TextStyle(color: Colors.grey[600], fontSize: 15),
            ),
            backgroundColor: WidgetStateProperty.all(
              Theme.of(context).colorScheme.primaryContainer,
              // const Color(0xFFEDF3F8)
            ), // Fond bleuté/gris LinkedIn
            elevation: WidgetStateProperty.all(0),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  12.0,
                ), // Coins légèrement arrondis typiques de LinkedIn
              ),
            ),
            leading: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Icon(Icons.search, color: Colors.grey[700], size: 20),
            ),
            trailing: [
              IconButton(
                icon: Icon(
                  Icons.qr_code_scanner,
                  color: Colors.grey[700],
                  size: 20,
                ),
                onPressed: () {
                  // Action pour scanner un QR code
                },
              ),
            ],
            onTap: () {
              // Ouvrir l'historique ou la page complète de recherche
            },
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.chat_bubble_outline,
              color: Color(0xFF5E5E5E),
            ),
            onPressed: () {
              // Action de messagerie
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 110),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildHeader(),
                  // const SizedBox(height: 28),
                  // _buildSearchBar(),
                  const SizedBox(height: 25),
                  _buildProgress(),
                  const SizedBox(height: 28),
                  _buildCategories(),
                  const SizedBox(height: 30),
                  _buildTaskHeader(),
                  const SizedBox(height: 16),
                  _buildFilters(),
                  const SizedBox(height: 20),
                  _buildTaskList(),
                ]),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: primary,
        elevation: 5,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text(
          'Nouvelle tâche',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerFloat,
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LUNDI, 30 NOVEMBRE',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.4,
                  color: muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 9),
              const Text(
                'Bonjour, Mamadou 👋',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: dark,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Prêt à accomplir tes objectifs ?',
                style: TextStyle(
                  fontSize: 13,
                  color: muted,
                ),
              ),
            ],
          ),
        ),
        Stack(
          children: [
            Container(
              width: 49,
              height: 49,
              decoration: BoxDecoration(
                color: const Color(0xFFEAE8FF),
                borderRadius: BorderRadius.circular(17),
              ),
              child: const Center(
                child: Text(
                  'MF',
                  style: TextStyle(
                    color: primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 1,
              top: 1,
              child: Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                  color: const Color(0xFF27C991),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: background,
                    width: 2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // SEARCH
  Widget _buildSearchBar() {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDEEF3)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            color: muted,
            size: 23,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Rechercher une tâche...',
              style: TextStyle(
                color: muted,
                fontSize: 14,
              ),
            ),
          ),
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.tune_rounded,
              color: dark,
              size: 19,
            ),
          ),
        ],
      ),
    );
  }

  // PROGRESS
  Widget _buildProgress() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF7068FF),
            Color(0xFF554CE0),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(23),
        boxShadow: [
          BoxShadow(
            color: primary.withOpacity(0.20),
            blurRadius: 20,
            offset: const Offset(0, 9),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Ta progression aujourd'hui",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.17),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '30%',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '3',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 37,
                  fontWeight: FontWeight.w800,
                  height: 1,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 3, left: 5),
                child: Text(
                  '/ 10 tâches terminées',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 17),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: 0.3,
              minHeight: 8,
              backgroundColor: Color(0x557F78FF),
              valueColor: AlwaysStoppedAnimation<Color>(
                Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 13),
          const Row(
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                color: Color(0xFFFFD978),
                size: 16,
              ),
              SizedBox(width: 7),
              Text(
                'Continue comme ça, tu avances bien !',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // CATEGORIES
  Widget _buildCategories() {
    final categories = [
      _CategoryData(
        'Travail',
        '08 tâches',
        Icons.work_outline_rounded,
        const Color(0xFF6385F5),
        const Color(0xFFEDF1FF),
      ),
      _CategoryData(
        'Personnel',
        '05 tâches',
        Icons.person_outline_rounded,
        const Color(0xFFEC9B4C),
        const Color(0xFFFFF3E6),
      ),
      _CategoryData(
        'Projets',
        '04 tâches',
        Icons.rocket_launch_outlined,
        const Color(0xFFAD76E8),
        const Color(0xFFF5EDFF),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mes catégories',
          style: TextStyle(
            color: dark,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 112,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, __) =>
                const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = categories[index];

              return Container(
                width: 145,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFFEDEEF3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: item.bg,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(
                        item.icon,
                        color: item.color,
                        size: 19,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      item.name,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.count,
                      style: const TextStyle(
                        color: muted,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // TASK HEADER
  Widget _buildTaskHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mes tâches',
              style: TextStyle(
                color: dark,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Organise ta journée efficacement',
              style: TextStyle(
                color: muted,
                fontSize: 11,
              ),
            ),
          ],
        ),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(
              color: const Color(0xFFEDEEF3),
            ),
          ),
          child: const Icon(
            Icons.sort_rounded,
            color: dark,
            size: 21,
          ),
        ),
      ],
    );
  }

  // FILTERS
  Widget _buildFilters() {
    final filters = [
      ('Toutes', true),
      ('Aujourd’hui', false),
      ('À venir', false),
      ('Terminées', false),
    ];

    return SizedBox(
      height: 39,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: 9),
        itemBuilder: (context, index) {
          final selected = filters[index].$2;

          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              color: selected ? primary : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selected
                    ? primary
                    : const Color(0xFFEDEEF3),
              ),
            ),
            child: Text(
              filters[index].$1,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : muted,
              ),
            ),
          );
        },
      ),
    );
  }

  // TASK LIST
  Widget _buildTaskList() {
    final tasks = [
      _TaskData(
        'Finaliser le design UI',
        'Application mobile',
        '09:00',
        'Haute',
        const Color(0xFFEF7777),
        const Color(0xFFFFEEEE),
        Icons.palette_outlined,
        const Color(0xFF6385F5),
      ),
      _TaskData(
        'Réunion avec l’équipe',
        'Projet professionnel',
        '11:30',
        'Moyenne',
        const Color(0xFFE9A23B),
        const Color(0xFFFFF4E5),
        Icons.groups_outlined,
        const Color(0xFFAD76E8),
      ),
      _TaskData(
        'Lire 20 pages',
        'Développement personnel',
        '15:00',
        'Basse',
        const Color(0xFF35B98C),
        const Color(0xFFE8F8F1),
        Icons.menu_book_outlined,
        const Color(0xFFEC9B4C),
      ),
      _TaskData(
        'Préparer le rapport',
        'Travail',
        '17:00',
        'Haute',
        const Color(0xFFEF7777),
        const Color(0xFFFFEEEE),
        Icons.description_outlined,
        const Color(0xFF6385F5),
      ),
    ];

    return Column(
      children: tasks.map((task) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _TaskCard(task: task),
        );
      }).toList(),
    );
  }

  // BOTTOM NAVIGATION
  Widget _buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 15,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 10,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.grid_view_rounded,
                label: 'Accueil',
                active: true,
              ),
              _NavItem(
                icon: Icons.calendar_month_rounded,
                label: 'Calendrier',
              ),
              _NavItem(
                icon: Icons.folder_open_outlined,
                label: 'Projets',
              ),
              _NavItem(
                icon: Icons.person_outline_rounded,
                label: 'Profil',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// TASK CARD
class _TaskCard extends StatelessWidget {
  const _TaskCard({required this.task});

  final _TaskData task;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFEDEEF3),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: task.iconColor.withOpacity(0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              task.icon,
              color: task.iconColor,
              size: 21,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF202338),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  task.category,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF9296A8),
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 9),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      size: 13,
                      color: Color(0xFF9296A8),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      task.time,
                      style: const TextStyle(
                        color: Color(0xFF9296A8),
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: task.priorityBg,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        task.priority,
                        style: TextStyle(
                          color: task.priorityColor,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Column(
            children: [
              const Icon(
                Icons.more_horiz_rounded,
                color: Color(0xFF9296A8),
                size: 22,
              ),
              const SizedBox(height: 15),
              Container(
                width: 21,
                height: 21,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFFD5D8E2),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// NAV ITEM
class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 22,
          color: active
              ? const Color(0xFF635BFF)
              : const Color(0xFF9296A8),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: active
                ? const Color(0xFF635BFF)
                : const Color(0xFF9296A8),
          ),
        ),
      ],
    );
  }
}

// DATA MODELS
class _CategoryData {
  final String name;
  final String count;
  final IconData icon;
  final Color color;
  final Color bg;

  const _CategoryData(
    this.name,
    this.count,
    this.icon,
    this.color,
    this.bg,
  );
}

class _TaskData {
  final String title;
  final String category;
  final String time;
  final String priority;
  final Color priorityColor;
  final Color priorityBg;
  final IconData icon;
  final Color iconColor;

  const _TaskData(
    this.title,
    this.category,
    this.time,
    this.priority,
    this.priorityColor,
    this.priorityBg,
    this.icon,
    this.iconColor,
  );
}
