import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import '../../../core/models/profile_model.dart';
import '../providers/matching_provider.dart';
import '../widgets/profile_card.dart';

class SwipeScreen extends StatefulWidget {
  const SwipeScreen({super.key});

  @override
  State<SwipeScreen> createState() => _SwipeScreenState();
}

class _SwipeScreenState extends State<SwipeScreen> {
  final CardSwiperController _controller = CardSwiperController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<MatchingProvider>();
      if (provider.discoverProfiles.isEmpty) {
        provider.loadDiscoverProfiles();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool _onSwipe(
    int previousIndex,
    int? currentIndex,
    CardSwiperDirection direction,
  ) {
    final matchingProvider = context.read<MatchingProvider>();
    final profiles = matchingProvider.discoverProfiles;

    if (previousIndex < profiles.length) {
      final profile = profiles[previousIndex];
      final isLike = direction == CardSwiperDirection.right;
      matchingProvider.swipeProfile(profile, isLike);
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
      ),
      body: SafeArea(
        child: Consumer<MatchingProvider>(
          builder: (context, matchingProvider, child) {
            if (matchingProvider.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (matchingProvider.error != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Error: ${matchingProvider.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => matchingProvider.loadDiscoverProfiles(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            final profiles = matchingProvider.discoverProfiles;

            if (profiles.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.people_outline,
                      size: 80,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No more profiles',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text('Check back later for more matches'),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () => matchingProvider.loadDiscoverProfiles(),
                      child: const Text('Refresh'),
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: CardSwiper(
                      controller: _controller,
                      cardsCount: profiles.length,
                      onSwipe: _onSwipe,
                      cardBuilder: (
                        context,
                        index,
                        horizontalThresholdPercentage,
                        verticalThresholdPercentage,
                      ) {
                        return ProfileCard(profile: profiles[index]);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Dislike Button
                      FloatingActionButton(
                        heroTag: 'dislike',
                        onPressed: () => _controller.swipe(CardSwiperDirection.left),
                        backgroundColor: Colors.white,
                        child: const Icon(
                          Icons.close,
                          color: Colors.red,
                          size: 32,
                        ),
                      ),
                      // Like Button
                      FloatingActionButton(
                        heroTag: 'like',
                        onPressed: () => _controller.swipe(CardSwiperDirection.right),
                        backgroundColor: const Color(0xFFE94057),
                        child: const Icon(
                          Icons.favorite,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
