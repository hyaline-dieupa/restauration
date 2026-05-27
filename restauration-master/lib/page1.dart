import 'package:flutter/material.dart';
import 'package:p0/page2.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 184, 93, 2),
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).size.height * 0.1,
          left: 0,
          right: 0,
          child: Transform.rotate(
            angle: 0.3,
            child: Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.9,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 33, 32, 50),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.lerp(
                    const Radius.elliptical(800, 400),
                    const Radius.elliptical(0, 800),
                    0.5,
                  )!,
                ),
              ),
            ),
          ),
        ),
        //
        Positioned(
          top: MediaQuery.of(context).size.height * 0.11,
          left: 0,
          right: 0,
          child: Transform.rotate(
            angle: 0.3,
            child: Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.95,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.lerp(
                    const Radius.elliptical(800, 400),
                    const Radius.elliptical(0, 800),
                    0.5,
                  )!,
                ),
                border: const Border(
                    left: BorderSide(
                      color: Colors.white,
                      width: 1,
                    ),
                    top: BorderSide(
                      color: Colors.white,
                      width: 1,
                    )),
              ),
            ),
          ),
        ),
        //
        Positioned(
          top: 60,
          left: 0,
          right: 0,
          child: Container(
            width: double.infinity,
            height: 350,
            decoration: const BoxDecoration(
                image: DecorationImage(
              image: AssetImage("assets/logo.png"),
              fit: BoxFit.fitHeight,
            )),
          ),
        ),
        //
        Positioned(
          top: MediaQuery.of(context).size.height * 0.58,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.only(left: 20, right: 20),
            color: const Color.fromARGB(255, 33, 32, 50),
            width: double.infinity,
            height: MediaQuery.of(context).size.height / 2,
            //
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "Cooking Experience Like a Chef",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        height: 1.25,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.none),
                  ),
                ),
                //
                const Text(
                  "Let's make a delicious dish with the best recipe for the family",
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                      height: 1.5,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.none),
                ),
                //
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Badge(
                          label: Text("  "),
                          backgroundColor: Color.fromARGB(255, 98, 78, 59),
                        ),
                        SizedBox(width: 5),
                        //
                        Badge(
                          label: Text("      "),
                          backgroundColor: Color.fromARGB(255, 210, 107, 3),
                        ),
                        //
                        SizedBox(width: 5),
                        Badge(
                          label: Text("  "),
                          backgroundColor: Color.fromARGB(255, 98, 78, 59),
                        )
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Page2()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 210, 107, 3),
                      ),
                      child: const Text(
                        "Next",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 60)
              ],
            ),
          ),
        ),
      ],
    );
  }
}
