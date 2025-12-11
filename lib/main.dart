import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/note_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/notes_screen.dart';
import 'screens/add_edit_note_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NoteProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Simple Local Notes',
          debugShowCheckedModeBanner: false,
          
          themeMode: themeProvider.themeMode,
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.blue,
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            useMaterial3: true,
          ),

          initialRoute: NotesScreen.routeName,
          routes: {
            NotesScreen.routeName: (context) => const NotesScreen(),
            SettingsScreen.routeName: (context) => const SettingsScreen(),
            AddEditNoteScreen.routeName: (context) => const AddEditNoteScreen(),
          },
        );
      },
    );
  }
}