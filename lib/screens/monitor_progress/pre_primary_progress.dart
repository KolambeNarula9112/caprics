import 'package:flutter/material.dart';

class PrePrimaryProgress extends StatefulWidget {
  const PrePrimaryProgress({Key? key}) : super(key: key);

  @override
  State<PrePrimaryProgress> createState() => _PrePrimaryProgressState();
}

class _PrePrimaryProgressState extends State<PrePrimaryProgress> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 90,
            width: MediaQuery.of(context).size.width,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/appbgimg.png',
                ),
                fit: BoxFit.fill
              ),
            ),
            alignment: Alignment.bottomLeft,
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.chevron_left, color: Colors.black,),
                  onPressed: (){
                    Navigator.pop(context);
                  },
                ),
                const Text(
                  'Pre - Primary Progress',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  )
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
