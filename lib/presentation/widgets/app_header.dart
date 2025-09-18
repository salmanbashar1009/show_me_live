import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {

  const AppHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: const DecorationImage(
                image: AssetImage('assets/images/logo.png'),
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(25),
              ),
              child: TextFormField(
                style: const TextStyle(color: Colors.white, fontSize: 14),
                cursorColor: Colors.grey,
                decoration: InputDecoration(
                  hintText: 'Search by City, State, Zip',
                  contentPadding: const EdgeInsets.only(top: 16),
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                  icon: const Icon(Icons.search, color: Colors.grey, size: 20),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: GestureDetector(
                      onTap: (){},
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle
                        ),
                        child: const Icon(Icons.tune, color: Colors.white, size: 16),
                      ),
                    ),
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
