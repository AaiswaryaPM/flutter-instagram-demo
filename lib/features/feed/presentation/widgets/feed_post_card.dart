import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/ig_palette.dart';

class FeedPostCard extends StatefulWidget {
  const FeedPostCard({
    super.key,
    required this.username,
    required this.location,
    required this.imageUrl,
    required this.likesCountText,
    required this.commentsCountText,
    required this.sharesCountText,
    required this.likedByText,
    required this.caption,
    this.onMoreTap,
  });

  final String username;
  final String location;
  final String imageUrl;
  final String likesCountText;
  final String commentsCountText;
  final String sharesCountText;
  final String likedByText;
  final String caption;
  final VoidCallback? onMoreTap;

  @override
  State<FeedPostCard> createState() => _FeedPostCardState();
}

class _FeedPostCardState extends State<FeedPostCard> {
  bool _isLiked = false;
  bool _isSaved = false;
  bool _showHeartOverlay = false;

  Future<void> _onDoubleTapLike() async {
    setState(() {
      _isLiked = true;
      _showHeartOverlay = true;
    });
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!mounted) return;
    setState(() => _showHeartOverlay = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: IgPalette.borderSubtle,
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 22,
                      color: IgPalette.background,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.username,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: IgPalette.textPrimary,
                        ),
                      ),
                      Text(
                        widget.location,
                        style: const TextStyle(
                          fontSize: 12,
                          color: IgPalette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              IconButton(
                onPressed: widget.onMoreTap,
                icon: const Icon(
                  Icons.more_horiz,
                  color: IgPalette.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onDoubleTap: _onDoubleTapLike,
          child: SizedBox(
            width: double.infinity,
            height: 360,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: Image.network(
                    widget.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                            colors: IgPalette.storyGradient,
                          ),
                        ),
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                            colors: IgPalette.storyGradient,
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.broken_image_outlined,
                            size: 36,
                            color: IgPalette.background,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                AnimatedOpacity(
                  opacity: _showHeartOverlay ? 1 : 0,
                  duration: const Duration(milliseconds: 180),
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.white,
                    size: 84,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () => setState(() => _isLiked = !_isLiked),
                        child: Icon(
                          _isLiked ? Icons.favorite : Icons.favorite_border,
                          size: 26,
                          color: _isLiked
                              ? IgPalette.igDanger
                              : IgPalette.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        widget.likesCountText,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: IgPalette.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Icon(
                        Icons.chat_bubble_outline,
                        size: 24,
                        color: IgPalette.textPrimary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        widget.commentsCountText,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: IgPalette.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Icon(
                        Icons.send_outlined,
                        size: 24,
                        color: IgPalette.textPrimary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        widget.sharesCountText,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: IgPalette.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () => setState(() => _isSaved = !_isSaved),
                    child: Icon(
                      _isSaved ? Icons.bookmark : Icons.bookmark_border,
                      size: 26,
                      color: IgPalette.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 52,
                    height: 22,
                    child: Stack(
                      children: [
                        for (int i = 0; i < 3; i++)
                          Positioned(
                            left: i * 14.0,
                            child: Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: IgPalette.border,
                                border: Border.all(
                                  color: IgPalette.background,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: const TextStyle(
                          fontSize: 13,
                          color: IgPalette.textSecondary,
                        ),
                        children: [
                          const TextSpan(text: 'Liked by '),
                          TextSpan(
                            text: widget.likedByText,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const TextSpan(
                            text: '...',
                            style: TextStyle(color: IgPalette.textMuted),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      fontSize: 13,
                      color: IgPalette.textPrimary,
                    ),
                    children: [
                      TextSpan(
                        text: '${widget.username} ',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(text: widget.caption),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }
}