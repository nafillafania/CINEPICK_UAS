
import 'package:flutter/material.dart';

import '../models/actor_detail.dart';
import '../models/movie_credit.dart';
import '../services/actor_service.dart';

class ActorDetailPage extends StatefulWidget {
  final int actorId;

  const ActorDetailPage({
    super.key,
    required this.actorId,
  });

  @override
  State<ActorDetailPage> createState() => _ActorDetailPageState();
}

class _ActorDetailPageState extends State<ActorDetailPage> {
  final ActorService _actorService = ActorService();

  late Future<ActorDetail> _detailFuture;
  late Future<List<MovieCredit>> _creditsFuture;

  static const Color background = Color(0xFF0B0D17);
  static const Color purple = Color(0xFF8957F5);
  static const Color cardColor = Color(0xFF201D2B);

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _detailFuture = _actorService.getActorDetail(widget.actorId);
    _creditsFuture = _actorService.getActorCredits(widget.actorId);
  }

  void _retryLoad() {
    setState(() {
      _loadData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: Colors.white,
        title: const Text(
          'Actor Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder<ActorDetail>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: purple),
            );
          }

          if (snapshot.hasError) {
            return _errorView();
          }

          final actor = snapshot.data;

          if (actor == null) {
            return _errorView();
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfile(actor),
                const SizedBox(height: 24),
                _buildBiography(actor),
                const SizedBox(height: 28),
                _buildCredits(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfile(ActorDetail actor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: SizedBox(
            width: 190,
            height: 240,
            child: actor.profileUrl != null
                ? Image.network(
                    actor.profileUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _placeholder(),
                  )
                : _placeholder(),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          actor.name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          actor.knownForDepartment ?? 'Actor',
          style: const TextStyle(
            color: purple,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 8,
          children: [
            if (actor.birthday != null)
              _infoChip(Icons.cake_outlined, actor.birthday!),
            if (actor.placeOfBirth != null)
              _infoChip(
                Icons.location_on_outlined,
                actor.placeOfBirth!,
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildBiography(ActorDetail actor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Biography',
          style: TextStyle(
            color: Colors.white,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          actor.biography?.isNotEmpty == true
              ? actor.biography!
              : 'Biography is not available.',
          style: const TextStyle(
            color: Colors.white70,
            height: 1.6,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildCredits() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Known For',
          style: TextStyle(
            color: Colors.white,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 14),
        FutureBuilder<List<MovieCredit>>(
          future: _creditsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(color: purple),
                ),
              );
            }

            if (snapshot.hasError) {
              return const Text(
                'Failed to load filmography.',
                style: TextStyle(color: Colors.white70),
              );
            }

            final credits = snapshot.data ?? [];

            if (credits.isEmpty) {
              return const Text(
                'No filmography available.',
                style: TextStyle(color: Colors.white70),
              );
            }

            return SizedBox(
              height: 265,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: credits.length > 15 ? 15 : credits.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final movie = credits[index];

                  return SizedBox(
                    width: 135,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: SizedBox(
                            width: 135,
                            height: 190,
                            child: Image.network(
                              movie.posterUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _placeholder(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          movie.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Colors.amber,
                              size: 15,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              movie.rating.toStringAsFixed(1),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: purple, size: 16),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: cardColor,
      child: const Center(
        child: Icon(
          Icons.person,
          color: Colors.white54,
          size: 55,
        ),
      ),
    );
  }

  Widget _errorView() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline,
            color: Colors.redAccent,
            size: 45,
          ),
          const SizedBox(height: 12),
          const Text(
            'Failed to load actor details.',
            style: TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _retryLoad,
            child: const Text('Try Again'),
          ),
        ],
      ),
    );
  }
}
