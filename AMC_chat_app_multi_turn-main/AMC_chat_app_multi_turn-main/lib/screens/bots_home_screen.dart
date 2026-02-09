import 'package:flutter/material.dart';

import '../models/bot_profile.dart';
import '../services/gemini_service.dart';
import 'chat_screen.dart';

class BotsHomeScreen extends StatelessWidget {
  const BotsHomeScreen({super.key});

  static const List<BotProfile> bots = [
    BotProfile(
      id: 'kpop',
      name: 'K-Pop AI',
      description: 'K-pop songs, idols, comebacks, and recommendations.',
      icon: Icons.music_note,
      color: Color(0xFFE7D8E8),
      systemPrompt: GeminiService.kpopPrompt,
    ),
    BotProfile(
      id: 'anime',
      name: 'Anime AI',
      description: 'Anime recommendations, watch order, and spoiler-aware help.',
      icon: Icons.movie,
      color: Color(0xFFD7DFEA),
      systemPrompt: GeminiService.animePrompt,
    ),
    BotProfile(
      id: 'disney',
      name: 'Disney AI',
      description: 'Disney & Pixar movies, characters, trivia, and suggestions.',
      icon: Icons.park,
      color: Color(0xFFD6E7E0),
      systemPrompt: GeminiService.disneyPrompt,
    ),
    BotProfile(
      id: 'games',
      name: 'Games AI',
      description: 'Game recommendations, tips, and quick strategies.',
      icon: Icons.videogame_asset,
      color: Color(0xFFE5DDC8),
      systemPrompt: GeminiService.gamesPrompt,
    ),
    BotProfile(
      id: 'marvel',
      name: 'Marvel AI',
      description: 'MCU watch order, characters, and spoiler-aware explanations.',
      icon: Icons.shield,
      color: Color(0xFFD1E6E8),
      systemPrompt: GeminiService.marvelPrompt,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F7),
      appBar: AppBar(
        title: const Text('Chat bot Universe'),
        centerTitle: true,
        backgroundColor: const Color(0xFFF3F4F7),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final crossAxisCount = width >= 900
                ? 3
                : width >= 560
                    ? 2
                    : 1;

            return GridView.builder(
              itemCount: bots.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: crossAxisCount == 1 ? 2.8 : 2.4,
              ),
              itemBuilder: (context, index) {
                final bot = bots[index];
                return _BotCard(
                  bot: bot,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(bot: bot),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _BotCard extends StatelessWidget {
  final BotProfile bot;
  final VoidCallback onTap;

  const _BotCard({
    required this.bot,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            color: bot.color,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white.withValues(alpha: 0.75),
                  child: Icon(bot.icon, color: Colors.black87),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              bot.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right,
                            color: Colors.black54,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        bot.description,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                          height: 1.25,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
