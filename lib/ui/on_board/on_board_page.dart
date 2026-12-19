import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mob01_lesson2/data/models/on_board_model.dart';
import 'package:mob01_lesson2/router/app_router.gr.dart';
import 'package:mob01_lesson2/ui/on_board/widget/on_board_widget.dart';

@RoutePage()
class OnBoardPage extends StatefulWidget {
  const OnBoardPage({super.key});

  @override
  State<OnBoardPage> createState() => _OnBoardPageState();
}

class _OnBoardPageState extends State<OnBoardPage> {
  final PageController _pageController = PageController();
  List<OnBoardModel> listOnBoard = [
    OnBoardModel(
      title: 'Все задачи в одном месте',
      desc: 'Записывайте дела, покупки и планы — больше ничего не забудете',
      icon: 'assets/icons/ic_list.svg',
    ),
    OnBoardModel(
      title: 'Отмечайте выполненное',
      desc: 'Нажмите на задачу, чтобы открыть подробности, или удалите её, когда она больше не нужна',
      icon: 'assets/icons/ic_list.svg',
    ),
    OnBoardModel(
      title: 'Начните планировать',
      desc:
          'Добавьте первую задачу кнопкой + и следите, как растёт ваш прогресс',
      icon: 'assets/icons/ic_list.svg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f4ff),
      body: SafeArea(
        child: PageView.builder(
          controller: _pageController,
          itemCount: listOnBoard.length,
          itemBuilder: (context, index) {
            final bool isVisible = listOnBoard.length == index + 1;
            return OnBoardWidget(
              isFinish: isVisible,
              onStart: () {
                if (isVisible) {
                  context.replaceRoute(MainRoute());
                } else {
                  _pageController.animateToPage(
                    index + 1,
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  );
                }
              },
              onSkip: () {
                if (!isVisible) {
                  _pageController.animateToPage(
                    listOnBoard.length,
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  );
                }
              },
              onBoard: listOnBoard[index],
            );
          },
        ),
      ),
    );
  }
}
