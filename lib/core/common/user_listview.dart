import 'package:faultline/models/users_model.dart';
import 'package:material_ui/material_ui.dart';

class UserListView extends StatelessWidget {
  const new({super.key, required this.lstUsers});

  final List<Users> lstUsers;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: lstUsers.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.person),
          title: Text(lstUsers[index].email),
          subtitle: Text(lstUsers[index].city),
          trailing: IconButton(
            onPressed: () {},
            icon: Icon(Icons.delete_forever),
          ),
        );
      },
    );
  }
}
