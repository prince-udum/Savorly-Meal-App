import 'package:flutter/material.dart';
import 'package:savorly/screens/category_meals_screen.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final String id;
  final String imageUrl;
  final Color color;

  const CategoryItem({
    super.key,
    required this.title,
    required this.color,
    required this.imageUrl,
    required this.id,
  });

  void selectCategory(BuildContext context) {
    // Navigator.of(context).pushName(
    //   MaterialPageRoute(
    //     builder: (_) {
    //       return CategoryMealsScreen(categoryTitle: title, categoryId: id);
    //     },
    //   ),
    // );

    Navigator.of(context).pushNamed(
      CategoryMealsScreen.routeName,
      arguments: {'id': id, 'title': title},
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        selectCategory(context);
      },
      splashColor: Theme.of(context).primaryColor,
      child: Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          Image.asset(imageUrl, width: double.infinity),
          Container(
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withValues(alpha: 0.7), color],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Text(title, style: TextStyle(color: Colors.white)),
          // Container(
          //   padding: const EdgeInsets.all(10),
          //   decoration: BoxDecoration(
          //     gradient: LinearGradient(
          //       colors: [color.withValues(alpha: 0.7), color],
          //       begin: Alignment.topLeft,
          //       end: Alignment.bottomRight,
          //     ),
          //     borderRadius: BorderRadius.circular(15),
          //   ),
          //   child: Stack(
          //     children: [
          //       Image.asset(imageUrl, width: double.infinity),
          //       Text(title),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}
