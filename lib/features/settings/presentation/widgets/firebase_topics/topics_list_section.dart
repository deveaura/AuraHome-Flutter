part of '../../pages/firebase_topics_page.dart';

class _TopicsListSection extends StatelessWidget {
  const _TopicsListSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FirebaseTopicsCubit, FirebaseTopicsState>(
      builder: (context, state) {
        return state.maybeWhen(
          loaded: (topics) => _buildTopicsList(context, topics),
          orElse: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildTopicsList(BuildContext context, List<FirebaseTopicRow> topics) {
    if (topics.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 12.h,
          children: [
            Icon(
              LucideIcons.bell,
              size: 48.sp,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            Text(
              AppStrings.nothingToShow,
              style: AppStyles.f16w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12.h,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppStrings.subscribedTopics,
              style: AppStyles.f16w600.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            TextButton.icon(
              onPressed: () => _showDeleteAllDialog(context),
              icon: Icon(LucideIcons.trash2, size: 16.sp),
              label: Text(AppStrings.deleteAll),
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              ),
            ),
          ],
        ),
        Expanded(
          child: Material(
            clipBehavior: Clip.hardEdge,
            color: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
              side: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                width: 1.r,
              ),
            ),
            child: ListView.separated(
              itemCount: topics.length,
              separatorBuilder: (context, index) => Divider(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                thickness: 1.h,
                height: 1.h,
              ),
              itemBuilder: (context, index) {
                final topic = topics[index];
                return _TopicListItem(topic: topic);
              },
            ),
          ),
        ),
      ],
    );
  }

  void _showDeleteAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppStrings.deleteAll, style: AppStyles.f18w600),
        content: Text(
          AppStrings.unsubscribeAllConfirmation,
          style: AppStyles.f14w400,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<FirebaseTopicsCubit>().deleteAllTopics();
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(AppStrings.deleteAll),
          ),
        ],
      ),
    );
  }
}

class _TopicListItem extends StatelessWidget {
  final FirebaseTopicRow topic;

  const _TopicListItem({required this.topic});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      leading: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          LucideIcons.bell,
          size: 20.sp,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
      title: Text(
        topic.topicName,
        style: AppStyles.f16w600.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      subtitle: Text(
        '${AppStrings.subscribedAt} ${_formatDate(topic.subscribedAt)}',
        style: AppStyles.f12w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
        ),
      ),
      trailing: IconButton(
        onPressed: () => _showDeleteDialog(context),
        icon: Icon(LucideIcons.trash2, size: 20.sp, color: Colors.red),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} '
        '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppStrings.delete, style: AppStyles.f18w600),
        content: Text(
          AppStrings.unsubscribeConfirmation.replaceFirst(
            '{topic}',
            topic.topicName,
          ),
          style: AppStyles.f14w400,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<FirebaseTopicsCubit>().unsubscribeTopic(
                topic.topicName,
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(AppStrings.delete),
          ),
        ],
      ),
    );
  }
}
