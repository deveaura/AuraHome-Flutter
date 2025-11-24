part of '../../pages/firebase_topics_page.dart';

class _TopicInputSection extends StatelessWidget {
  final TextEditingController controller;

  const _TopicInputSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12.h,
      children: [
        Text(
          AppStrings.topicName,
          style: AppStyles.f16w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        Row(
          spacing: 12.w,
          children: [
            Expanded(
              child: CustomTextFormField(
                hint: AppStrings.enterTopicName,
                controller: controller,
                onSubmitted: (_) => _handleAddTopic(context),
              ),
            ),
            BlocBuilder<FirebaseTopicsCubit, FirebaseTopicsState>(
              builder: (context, state) {
                final isLoading = state.maybeWhen(
                  subscribing: () => true,
                  orElse: () => false,
                );

                return ElevatedButton(
                  onPressed: isLoading ? null : () => _handleAddTopic(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 16.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: isLoading
                      ? SizedBox(
                          width: 20.w,
                          height: 20.h,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        )
                      : Text(AppStrings.add, style: AppStyles.f14w500),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  void _handleAddTopic(BuildContext context) {
    final topic = controller.text.trim();
    if (topic.isNotEmpty) {
      context.read<FirebaseTopicsCubit>().subscribeTopic(topic);
    }
  }
}
