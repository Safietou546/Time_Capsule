import 'package:material_ui/material_ui.dart';
import 'src/screens/welcome_screen.dart';
import 'src/theme/app_theme.dart';
import 'src/widgets/app_shell.dart';

class TimeCapsuleApp extends StatelessWidget {
  const TimeCapsuleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Time Capsule',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: Builder(
        builder: (context) => WelcomeScreen(
          onGetStarted: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => const AppShell(
                  homeTab: Center(child: Text('Home Screen (in Arbeit)')),
                  exploreTab: Center(child: Text('Explore Screen (in Arbeit)')),
                  communityTab:
                      Center(child: Text('Community Screen (in Arbeit)')),
                  libraryTab:
                      Center(child: Text('My Library Screen (in Arbeit)')),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}