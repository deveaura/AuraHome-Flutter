part of 'device_page.dart';

class TEPView extends StatelessWidget {
  const TEPView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'TEP View',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
