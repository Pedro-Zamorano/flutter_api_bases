import 'package:demo_app_home/features/rick_morty_app/services/character_service.dart';
import 'package:demo_app_home/features/rick_morty_app/model/character_model.dart';
import 'package:flutter/material.dart';

class CharactersPage extends StatefulWidget {
  const CharactersPage({super.key});

  @override
  State<CharactersPage> createState() => _CharactersPageState();
}

class _CharactersPageState extends State<CharactersPage> {
  bool _loading = true;
  String? _error;
  List<Character> _characters = [];

  @override
  void initState() {
    super.initState();
    _loadCharacters();
  }

  Future<void> _loadCharacters() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    final result = await CharacterService().fetchCharacters();

    if (result.isRight()) {
      setState(() {
        _characters = result.right ?? [];
        _loading = false;
      });
    } else {
      setState(() {
        _error = result.left?.errorMessage ?? 'Unknown error';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Characters'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : (_error != null)
              ? Center(child: Text(_error!))
              : RefreshIndicator(
                  onRefresh: _loadCharacters,
                  child: ListView.separated(
                    itemCount: _characters.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final c = _characters[index];
                      final species = c.species?.toString().split('.').last ?? '';
                      final status = c.status?.toString().split('.').last ?? '';

                      return ListTile(
                        leading: c.image != null
                            ? Image.network(c.image!, width: 56, height: 56, fit: BoxFit.cover)
                            : const SizedBox(width: 56, height: 56),
                        title: Text(c.name ?? 'No name'),
                        subtitle: Text('$species · $status'),
                      );
                    },
                  ),
                ),
    );
  }
}
