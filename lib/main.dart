import 'dart:io';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() =>
    runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Home()));

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Counter App')),
        backgroundColor: Colors.pink[100],
      ),
      // 👇 This adds the 3-lines menu automatically
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 238, 90, 139),
              ),
              child: Text(
                "Menu",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("About Us"),
              onTap: () {
                Navigator.pop(context); // close the drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutUsPage()),
                );
              },
            ),
          ],
        ),
      ),

      body: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        // crossAxisAlignment: CrossAxisAlignment.center, // center vertically
        children: [
          Container(
            child: Text(
              'You have pressed the button $_count times.',
              style: TextStyle(fontSize: 18),
            ),
            margin: EdgeInsets.fromLTRB(50, 230, 10, 22),
          ),
          Container(
            child: Icon(Icons.favorite, color: Colors.pink, size: 40),
            margin: EdgeInsets.fromLTRB(55, 0, 0, 10),
          ),
          Container(
            child: ElevatedButton(
              onPressed: () => setState(() {
                _count++;
              }),
              child: Text("Click me"),
            ),
            margin: EdgeInsets.fromLTRB(48, 0, 0, 0),
          ),
        ],
      ),
    );
  }
}

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});
  // 👇 function to open links
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'yourmail@example.com', // <-- your email here
      query: 'subject=Hello&body=I want to contact you.',
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      throw 'Could not launch $emailUri';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us"),
        backgroundColor: Colors.pink[100],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "About This App",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "This is a basic counter app.\n\n"
              "Connect with me on:",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            ListTile(
              leading: const Icon(Icons.link, color: Colors.blue),
              title: const Text("GitHub"),
              onTap: () {
                _launchURL("https://github.com/alihassann01");
              },
            ),
            ListTile(
              leading: const Icon(Icons.facebook, color: Colors.blueAccent),
              title: const Text("Facebook"),
              onTap: () {
                _launchURL(
                  'https://www.facebook.com/profile.php?id=100042105616625',
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.purple),
              title: const Text("LinkedIn"),
              onTap: () {
                _launchURL('www.linkedin.com/in/ali-hassan-a3004834');
              },
            ),
            ListTile(
              leading: const Icon(Icons.mail_outline, color: Colors.blueAccent),
              title: const Text('alihassann0069@gmail.com'),
              onTap: () => _launchEmail(),
            ),
          ],
        ),
      ),
    );
  }
}
