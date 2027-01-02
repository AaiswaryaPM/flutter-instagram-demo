import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/ig_palette.dart';
import '../widgets/feed_post_card.dart';

const String _samplePostMediaUrl =
    'https://images.unsplash.com/photo-1798483573838-139dfdb1f772?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _showComingSoon(BuildContext context, String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$label — Coming Soon')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: IgPalette.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // App Bar
              Container(
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Instagram',
                          style: TextStyle(
                            color: IgPalette.textPrimary,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: IgPalette.textPrimary,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkWell(
                          onTap: () => _showComingSoon(context, 'Notifications'),
                          borderRadius: BorderRadius.circular(20),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              const Icon(
                                Icons.favorite_border,
                                size: 28,
                                color: IgPalette.textPrimary,
                              ),
                              Positioned(
                                right: 0,
                                top: 1,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: IgPalette.igDanger,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 18),
                        InkWell(
                          onTap: () => _showComingSoon(context, 'Direct Messages'),
                          borderRadius: BorderRadius.circular(20),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              const Icon(
                                Icons.send_outlined,
                                size: 26,
                                color: IgPalette.textPrimary,
                              ),
                              Positioned(
                                right: -6,
                                top: -5,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                    vertical: 1,
                                  ),
                                  decoration: const BoxDecoration(
                                    color: IgPalette.igDanger,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Text(
                                    '2',
                                    style: TextStyle(
                                      color: IgPalette.background,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Story Section
              SizedBox(
                height: 102,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  itemCount: 8,
                  separatorBuilder: (_, _) => const SizedBox(width: 14),
                  itemBuilder: (context, index) {
                    final isOwnStory = index == 0;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: 74,
                              height: 74,
                              padding: EdgeInsets.all(isOwnStory ? 0 : 2.5),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: isOwnStory
                                    ? null
                                    : const LinearGradient(
                                        begin: Alignment.bottomLeft,
                                        end: Alignment.topRight,
                                        colors: IgPalette.storyGradient,
                                      ),
                                color: isOwnStory
                                    ? IgPalette.borderSubtle
                                    : null,
                              ),
                              child: Container(
                                padding: EdgeInsets.all(isOwnStory ? 0 : 2.5),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: IgPalette.background,
                                ),
                                child: Container(
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: IgPalette.borderSubtle,
                                  ),
                                  child: Icon(
                                    Icons.person,
                                    size: 40,
                                    color: IgPalette.background.withValues(
                                      alpha: 0.9,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (isOwnStory)
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    color: IgPalette.textSecondary,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: IgPalette.background,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    size: 14,
                                    color: IgPalette.background,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          isOwnStory ? 'Your story' : 'story',
                          style: const TextStyle(
                            fontSize: 12,
                            color: IgPalette.textSecondary,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              // 4 Scrollable Feed Posts
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                itemBuilder: (context, index) {
                  return FeedPostCard(
                    key: ValueKey('feed_post_$index'),
                    username: 'username',
                    location: 'Lorem ipsum dolor sit amet...',
                    imageUrl: _samplePostMediaUrl,
                    likesCountText: '333K',
                    commentsCountText: '77K',
                    sharesCountText: '44.4K',
                    likedByText: 'Lorem ipsum dolor sit amet, consectetur ',
                    caption: 'Sample feed post #${index + 1} using shared media.',
                    onMoreTap: () => _showComingSoon(context, 'Post options'),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}