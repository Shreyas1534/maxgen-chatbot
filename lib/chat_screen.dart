import 'package:flutter/material.dart';
import 'models/resume_data.dart';
import 'resume_pdf.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final ResumeData resumeData = ResumeData();
  final ScrollController _scrollController = ScrollController();

  List<Map<String, dynamic>> messages = [];
  int questionIndex = 0;
  bool showQuickReply = false;
  bool isTyping = false;

  bool askingAchievement = false;
  bool askingProject = false;
  bool askingExperience = false;
  bool askingCertification = false;

  final List<Map<String, dynamic>> questions = [
    {'text': "What is your full name?", 'key': 'fullName'},
    {'text': "Enter your mobile number:", 'key': 'mobile'},
    {'text': "Your email address:", 'key': 'email'},
    {'text': "Date of birth (DD/MM/YYYY):", 'key': 'dob'},
    {
      'text': "Select your gender:",
      'key': 'gender',
      'options': ['Male', 'Female', 'Other'],
    },
    {'text': "Your complete address:", 'key': 'address'},
    {'text': "City:", 'key': 'city'},
    {'text': "State:", 'key': 'state'},
    {'text': "Pincode:", 'key': 'pincode'},
    {'text': "LinkedIn Profile Link:", 'key': 'linkedIn'},
    {'text': "YouTube Channel Link (if any):", 'key': 'youtube'},
    {'text': "Job Title:", 'key': 'jobTitle'},
    {'text': "Tell me about yourself:", 'key': 'aboutMe'},
    {
      'text': "Languages known (e.g., English, Hindi, Spanish):",
      'key': 'languages',
    },
    {'text': "Skills (e.g., Dart, Flutter, UI/UX):", 'key': 'skills'},
    {
      'text': "Education details (e.g. College, Degree, Years):",
      'key': 'education',
    },
    {
      'text': "Do you want to add any achievements?",
      'key': 'askAchievements',
      'options': ['Yes', 'No'],
    },
    {
      'text': "Do you have any previous projects?",
      'key': 'askProjects',
      'options': ['Yes', 'No'],
    },
    {
      'text': "Do you have any previous experience?",
      'key': 'askExperience',
      'options': ['Yes', 'No'],
    },
    {
      'text': "Do you have any certifications?", // <-- NEW QUESTION
      'key': 'askCertifications',
      'options': ['Yes', 'No'],
    },
  ];

  @override
  void initState() {
    super.initState();
    resumeData.achievements = [];
    resumeData.projects = [];
    resumeData.experiences = [];
    resumeData.certifications = []; // <-- Initialize
    _postQuestion();
  }

  double get progressPercent => (questionIndex / questions.length).clamp(0, 1);

  void _postQuestion() {
    if (questionIndex < questions.length) {
      final current = questions[questionIndex];
      setState(() => isTyping = true);
      Future.delayed(const Duration(milliseconds: 1000), () {
        setState(() {
          isTyping = false;
          showQuickReply = current.containsKey('options');
          messages.add({
            'sender': 'bot',
            'text': current['text'],
            'options': current['options'],
          });
        });
        _scrollToBottom();
      });
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResumePdfPage(data: resumeData),
        ),
      );
    }
  }

  void sendMessage(String message) {
    if (message.trim().isEmpty) return;

    setState(() {
      messages.add({'sender': 'user', 'text': message});
      showQuickReply = false;
    });

    _controller.clear();
    _scrollToBottom();

    if (askingCertification) {
      resumeData.certifications.add(message);
      askingCertification = false;
      Future.delayed(const Duration(milliseconds: 500), () {
        _botAsk(
          "Do you want to add one more certification?",
          options: ['Yes', 'No'],
        );
      });
      return;
    }

    if (askingAchievement) {
      resumeData.achievements.add(message);
      askingAchievement = false;
      Future.delayed(const Duration(milliseconds: 500), () {
        _botAsk(
          "Do you want to add one more achievement?",
          options: ['Yes', 'No'],
        );
      });
      return;
    }

    if (askingProject) {
      resumeData.projects.add(message);
      askingProject = false;
      Future.delayed(const Duration(milliseconds: 500), () {
        _botAsk("Do you want to add one more project?", options: ['Yes', 'No']);
      });
      return;
    }

    if (askingExperience) {
      resumeData.experiences.add(message);
      askingExperience = false;
      Future.delayed(const Duration(milliseconds: 500), () {
        _botAsk(
          "Do you want to add one more experience?",
          options: ['Yes', 'No'],
        );
      });
      return;
    }

    _handleAnswer(message);
  }

  void _handleAnswer(String answer) {
    final key = questions[questionIndex]['key'];

    switch (key) {
      case 'askAchievements':
        if (answer.toLowerCase() == 'yes') {
          askingAchievement = true;
          _botAsk("Please write your achievement:");
          return;
        } else {
          questionIndex++;
          _postQuestion();
          return;
        }

      case 'askProjects':
        if (answer.toLowerCase() == 'yes') {
          askingProject = true;
          _botAsk("Please describe your project:");
          return;
        } else {
          questionIndex++;
          _postQuestion();
          return;
        }

      case 'askExperience':
        if (answer.toLowerCase() == 'yes') {
          askingExperience = true;
          _botAsk("Please describe your experience:");
          return;
        } else {
          questionIndex++;
          _postQuestion();
          return;
        }

      case 'askCertifications':
        if (answer.toLowerCase() == 'yes') {
          askingCertification = true;
          _botAsk("Please mention your certification:");
          return;
        } else {
          questionIndex++;
          _postQuestion();
          return;
        }
    }

    if (answer.toLowerCase() == 'yes' &&
        messages.last['text'].contains("one more certification")) {
      askingCertification = true;
      _botAsk("Please mention your next certification:");
      return;
    }

    if (answer.toLowerCase() == 'no' &&
        messages.last['text'].contains("one more certification")) {
      questionIndex++;
      _postQuestion();
      return;
    }

    if (answer.toLowerCase() == 'yes' &&
        messages.last['text'].contains("one more achievement")) {
      askingAchievement = true;
      _botAsk("Please write your next achievement:");
      return;
    }

    if (answer.toLowerCase() == 'yes' &&
        messages.last['text'].contains("one more project")) {
      askingProject = true;
      _botAsk("Please describe your next project:");
      return;
    }

    if (answer.toLowerCase() == 'yes' &&
        messages.last['text'].contains("one more experience")) {
      askingExperience = true;
      _botAsk("Please describe your next experience:");
      return;
    }

    if (answer.toLowerCase() == 'no' &&
        (messages.last['text'].contains("one more achievement") ||
            messages.last['text'].contains("one more project") ||
            messages.last['text'].contains("one more experience"))) {
      questionIndex++;
      _postQuestion();
      return;
    }

    saveResponse(answer);
    questionIndex++;
    Future.delayed(const Duration(milliseconds: 500), _postQuestion);
  }

  void _botAsk(String question, {List<String>? options}) {
    setState(() {
      messages.add({'sender': 'bot', 'text': question, 'options': options});
    });
    _scrollToBottom();
  }

  void saveResponse(String answer) {
    if (questionIndex >= questions.length) return;
    final key = questions[questionIndex]['key'];
    switch (key) {
      case 'fullName':
        resumeData.fullName = answer;
        break;
      case 'mobile':
        resumeData.mobile = answer;
        break;
      case 'email':
        resumeData.email = answer;
        break;
      case 'dob':
        resumeData.dob = answer;
        break;
      case 'gender':
        resumeData.gender = answer;
        break;
      case 'address':
        resumeData.address = answer;
        break;
      case 'city':
        resumeData.city = answer;
        break;
      case 'state':
        resumeData.state = answer;
        break;
      case 'pincode':
        resumeData.pincode = answer;
        break;
      case 'linkedIn':
        resumeData.linkedIn = answer;
        break;
      case 'youtube':
        resumeData.youtube = answer;
        break;
      case 'jobTitle':
        resumeData.jobTitle = answer;
        break;
      case 'aboutMe':
        resumeData.aboutMe = answer;
        break;
      case 'languages':
        resumeData.languages = answer;
        break;
      case 'skills':
        resumeData.skills = answer;
        break;
      case 'education':
        resumeData.education = answer;
        break;
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 150,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget _buildBotMessage(Map<String, dynamic> msg) {
    final text = msg['text'] as String;
    final options = msg['options'] as List<String>?;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFFF62A3C),
                child: Icon(Icons.smart_toy, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE6E8),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.25),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: AnimatedTextKit(
                    isRepeatingAnimation: false,
                    displayFullTextOnTap: true,
                    animatedTexts: [
                      TypewriterAnimatedText(
                        text,
                        speed: const Duration(milliseconds: 40),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (options != null)
            Padding(
              padding: const EdgeInsets.only(left: 48.0, top: 8),
              child: Wrap(
                spacing: 8,
                children: options
                    .map(
                      (opt) => ElevatedButton(
                        onPressed: () => sendMessage(opt),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFFF62A3C),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: const BorderSide(color: Color(0xFFF62A3C)),
                          ),
                        ),
                        child: Text(opt),
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildUserMessage(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF62A3C),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildTypingIndicator() => const Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
    child: Row(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: Color(0xFFF62A3C),
          child: Icon(Icons.smart_toy, color: Colors.white, size: 18),
        ),
        SizedBox(width: 8),
        _TypingBubble(),
      ],
    ),
  );

  Widget _buildProgressBar() {
    final percent = (progressPercent * 100).toInt();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Resume Progress: $percent%",
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: progressPercent),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeInOut,
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                minHeight: 8,
                backgroundColor: Colors.grey.shade300,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFFF62A3C),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
    color: Colors.white,
    child: Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: "Type your answer...",
              hintStyle: TextStyle(color: Colors.grey.shade500),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30.0),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.grey.shade100,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
            ),
            onSubmitted: sendMessage,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFF62A3C), Color(0xFFFB5A5A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color(0x55F62A3C),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () => sendMessage(_controller.text),
            icon: const Icon(Icons.send, color: Colors.white),
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Chat Assistant",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF62A3C),
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildProgressBar(),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: messages.length + (isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (isTyping && index == messages.length) {
                  return _buildTypingIndicator();
                }
                final msg = messages[index];
                return msg['sender'] == 'user'
                    ? _buildUserMessage(msg['text'])
                    : _buildBotMessage(msg);
              },
            ),
          ),
          _buildInputField(),
        ],
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 24,
      decoration: BoxDecoration(
        color: const Color(0xFFFFE6E8),
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _BouncingDot(delay: 0),
          SizedBox(width: 4),
          _BouncingDot(delay: 200),
          SizedBox(width: 4),
          _BouncingDot(delay: 400),
        ],
      ),
    );
  }
}

class _BouncingDot extends StatefulWidget {
  final int delay;
  const _BouncingDot({this.delay = 0});

  @override
  State<_BouncingDot> createState() => _BouncingDotState();
}

class _BouncingDotState extends State<_BouncingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        double value = (1 - ((_controller.value + (widget.delay / 1000)) % 1))
            .clamp(0, 1);
        double offset = value < 0.5 ? value * 10 : (1 - value) * 10;
        return Transform.translate(
          offset: Offset(0, -offset),
          child: const CircleAvatar(
            radius: 3,
            backgroundColor: Color(0xFFF62A3C),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
