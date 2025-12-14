part of 'device_page.dart';

class DGPView extends StatelessWidget {
  const DGPView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'DGP View',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
