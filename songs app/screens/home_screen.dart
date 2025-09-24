import 'package:flutter/material.dart';
import '../animations/fade_slide_animation.dart';
import '../controllers/user_controller.dart';
import '../models/song_model.dart';
import '../utils/app_colors.dart';
import '../widgets/song_card.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  final UserController userController;

  const HomeScreen({Key? key, required this.userController}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<SongModel> songs = [
    SongModel(
      title: 'Midnight Dreams',
      artist: 'Synthwave Artist',
      duration: '3:42',
      icon: Icons.music_note,
    ),
    SongModel(
      title: 'Electric Pulse',
      artist: 'Electronic Vibes',
      duration: '4:15',
      icon: Icons.electrical_services,
    ),
    SongModel(
      title: 'Neon Lights',
      artist: 'Future Sounds',
      duration: '3:28',
      icon: Icons.lightbulb,
    ),
    SongModel(
      title: 'Digital Love',
      artist: 'Cyber Romance',
      duration: '5:03',
      icon: Icons.favorite,
    ),
    SongModel(
      title: 'Space Journey',
      artist: 'Cosmic Beats',
      duration: '6:17',
      icon: Icons.rocket_launch,
    ),
    SongModel(
      title: 'Ocean Waves',
      artist: 'Nature Sounds',
      duration: '4:52',
      icon: Icons.waves,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Welcome, ${widget.userController.currentUser?.name ?? 'User'}!',
          style: TextStyle(color: AppColors.white),
        ),
        backgroundColor: AppColors.surface,
        iconTheme: IconThemeData(color: AppColors.white),
        elevation: 0,
      ),
      drawer: _buildDrawer(),
      body: SafeArea(
        child: FadeSlideAnimation(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Music Collection',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.8,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: songs.length,
                    itemBuilder: (context, index) {
                      return Transform.rotate(
                        angle: (index % 2 == 0) ? -0.05 : 0.05,
                        child: SongCard(song: songs[index]),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: AppColors.primary,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.white,
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  widget.userController.currentUser?.name ?? 'User',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  widget.userController.currentUser?.email ?? '',
                  style: TextStyle(
                    color: AppColors.white.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.home, color: AppColors.white),
            title: Text('Home', style: TextStyle(color: AppColors.white)),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.library_music, color: AppColors.white),
            title: Text('My Library', style: TextStyle(color: AppColors.white)),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.favorite, color: AppColors.white),
            title: Text('Favorites', style: TextStyle(color: AppColors.white)),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.settings, color: AppColors.white),
            title: Text('Settings', style: TextStyle(color: AppColors.white)),
            onTap: () => Navigator.pop(context),
          ),
          Spacer(),
          ListTile(
            leading: Icon(Icons.logout, color: AppColors.error),
            title: Text('Logout', style: TextStyle(color: AppColors.error)),
            onTap: () {
              widget.userController.logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen(userController: widget.userController)),
                    (route) => false,
              );
            },
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}