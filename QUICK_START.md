# Quick Start Guide - New Features

## 🚀 Getting Started with New Features

### Prerequisites
- Flutter 3.41.6+
- Dart 3.11.4+
- Dependencies installed (`flutter pub get`)

---

## 1️⃣ Setting Up Multilingual Support

### Quick Demo
1. Open the app
2. Tap the **Globe icon** (🌍) in the top-right of the app bar
3. Select **Deutsch** from the menu
4. Watch the entire UI translate to German

### Code Example: Using Translations
```dart
// In any build method:
Text(context.translate('home'))
// Returns: "Home" (English) or "Startseite" (German)

// Using the extension:
String welcome = context.translate('welcome_chat');
```

### Adding a New String Translation
1. Edit `lib/backend/app_localization.dart`
2. Find the `_localizedValues` constant
3. Add your key to both 'en' and 'de' maps:
```dart
'my_new_key': 'English text',
// German version:
'my_new_key': 'Deutscher Text',
```

---

## 2️⃣ Using the Chatbot

### Accessing the Chatbot
```
Navigation: Main Menu → Chatbot
or
Bottom Navigation: Tap the Chat icon
```

### Example Questions to Ask
- "Tell me about uranium mining"
- "What is the current market price?"
- "How safe is nuclear technology?"
- "Educate me about uranium"
- "Search for uranium facts"

### Code Example: Chatbot Service
```dart
final chatbot = ChatbotService();

// Get response
String response = await chatbot.generateResponse('Your question');

// Search internet
List<SearchResult> results = await chatbot.searchInternet('uranium mining');

// Format results
String formatted = chatbot.formatSearchResults(results);
```

### Understanding ChatMessage
```dart
ChatMessage(
  id: 'unique-id',
  content: 'Message content',
  isUser: true,  // false for bot responses
  timestamp: DateTime.now(),
  searchResults: [...]  // Optional
)
```

---

## 3️⃣ Enhanced UI Components Usage

### ModernCard
Perfect for creating beautiful, interactive cards:
```dart
ModernCard(
  onTap: () => print('Tapped!'),
  gradient: PortalGradients.primaryGradient,
  child: Column(
    children: [
      Text('Card Content'),
    ],
  ),
)
```

### GradientButton
Beautiful gradient buttons with animations:
```dart
GradientButton(
  label: 'Click Me',
  onPressed: () => print('Pressed!'),
  icon: Icon(Icons.check),
  gradient: PortalGradients.accentGradient,
)
```

### ModernStatCard
For displaying statistics:
```dart
ModernStatCard(
  label: 'Uranium Production',
  value: '1,234 MT',
  icon: Icons.trending_up,
  accentColor: PortalColors.primaryGradientStart,
  subtitle: 'This quarter',
)
```

### ModernSectionHeader
Section headers with optional actions:
```dart
ModernSectionHeader(
  title: 'Latest Updates',
  subtitle: 'Stay informed',
  icon: Icons.newspaper,
  actionLabel: 'View All',
  onActionTap: () => print('Action tapped'),
)
```

### ResponsiveContainer
Easily create responsive layouts:
```dart
ResponsiveContainer(
  mobileChild: SingleColumnLayout(),
  tabletChild: TwoColumnLayout(),
  desktopChild: ThreeColumnLayout(),
)
```

---

## 4️⃣ Color System Usage

### Using Portal Colors
```dart
// Primary colors
Color primaryColor = PortalColors.primaryGradientStart;  // Teal
Color accentColor = PortalColors.accentColor;            // Gold

// Using in containers
Container(
  color: PortalColors.surfaceColor,
  child: Text('Content'),
)
```

### Using Gradients
```dart
// Apply gradient to container
Container(
  decoration: BoxDecoration(
    gradient: PortalGradients.primaryGradient,
  ),
  child: Text('Gradient background'),
)

// Available gradients:
// - PortalGradients.primaryGradient
// - PortalGradients.accentGradient
// - PortalGradients.coolGradient
// - PortalGradients.vibrantGradient
// - PortalGradients.warmGradient
```

---

## 5️⃣ Responsive Design Tips

### Screen Size Breakpoints
- **Mobile**: < 600dp
- **Tablet**: 600-900dp
- **Desktop**: > 900dp

### Getting Screen Size
```dart
bool isMobile = MediaQuery.of(context).size.width < 600;

if (isMobile) {
  // Mobile layout
} else if (wider) {
  // Tablet/Desktop layout
}
```

### Using ResponsiveContainer
```dart
ResponsiveContainer(
  mobileChild: MobileLayout(),
  tabletChild: TabletLayout(),
  desktopChild: DesktopLayout(),
)
```

---

## 6️⃣ Animation Best Practices

### Using Built-in Durations
```dart
// Instead of hardcoding:
Duration(milliseconds: 300)

// Use:
PortalAnimationDurations.normal  // 300ms
PortalAnimationDurations.fast    // 150ms
PortalAnimationDurations.slow    // 500ms
```

### Creating Smooth Transitions
```dart
ScaleTransition(
  scale: Tween<double>(begin: 1, end: 1.05).animate(
    CurvedAnimation(parent: controller, curve: Curves.easeInOut),
  ),
  child: YourWidget(),
)
```

---

## 7️⃣ Testing the Features

### Flutter Commands
```bash
# Get dependencies
flutter pub get

# Analyze code
flutter analyze

# Run tests
flutter test

# Build for Android
flutter build apk

# Build for Windows
flutter build windows

# Run on emulator
flutter run -d emulator-5554
```

### Testing Checklist
- [ ] Language switching works smoothly
- [ ] Chatbot responds to all topic queries
- [ ] UI looks good on mobile, tablet, and desktop
- [ ] No console errors or warnings
- [ ] Animations are smooth (60 FPS)
- [ ] Responsive layouts adapt correctly

---

## 8️⃣ Debugging Tips

### Enable Debug Output
```dart
// In chatbot_service.dart or app_localization.dart
debugPrint('Message to debug');
```

### Check Widget Tree
```dart
// In your IDE terminal:
flutter run -v  # Verbose mode
```

### Monitor Performance
```bash
# In Flutter DevTools
flutter pub global activate devtools
devtools
```

---

## 9️⃣ Common Issues & Solutions

### Issue: Language not changing
**Solution**: 
1. Check that locale parameter in MaterialApp is being set
2. Verify AppLocalizationsDelegate is in localizationsDelegates
3. Restart the app

### Issue: Chatbot not showing results
**Solution**:
1. Check context.translate() is available in scope
2. Verify ChatMessage objects are being created correctly
3. Check conversationHistory list is not empty

### Issue: UI elements overlapping
**Solution**:
1. Use ResponsiveContainer for different screen sizes
2. Check padding/margin values
3. Ensure SizedBox constraints are appropriate

### Issue: Animations not smooth
**Solution**:
1. Check AnimationController is properly initialized
2. Verify vsync is set up correctly (TickerProviderStateMixin)
3. Use const constructors where possible
4. Profile with DevTools

---

## 🔟 Need Help?

### Resources
- **Flutter Docs**: https://flutter.dev/docs
- **Dart Docs**: https://dart.dev/guides
- **Material Design**: https://m3.material.io/

### Common Documentation
- See `FEATURES.md` for detailed feature descriptions
- Check `README.md` for project structure
- Review inline code comments

---

**Happy Coding! 🎉**

For more help, please refer to the comprehensive `FEATURES.md` documentation.
