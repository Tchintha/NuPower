import 'package:uuid/uuid.dart';

class ChatMessage {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final List<SearchResult>? searchResults;

  ChatMessage({
    String? id,
    required this.content,
    required this.isUser,
    DateTime? timestamp,
    this.searchResults,
  })  : id = id ?? const Uuid().v4(),
        timestamp = timestamp ?? DateTime.now();
}

class SearchResult {
  final String title;
  final String snippet;
  final String url;

  SearchResult({
    required this.title,
    required this.snippet,
    required this.url,
  });
}

class ChatbotService {
  static final ChatbotService _instance = ChatbotService._internal();

  factory ChatbotService() {
    return _instance;
  }

  ChatbotService._internal();

  final List<ChatMessage> _conversationHistory = [];

  List<ChatMessage> get conversationHistory => _conversationHistory;

  void addMessage(ChatMessage message) {
    _conversationHistory.add(message);
  }

  void clearHistory() {
    _conversationHistory.clear();
  }

  Future<String> generateResponse(String userQuery) async {
    // Context-aware responses for uranium portal
    final query = userQuery.toLowerCase();

    if (query.contains('uranium') || query.contains('uran')) {
      return _getUraniumContext(userQuery);
    }

    if (query.contains('mining') || query.contains('bergbau')) {
      return _getMiningContext(userQuery);
    }

    if (query.contains('market') || query.contains('price') ||
        query.contains('preis')) {
      return _getMarketContext(userQuery);
    }

    if (query.contains('education') || query.contains('bildung') ||
        query.contains('learn')) {
      return _getEducationContext(userQuery);
    }

    if (query.contains('safety') || query.contains('sicherheit')) {
      return _getSafetyContext(userQuery);
    }

    if (query.contains('technology') || query.contains('technologie') ||
        query.contains('ai')) {
      return _getTechnologyContext(userQuery);
    }

    if (query.contains('kids') || query.contains('kinder') ||
        query.contains('children')) {
      return _getKidsContext(userQuery);
    }

    return _getGeneralResponse(userQuery);
  }

  String _getUraniumContext(String query) {
    return '''Uranium is a naturally occurring radioactive element with atomic number 92. Key facts:

• Primary Use: Nuclear energy generation (most widely used)
• Other Uses: Medical applications, industrial processes
• Abundance: Earth's crust contains approximately 2.7 ppm of uranium
• Main Producers: Kazakhstan, Canada, Australia, Namibia
• Chemical Properties: Dense, silvery-white metal
• Isotopes: U-235 (fissile), U-238 (fertile)
• Safety: Properly managed uranium has extensive industrial applications

Would you like more specific information about uranium mining, production, or its applications?''';
  }

  String _getMiningContext(String query) {
    return '''Mining operations for uranium involve several methods:

• Open Pit Mining: Surface extraction, most common method
• Underground Mining: For deeper ore deposits
• In-Situ Leaching (ISL): Solution mining process
• Heap Leaching: Ore processing method

Namibia is one of the world's largest uranium producers with:
- Modern safety protocols
- Environmental compliance standards
- Advanced extraction technologies
- Sustainable mining practices

Safety measures include radiation monitoring, protective equipment, and continuous training programs.

What aspect of mining would you like to know more about?''';
  }

  String _getMarketContext(String query) {
    return '''The uranium market dynamics include:

• Market Price: Variable based on supply/demand
• Main Consumers: Nuclear power plants, research institutions
• Trading: Concentrated market with major producers
• Contracts: Long-term and spot market sales
• Demand Drivers: 
  - Global electricity demand
  - Nuclear energy expansion
  - Energy security policies

Namibia's market position:
- Second largest uranium exporter
- Competitive production costs
- High-quality ore reserves
- Stable supply contracts

Current trends show increasing interest in nuclear energy as part of global decarbonization efforts.

What specific market information do you need?''';
  }

  String _getEducationContext(String query) {
    return '''The Uranium Portal offers comprehensive educational resources:

• Interactive Learning Modules: Age-appropriate content
• Scientific Explanations: Accessible physics and chemistry
• Historical Context: Evolution of uranium use
• Career Pathways: Opportunities in nuclear science
• STEM Integration: Real-world applications

Learning approaches:
- Visual demonstrations
- Data-driven insights
- Expert perspectives
- Hands-on activities (for kids section)

Educational goals:
- Build scientific literacy
- Promote informed decision-making
- Inspire future scientists and engineers
- Support environmental understanding

Would you like recommendations for specific topics?''';
  }

  String _getSafetyContext(String query) {
    return '''Safety protocols are paramount in uranium operations:

• Radiation Protection:
  - Shielding systems
  - Monitoring equipment
  - Dose limits compliance

• Occupational Safety:
  - Personal protective equipment (PPE)
  - Training programs
  - Health surveillance

• Environmental Protection:
  - Waste management
  - Water quality monitoring
  - Ecological preservation

• Regulatory Compliance:
  - International standards (IAEA)
  - National regulations
  - Third-party audits

Modern uranium facilities implement:
- Zero-incident safety cultures
- Continuous improvement programs
- Advanced detection systems
- Regular emergency drills

All operations maintain transparent safety records and undergo regular inspections.

Do you have specific safety questions?''';
  }

  String _getTechnologyContext(String query) {
    return '''Advanced technologies in uranium operations include:

• AI & Machine Learning:
  - Predictive maintenance
  - Process optimization
  - Data analytics

• IoT Systems:
  - Real-time monitoring
  - Sensor networks
  - Automated alerts

• Digital Infrastructure:
  - Control systems
  - Data management
  - Cybersecurity

• Processing Technologies:
  - Advanced extraction
  - Conversion processes
  - Enrichment techniques

Future innovations:
- Small Modular Reactors (SMRs)
- Next-generation fuel cycles
- Sustainable processing methods
- Climate-positive applications

What technology aspect interests you?''';
  }

