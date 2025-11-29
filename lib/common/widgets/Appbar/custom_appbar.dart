import 'package:flutter/material.dart';

class UcAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<PopupMenuEntry>? menuItems;


  final dynamic showBackButton;

  const UcAppBar({
    super.key,
    required this.title,
    this.menuItems,
    this.showBackButton = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red, Colors.deepOrange],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (showBackButton)
              IconButton(
                icon: const Icon(Icons.arrow_back_outlined, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),

            // LEFT TITLE
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            // RIGHT MORE VERT ICON WITH POPUP MENU
            IconButton(
              icon: const Icon(
                Icons.more_vert,
                color: Colors.white,
                size: 26,
              ),
              onPressed: () {
                final RenderBox overlay =
                Overlay.of(context).context.findRenderObject() as RenderBox;

                showMenu(
                  context: context,
                  position: RelativeRect.fromLTRB(
                    overlay.size.width,
                    kToolbarHeight,
                    0,
                    0,
                  ),
                  items: menuItems!,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
