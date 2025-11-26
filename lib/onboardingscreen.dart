import 'package:assignment/SignUpfile.dart';
import 'package:flutter/material.dart';
class Onboardingscreen extends StatefulWidget {
  const Onboardingscreen({super.key});

  @override
  State<Onboardingscreen> createState() => _OnboardingscreenState();
}

class _OnboardingscreenState extends State<Onboardingscreen> {
  PageController _controller = PageController();
  bool isLastPage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(20),
        child: PageView(
          controller: _controller,
          onPageChanged: (index) {
            setState(() {
              isLastPage = (index == 2);
            });
          },
          children: [
            buildPage(
              image: "https://i.imgur.com/2yaf2wb.png",
              title: "Welcome",
              description: "This is your first onboarding screen.",
            ),
            buildPage(
              image: "https://i.imgur.com/q7n1y8D.png",
              title: "Easy to Use",
              description: "Using our app is super easy and simple.",
            ),
            buildPage(
              image: "https://i.imgur.com/QdJdX2G.png",
              title: "Get Started",
              description: "Let’s begin your amazing journey.",
            ),
          ],
        ),
      ),

      bottomSheet: isLastPage
          ? Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(
                    height: 70,
                    width: double.infinity,
                    color: Colors.blue,
                    child: TextButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>Signupfile()),
                  (Route<dynamic>route)=>false,
              );
            },          child: const Text(
              "GET STARTED",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold),
            ),
                    ),
                  ),
          )
          : Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              child: const Text(
                "SKIP",
                style: TextStyle(fontSize: 18),
              ),
              onPressed: () {
                _controller.jumpToPage(2);
              },
            ),
            Row(
              children: List.generate(3, (index) => buildDot(index)),
            ),
            TextButton(
              child: const Text(
                "NEXT",
                style: TextStyle(fontSize: 18),
              ),
              onPressed: () {
                _controller.nextPage(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPage({required String image, required String title, required String description}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.network(image, height: 250),
        const SizedBox(height: 30),
        Text(
          title,
          style: const TextStyle(
              fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        const SizedBox(height: 15),
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, color: Colors.grey),
        ),
      ],
    );
  }

  Widget buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 5),
      width: _controller.hasClients && _controller.page == index ? 22 : 10,
      height: 10,
      decoration: BoxDecoration(
        color: _controller.hasClients && _controller.page == index
            ? Colors.blue
            : Colors.grey,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}