import 'package:bloc/bloc.dart';
import 'package:electro_fix_application/features/home/data_layer/model/repair_post.dart';
import 'package:electro_fix_application/features/home/data_layer/repository/repository.dart';
import 'package:meta/meta.dart';

part 'repair_post_home_page_state.dart';

class RepairPostHomePageCubit extends Cubit<RepairPostHomePageState> {
  List<RepairPost> allFinalRepairPosts = [];
  final Repository repository;

  RepairPostHomePageCubit(this.repository) : super(RepairPostHomePageInitial());

  List<RepairPost> getAllRepairPosts() {
    repository.fetchAllRepairPosts().then((repairPosts) {
      emit(RepairPostHomePageLoaded(repairPosts));
      allFinalRepairPosts = repairPosts;
    });

    return allFinalRepairPosts;
  }
}
