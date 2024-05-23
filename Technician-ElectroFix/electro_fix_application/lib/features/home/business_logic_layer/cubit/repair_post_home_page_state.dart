part of 'repair_post_home_page_cubit.dart';

@immutable
sealed class RepairPostHomePageState {}

final class RepairPostHomePageInitial extends RepairPostHomePageState {}

final class RepairPostHomePageLoaded extends RepairPostHomePageState {
  final List<RepairPost> finalRepairPosts;

  RepairPostHomePageLoaded(this.finalRepairPosts);
}
