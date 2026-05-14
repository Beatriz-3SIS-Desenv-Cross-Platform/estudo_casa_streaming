import 'package:filmesstreaming/ui/components/app_logo.dart';
import 'package:flutter/material.dart';

class StreamingTopBar extends StatelessWidget 
implements PreferredSizeWidget{

  final List<Widget>? actions;

  const StreamingTopBar({super.key, this.actions});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.background,
      elevation: 0,
      title: const AppLogo(),
      actions: actions,
    );
  }
    @override
    Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}