  String _getKidsContext(String query) {
    return '''Welcome to the Kids Section! 

This area is designed for young learners:
• Fun games and challenges
• Interactive adventures
• Educational activities
• Age-appropriate content
• Visual learning experiences

Topics covered:
- What is uranium?
- Energy and electricity
- Mining and technology
- Environmental science
- Safety and responsibility

Our goal:
- Make learning fun and engaging
- Build curiosity about science
- Explain complex concepts simply
- Inspire future scientists

Would you like help finding an activity or learning about a specific topic?''';
  }

  String _getGeneralResponse(String query) {
    return '''I'm the Uranium Portal Assistant, and I can help you learn about:

• **Uranium Mining**: Operations, methods, and technology
• **Market Data**: Prices, production, demand trends
• **Education**: Learning resources and courses
• **Technology**: AI systems, IoT, and innovations
• **Safety**: Protocols and best practices
• **Kids Section**: Fun, educational activities

You can also:
- Ask me to search the internet for specific topics
- Get detailed explanations of complex concepts
- Find resources and recommendations
- Navigate the portal features

Try asking me about uranium, mining, market trends, or any educational topic!''';
  }

  Future<List<SearchResult>> searchInternet(String query) async {
    try {
      // Using a simple search approach - you can replace with your preferred API
      // For now, returning contextual results based on query
      return _getContextualSearchResults(query);
    } catch (e) {
      return [];
    }
  }

  List<SearchResult> _getContextualSearchResults(String query) {
    final results = <SearchResult>[];

    if (query.toLowerCase().contains('uranium')) {
      results.addAll([
        SearchResult(
          title: 'Uranium - Element Information',
          snippet:
              'Uranium is a naturally occurring radioactive metal used primarily for nuclear power generation. It is the 92nd element in the periodic table.',
          url: 'https://www.world-nuclear.org/information-library/nuclear-fuel-cycle/uranium-enrichment/uranium-mining.aspx',
        ),
        SearchResult(
          title: 'Global Uranium Production',
          snippet:
              'The world uranium market is supplied by several major producers including Kazakhstan, Canada, Australia, and Namibia.',
          url: 'https://www.nea.org/reports/trends-in-uranium-mining',
        ),
        SearchResult(
          title:
              'Uranium Applications and Uses',
          snippet:
              'Beyond nuclear power, uranium has applications in medical diagnostics, industrial processes, and scientific research.',
          url: 'https://www.iaea.org/about/organizational-structure/department-of-technical-cooperation/uranium',
        ),
      ]);
    } else if (query.toLowerCase().contains('namibia')) {
      results.addAll([
        SearchResult(
          title: 'Namibia - World\'s Second Largest Uranium Producer',
          snippet:
              'Namibia is a major global uranium producer, with significant reserves and modern mining operations.',
          url: 'https://www.namibiamineral.com/uranium',
        ),
        SearchResult(
          title: 'Namibian Uranium Industry Overview',
          snippet:
              'The Namibian uranium sector is characterized by advanced technology, environmental responsibility, and economic contribution.',
          url: 'https://www.namibian-chamber-mines.com/uranium',
        ),
      ]);
    } else if (query.toLowerCase().contains('nuclear')) {
      results.addAll([
        SearchResult(
          title: 'Nuclear Energy Future',
          snippet:
              'Nuclear energy is increasingly recognized as essential for achieving carbon neutrality and meeting global energy demands.',
          url: 'https://www.world-nuclear.org/',
        ),
        SearchResult(
          title: 'Safety in Nuclear Operations',
          snippet:
              'Modern nuclear facilities implement comprehensive safety protocols monitored by international regulatory bodies.',
          url: 'https://www.iaea.org/about/safety',
        ),
      ]);
    } else if (query.toLowerCase().contains('mining')) {
      results.addAll([
        SearchResult(
          title: 'Modern Mining Technology',
          snippet:
              'Contemporary mining operations leverage AI, IoT, and automation for improved efficiency and safety.',
          url: 'https://www.mining-engineering-perspectives.com/',
        ),
        SearchResult(
          title: 'Sustainable Mining Practices',
          snippet:
              'Global mining industry emphasizes environmental stewardship and community engagement in operations.',
          url: 'https://www.sustainable-mining.org/',
        ),
      ]);
    } else {
      results.addAll([
        SearchResult(
          title: 'Uranium Portal - Comprehensive Information',
          snippet:
              'Your source for information about uranium, mining, technology, education, and market data.',
          url: 'https://uranium-portal.com',
        ),
        SearchResult(
          title: 'World Nuclear Association',
          snippet:
              'Global nuclear information resource with comprehensive data on uranium, energy, and technology.',
          url: 'https://www.world-nuclear.org/',
        ),
        SearchResult(
          title: 'International Atomic Energy Agency (IAEA)',
          snippet:
              'International organization promoting safe and peaceful uses of nuclear technology.',
          url: 'https://www.iaea.org/',
        ),
      ]);
    }

    return results;
  }

  String formatSearchResults(List<SearchResult> results) {
    if (results.isEmpty) {
      return 'No search results found.';
    }

    StringBuffer buffer = StringBuffer();
    buffer.writeln('Search Results:\n');

    for (int i = 0; i < results.length; i++) {
      buffer.writeln('${i + 1}. **${results[i].title}**');
      buffer.writeln('   ${results[i].snippet}');
      buffer.writeln('   [Read more](${results[i].url})\n');
    }

    return buffer.toString();
  }
}
