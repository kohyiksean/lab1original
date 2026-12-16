
import 'package:material_ui/material_ui.dart';

class AnotherScreen extends StatelessWidget {
  final Widget bottomBar;

  const AnotherScreen({
    super.key,
    required this.bottomBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Me"),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/staivell.png'),
            ),

            const SizedBox(height: 20),

            const Text(
              'Koh Yik Sean',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Computer Science Student',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.school),
                      SizedBox(width: 10),
                      Text('University: UPM'),
                    ],
                  ),

                  SizedBox(height: 15),

                  Row(
                    children: [
                      Icon(Icons.code),
                      SizedBox(width: 10),
                      Text('Course: Computer Science'),
                    ],
                  ),

                  SizedBox(height: 15),

                  Row(
                    children: [
                      Icon(Icons.sports_basketball),
                      SizedBox(width: 10),
                      Text('Hobby: Badminton'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: bottomBar,
    );
  }
}
