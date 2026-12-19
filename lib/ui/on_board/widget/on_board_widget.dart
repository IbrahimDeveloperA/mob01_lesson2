import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mob01_lesson2/data/models/on_board_model.dart';
import 'package:mob01_lesson2/ui/widgets/base_button.dart';

class OnBoardWidget extends StatelessWidget {
  const OnBoardWidget({
    super.key,
    required this.onBoard,
    required this.onSkip,
    required this.onStart,
    required this.isFinish,
  });

  final OnBoardModel onBoard;
  final VoidCallback onSkip;
  final VoidCallback onStart;
  final bool isFinish;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.topRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 24, top: 16),
            child: Visibility(
              visible: !isFinish,
              child: InkWell(
                onTap: onSkip,
                child: Text(
                  'Пропустить',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff6C4DF6),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 86),
        Container(
          padding: EdgeInsets.all(44),
          decoration: BoxDecoration(
            color: Color(0xffEEEAFF),
            shape: BoxShape.circle,
          ),
          child: Container(
            padding: EdgeInsets.all(34),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(onBoard.icon),
          ),
        ),
        const SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 80),
          child: Text(
            onBoard.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Color(0xff1E1B3A),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            onBoard.desc,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Color(0xff6E6A86),
            ),
          ),
        ),
        Spacer(),
        BaseButton(title: isFinish ? 'Начать' : 'Далее', onTap: onStart),
        const SizedBox(height: 44),
      ],
    );
  }
}
