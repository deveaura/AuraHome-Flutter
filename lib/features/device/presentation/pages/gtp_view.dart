part of 'device_page.dart';

class GTPView extends StatelessWidget {
  const GTPView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'GTP View',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
