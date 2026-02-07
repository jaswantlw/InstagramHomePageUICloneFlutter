import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData.dark(
        useMaterial3: true,
      ).copyWith(scaffoldBackgroundColor: Colors.black),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const TopBar(),
              const StoriesSection(),
              const SizedBox(height: 8),
              PostWidget(
                username: 'travel_photography',
                userAvatar: 'assets/avatar1.png',
                postImages: const ['assets/post1.png'],
                likes: '2,451',
                caption: 'Beautiful sunset at the mountains 🌄',
                timeAgo: '2 hours ago',
              ),
              const SizedBox(height: 8),
              PostWidget(
                username: 'foodie_explorer',
                userAvatar: 'assets/avatar2.png',
                postImages: const ['assets/post2.png', 'assets/post3.png'],
                likes: '1,823',
                caption: 'Best brunch spot in town! 🍳☕',
                timeAgo: '5 hours ago',
              ),
              const SizedBox(height: 8),
              PostWidget(
                username: 'fitness_coach',
                userAvatar: 'assets/avatar3.png',
                postImages: const ['assets/post4.png'],
                likes: '3,102',
                caption: 'Morning workout routine 💪 #fitness',
                timeAgo: '8 hours ago',
              ),
              const SizedBox(height: 8),
              PostWidget(
                username: 'designstudio',
                userAvatar: 'assets/avatar4.png',
                postImages: const ['assets/post5.png'],
                likes: '5,678',
                caption: 'New branding project for a tech startup',
                timeAgo: '12 hours ago',
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.add, size: 28, color: Colors.white),
            onPressed: () {},
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Instagram',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Billabong',
                  color: Colors.white,
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.favorite_border,
              size: 28,
              color: Colors.white,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final stories = [
      {'username': 'Your Story', 'avatar': 'assets/user.png', 'isYours': true},
      {'username': 'alex_j', 'avatar': 'assets/story1.png', 'isYours': false},
      {'username': 'maria_k', 'avatar': 'assets/story2.png', 'isYours': false},
      {'username': 'john_doe', 'avatar': 'assets/story3.png', 'isYours': false},
      {'username': 'sarah_m', 'avatar': 'assets/story4.png', 'isYours': false},
      {'username': 'mike_t', 'avatar': 'assets/story5.png', 'isYours': false},
      {'username': 'emma_w', 'avatar': 'assets/story6.png', 'isYours': false},
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final story = stories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 74,
                      height: 74,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: story['isYours'] as bool
                            ? null
                            : const LinearGradient(
                                colors: [Colors.purple, Colors.orange],
                              ),
                      ),
                      padding: const EdgeInsets.all(2),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey[300],
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 36,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    if (story['isYours'] as bool)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            Icons.add,
                            size: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 70,
                  child: Text(
                    story['username'] as String,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class PostWidget extends StatefulWidget {
  final String username;
  final String userAvatar;
  final List<String> postImages;
  final String likes;
  final String caption;
  final String timeAgo;

  const PostWidget({
    super.key,
    required this.username,
    required this.userAvatar,
    required this.postImages,
    required this.likes,
    required this.caption,
    required this.timeAgo,
  });

  @override
  State<PostWidget> createState() => _PostWidgetState();
}

class _PostWidgetState extends State<PostWidget> {
  bool isLiked = false;
  bool isReposted = false;
  bool isBookmarked = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: Colors.grey[300],
                child: const Icon(Icons.person, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                widget.username,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.more_vert, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),
        ),
        // Media Section
        SizedBox(
          height: widget.postImages.length > 1 ? 300 : 350,
          child: widget.postImages.length > 1
              ? ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Container(
                      width: MediaQuery.of(context).size.width - 80,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      color: Colors.grey[700],
                      child: const Center(
                        child: Icon(Icons.image, size: 80, color: Colors.grey),
                      ),
                    );
                  },
                )
              : Container(
                  color: Colors.grey[700],
                  child: const Center(
                    child: Icon(Icons.image, size: 80, color: Colors.grey),
                  ),
                ),
        ),
        // Action Row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      isLiked ? Icons.favorite : Icons.favorite_border,
                      color: isLiked ? Colors.red : Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        isLiked = !isLiked;
                      });
                    },
                  ),
                  const SizedBox(width: 4),
                  Text(
                    widget.likes,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(width: 4),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.mode_comment_outlined,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    '342',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(width: 4),
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.repeat,
                      color: isReposted ? Colors.blue : Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        isReposted = !isReposted;
                      });
                    },
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    '128',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(width: 4),
              Row(
                children: [
                  IconButton(
                    icon: Transform.rotate(
                      angle: -0.785398,
                      child: const Icon(Icons.send, color: Colors.white),
                    ),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    '89',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
              const Spacer(),
              IconButton(
                icon: Icon(
                  isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  color: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    isBookmarked = !isBookmarked;
                  });
                },
              ),
            ],
          ),
        ),
        // Metadata
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Liked by user123 and ${widget.likes} others',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.white),
                  children: [
                    TextSpan(
                      text: widget.username,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const TextSpan(text: ' '),
                    TextSpan(text: widget.caption),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.timeAgo,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home, size: 28),
          activeIcon: Icon(Icons.home, size: 28, color: Colors.white),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(Icons.play_arrow, size: 16, color: Colors.white),
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Transform.rotate(
            angle: -0.785398,
            child: const Icon(
              Icons.send_outlined,
              size: 28,
              color: Colors.white,
            ),
          ),
          activeIcon: Transform.rotate(
            angle: -0.785398,
            child: const Icon(Icons.send, size: 28, color: Colors.white),
          ),
          label: '',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.search, size: 28),
          activeIcon: Icon(Icons.search, size: 28, color: Colors.white),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: CircleAvatar(
            radius: 14,
            backgroundColor: Colors.grey[700],
            child: const Icon(Icons.person, size: 16, color: Colors.white),
          ),
          activeIcon: CircleAvatar(
            radius: 14,
            backgroundColor: Colors.grey[300],
            child: const Icon(Icons.person, size: 16, color: Colors.white),
          ),
          label: '',
        ),
      ],
    );
  }
}
