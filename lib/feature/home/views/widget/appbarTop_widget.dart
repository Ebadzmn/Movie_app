import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class appbarTop extends StatelessWidget {
  const appbarTop({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 25,
                  child: Icon(
                    Icons.person_2_outlined,
                    size: 40,
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello Smith',
                      style: GoogleFonts.montserrat(
                          textStyle: const TextStyle(
                              fontSize: 18, color: Colors.white)),
                    ),
                    Text(
                      'Let’s stream your favorite movie',
                      style: GoogleFonts.montserrat(
                          textStyle: const TextStyle(
                              fontSize: 12, color: Colors.white)),
                    ),
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 40,
              width: 40,
              decoration: const BoxDecoration(
                  color: Color(0xFF252836),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                      bottomRight: Radius.circular(10))),
              child: const Icon(
                Icons.favorite,
                size: 28,
                color: Colors.red,
              ),
            ),
          )
        ],
      ),
    );
  }
}
