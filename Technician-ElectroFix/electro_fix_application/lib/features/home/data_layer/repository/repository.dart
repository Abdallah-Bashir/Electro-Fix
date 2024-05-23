
import 'package:electro_fix_application/features/home/data_layer/model/repair_post.dart';
import 'package:electro_fix_application/features/home/data_layer/web_services/web_services.dart';

class Repository {
  final WebServices webServices;

  Repository(this.webServices);

  Future<List<RepairPost>> fetchAllRepairPosts() async {
    final repairPosts = await webServices.getAllRepairPosts();

    return repairPosts
        .map((repairpost) => RepairPost.fromJson(repairpost))
        .toList();
  }
}
