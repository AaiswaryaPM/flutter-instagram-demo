import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/ig_palette.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/bloc/auth_state.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _showLogoutSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: IgPalette.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: IgPalette.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.logout, color: IgPalette.igDanger),
                  title: const Text(
                    'Log out',
                    style: TextStyle(
                      color: IgPalette.igDanger,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    context.read<AuthBloc>().add(const LogoutRequested());
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showComingSoon(BuildContext context, String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$label — Coming Soon')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final user = state.user;
        final username = (user?.username.isNotEmpty ?? false)
            ? user!.username
            : 'emilys';
        final displayName = user?.fullName ?? username;
        final avatarUrl = user?.image;

        return DefaultTabController(
          length: 2,
          child: Scaffold(
            backgroundColor: IgPalette.background,
            appBar: AppBar(
              backgroundColor: IgPalette.background,
              elevation: 0,
              scrolledUnderElevation: 0,
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.lock_outline,
                    size: 16,
                    color: IgPalette.textPrimary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    username,
                    style: const TextStyle(
                      color: IgPalette.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 20,
                    color: IgPalette.textPrimary,
                  ),
                ],
              ),
              actions: [
                IconButton(
                  tooltip: 'Create',
                  icon: const Icon(
                    Icons.add_box_outlined,
                    color: IgPalette.textPrimary,
                    size: 26,
                  ),
                  onPressed: () => _showComingSoon(context, 'Create post'),
                ),
                IconButton(
                  tooltip: 'Menu & Log out',
                  icon: const Icon(
                    Icons.menu,
                    color: IgPalette.textPrimary,
                    size: 27,
                  ),
                  onPressed: () => _showLogoutSheet(context),
                ),
              ],
            ),
            body: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2.5),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  begin: Alignment.bottomLeft,
                                  end: Alignment.topRight,
                                  colors: IgPalette.storyGradient,
                                ),
                              ),
                              child: Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: IgPalette.background,
                                ),
                                child: CircleAvatar(
                                  radius: 39,
                                  backgroundColor: IgPalette.pillFill,
                                  backgroundImage:
                                      (avatarUrl != null && avatarUrl.isNotEmpty)
                                          ? NetworkImage(avatarUrl)
                                          : null,
                                  child: (avatarUrl == null || avatarUrl.isEmpty)
                                      ? const Icon(
                                          Icons.person,
                                          size: 40,
                                          color: IgPalette.textMuted,
                                        )
                                      : null,
                                ),
                              ),
                            ),
                            const Expanded(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  _ProfileStat(label: 'posts', value: '0'),
                                  _ProfileStat(
                                    label: 'followers',
                                    value: '1,420',
                                  ),
                                  _ProfileStat(label: 'following', value: '318'),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          displayName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13.5,
                            color: IgPalette.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Flutter • Clean Architecture • BLoC\nDummyJSON Auth Demo',
                          style: TextStyle(
                            fontSize: 13,
                            color: IgPalette.textSecondary,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: _ActionPill(
                                label: 'Edit profile',
                                onTap: () =>
                                    _showComingSoon(context, 'Edit profile'),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: _ActionPill(
                                label: 'Share profile',
                                onTap: () =>
                                    _showComingSoon(context, 'Share profile'),
                              ),
                            ),
                            const SizedBox(width: 6),
                            SizedBox(
                              height: 32,
                              width: 34,
                              child: FilledButton(
                                onPressed: () =>
                                    _showComingSoon(context, 'Discover people'),
                                style: FilledButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  backgroundColor: IgPalette.pillFill,
                                  foregroundColor: IgPalette.textPrimary,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Icon(
                                  Icons.person_add_outlined,
                                  size: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          height: 86,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              _HighlightTile(
                                label: 'New',
                                icon: Icons.add,
                                onTap: () =>
                                    _showComingSoon(context, 'New highlight'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _TabBarDelegate(
                    const TabBar(
                      indicatorColor: IgPalette.textPrimary,
                      indicatorWeight: 1.2,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: IgPalette.textPrimary,
                      unselectedLabelColor: IgPalette.textSubtle,
                      tabs: [
                        Tab(icon: Icon(Icons.grid_on_outlined, size: 24)),
                        Tab(
                          icon: Icon(Icons.assignment_ind_outlined, size: 24),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              body: TabBarView(
                children: [
                  const _EmptyProfileTab(
                    icon: Icons.camera_alt_outlined,
                    title: 'No posts yet',
                    subtitle:
                        'Share your first photo or reel and it will appear here.',
                  ),
                  const _EmptyProfileTab(
                    icon: Icons.person_pin_outlined,
                    title: 'No photos or videos',
                    subtitle: 'When people tag you, they will show up here.',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _EmptyProfileTab extends StatelessWidget {
  const _EmptyProfileTab({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: IgPalette.textPrimary, width: 1.5),
              ),
              child: Icon(
                icon,
                size: 30,
                color: IgPalette.textPrimary,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: IgPalette.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                color: IgPalette.textMuted,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: IgPalette.textPrimary,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            color: IgPalette.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _ActionPill extends StatelessWidget {
  const _ActionPill({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: IgPalette.pillFill,
          foregroundColor: IgPalette.textPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _HighlightTile extends StatelessWidget {
  const _HighlightTile({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: IgPalette.background,
                border: Border.all(color: IgPalette.border),
              ),
              child: Icon(
                icon,
                color: IgPalette.textPrimary,
                size: 26,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11.5,
                color: IgPalette.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  const _TabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(color: IgPalette.background, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) => false;
}
