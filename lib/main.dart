import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

void main() {
  runApp(AfroHeadspaceApp());
}

class AfroHeadspaceApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Afro Headspace',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: MeditationListScreen(),
    );
  }
}

class MeditationSession {
  final String title;
  final String language;
  final String audioUrl;

  MeditationSession({
    required this.title,
    required this.language,
    required this.audioUrl,
  });
}

class MeditationListScreen extends StatelessWidget {
  final List<MeditationSession> sessions = [
    MeditationSession(
      title: 'Calm Mind - English',
      language: 'English',
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    ),
    MeditationSession(
      title: 'Amharic Relaxation',
      language: 'Amharic',
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    ),
    MeditationSession(
      title: 'Swahili Peace',
      language: 'Swahili',
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Afro Headspace'),
      ),
      body: ListView.builder(
        itemCount: sessions.length,
        itemBuilder: (context, index) {
          final session = sessions[index];
          return ListTile(
            title: Text(session.title),
            subtitle: Text(session.language),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MeditationPlayerScreen(session: session),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class MeditationPlayerScreen extends StatefulWidget {
  final MeditationSession session;

  MeditationPlayerScreen({required this.session});

  @override
  _MeditationPlayerScreenState createState() => _MeditationPlayerScreenState();
}

class _MeditationPlayerScreenState extends State<MeditationPlayerScreen> {
  late AudioPlayer _player;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _init();
  }

  void _init() async {
    await _player.setUrl(widget.session.audioUrl);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (isPlaying) {
      _player.pause();
    } else {
      _player.play();
    }
    setState(() {
      isPlaying = !isPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.session.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.session.language,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            IconButton(
              iconSize: 64,
              icon: Icon(isPlaying ? Icons.pause_circle : Icons.play_circle),
              onPressed: _togglePlayPause,
            ),
          ],
        ),
      ),
    );
  }
}
