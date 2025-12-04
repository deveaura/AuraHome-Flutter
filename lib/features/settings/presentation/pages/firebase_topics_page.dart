import 'package:aurahome/core/dependencies/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../shared/presentation/widgets/custom_text_form_field.dart';
import '../cubit/firebase_topics/firebase_topics_cubit.dart';

part '../widgets/firebase_topics/topic_input_section.dart';
part '../widgets/firebase_topics/topics_list_section.dart';

class FirebaseTopicsPage extends StatelessWidget {
  const FirebaseTopicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          FirebaseTopicsCubit(database: getIt(), notificationsService: getIt()),
      child: const _FirebaseTopicsContent(),
    );
  }
}

class _FirebaseTopicsContent extends StatefulWidget {
  const _FirebaseTopicsContent();

  @override
  State<_FirebaseTopicsContent> createState() => _FirebaseTopicsContentState();
}

class _FirebaseTopicsContentState extends State<_FirebaseTopicsContent> {
  final _topicController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<FirebaseTopicsCubit>().init();
  }

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.firebaseTopics,
          style: AppStyles.f20w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        shape: Border(
          bottom: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 1.r,
          ),
        ),
      ),
      body: BlocListener<FirebaseTopicsCubit, FirebaseTopicsState>(
        listener: (context, state) {
          state.maybeWhen(
            subscribeSuccess: () {
              _topicController.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppStrings.topicSubscribedSuccessfully),
                  backgroundColor: Colors.green,
                ),
              );
            },
            unsubscribeSuccess: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppStrings.topicUnsubscribedSuccessfully),
                  backgroundColor: Colors.green,
                ),
              );
            },
            deleteAllSuccess: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppStrings.allTopicsDeleted),
                  backgroundColor: Colors.green,
                ),
              );
            },
            topicAlreadyExists: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppStrings.topicAlreadyExists),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message), backgroundColor: Colors.red),
              );
            },
            orElse: () {},
          );
        },
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24.h,
              children: [
                _TopicInputSection(controller: _topicController),
                Expanded(child: _TopicsListSection()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
