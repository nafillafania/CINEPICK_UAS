
import 'package:flutter/material.dart';

import '../models/actor.dart';
import '../services/actor_service.dart';
import 'actor_detail_page.dart';

class ActorsPage extends StatefulWidget {
  const ActorsPage({super.key});

  @override
  State<ActorsPage> createState() => _ActorsPageState();
}

class _ActorsPageState extends State<ActorsPage> {
  final ActorService _actorService = ActorService();

  late Future<List<Actor>> _actorsFuture;

  @override
  void initState() {
    super.initState();
    _actorsFuture = _actorService.getPopularActors();
  }

  void _retryLoad() {
    setState(() {
      _actorsFuture = _actorService.getPopularActors();
    });
  }

  void _openActorDetail(Actor actor) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ActorDetailPage(
          actorId: actor.id,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0D17),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0D17),
        foregroundColor: Colors.white,
        title: const Text(
          'Popular Actors',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder<List<Actor>>(
        future: _actorsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF8957F5),
              ),
            );
          }

          if (snapshot.hasError) {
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
                    'Gagal memuat data aktor.',
                    style: TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _retryLoad,
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          final actors = snapshot.data ?? [];

          if (actors.isEmpty) {
            return const Center(
              child: Text(
                'Data aktor tidak ditemukan.',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: actors.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 18,
              childAspectRatio: 0.68,
            ),
            itemBuilder: (context, index) {
              final actor = actors[index];

              return InkWell(
                onTap: () => _openActorDetail(actor),
                borderRadius: BorderRadius.circular(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: SizedBox(
                          width: double.infinity,
                          child: actor.profileUrl != null
                              ? Image.network(
                                  actor.profileUrl!,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (context, error, stackTrace) {
                                    return _imagePlaceholder();
                                  },
                                )
                              : _imagePlaceholder(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      actor.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      actor.knownForDepartment ?? 'Actor',
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: const Color(0xFF252538),
      child: const Center(
        child: Icon(
          Icons.person,
          color: Colors.white54,
          size: 55,
        ),
      ),
    );
  }
}
