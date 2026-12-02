import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:elizarde_mobprog/constant.dart';
import 'package:elizarde_mobprog/widgets/custom_text.dart';
import 'package:elizarde_mobprog/widgets/custom_button.dart';
import 'package:elizarde_mobprog/widgets/custom_info.dart';
import 'package:elizarde_mobprog/widgets/post_card.dart';
import 'package:material_ui/material_ui.dart';
class ProfileScreen extends StatefulWidget {
 const ProfileScreen({super.key});
 @override
 State<ProfileScreen> createState() => _ProfileScreenState();
}
class _ProfileScreenState extends State<ProfileScreen> {
 @override
 Widget build(BuildContext context) {
   return DefaultTabController(
     length: 3,
     child: Container(
       color: Colors.white,
       child: SingleChildScrollView(
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Stack(
               clipBehavior: Clip.none,
               children: [
                 Container(
                   height: 200,
                   decoration: const BoxDecoration(
                     image: DecorationImage(
                       image: AssetImage(
                         'assets/images/mark_coverphoto.jpg',
                       ),
                       fit: BoxFit.cover,
                     ),
                   ),
                 ),
                 Positioned(
                   bottom: -50,
                   left: ScreenUtil().setWidth(20),
                   child: Stack(
                     alignment: Alignment.center,
                     children: [
                       CircleAvatar(
                         radius: ScreenUtil().setWidth(50),
                         backgroundImage: const AssetImage(
                           'assets/images/mark_avatar_final.jpg'
                         ),
                       ),
                       Positioned(
                         bottom: 0,
                         right: 0,
                         child: CircleAvatar(
                           radius: 15,
                           backgroundColor: Colors.grey[300],
                           child: const Icon(
                             Icons.camera_alt,
                             size: 16,
                             color: Colors.black,
                           ),
                         ),
                       ),
                     ],
                   ),
                 ),
               ],
             ),
             SizedBox(height: ScreenUtil().setHeight(55)),
             Padding(
               padding: EdgeInsets.symmetric(
                 horizontal: ScreenUtil().setWidth(20),
               ),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   CustomText(
                     text: 'Mark Justin Elizarde',
                     fontSize: ScreenUtil().setSp(15),
                     color: Colors.black,
                     fontWeight: FontWeight.bold,
                   ),
                   SizedBox(height: ScreenUtil().setHeight(10)),
                   Row(
                     children: [
                       CustomText(
                         text: '621',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.black,
                         fontWeight: FontWeight.bold,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(10)),
                       CustomText(
                         text: 'Followers',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.grey,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(5)),
                       Icon(
                         Icons.circle,
                         size: ScreenUtil().setSp(5),
                         color: Colors.grey,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(5)),
                       CustomText(
                         text: '122',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.black,
                         fontWeight: FontWeight.bold,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(10)),
                       CustomText(
                         text: 'Following',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.grey,
                       ),
                     ],
                   ),
                   SizedBox(height: ScreenUtil().setHeight(10)),
                   Row(
                     children: [
                       CustomButton(
                         buttonName: 'Follow',
                         onPressed: () {},
                       ),
                       SizedBox(width: ScreenUtil().setWidth(10)),
                       CustomButton(
                         buttonName: 'Message',
                         buttonType: 'outlined',
                         onPressed: () {},
                       ),
                     ],
                   ),
                   SizedBox(height: ScreenUtil().setHeight(10)),
                   TabBar(
                     indicatorColor: fbDarkPrimary,
                     tabs: [
                       Tab(
                         child: CustomText(
                           text: 'Posts',
                           fontSize: ScreenUtil().setSp(15),
                           color: Colors.black,
                         ),
                       ),
                       Tab(
                         child: CustomText(
                           text: 'About',
                           fontSize: ScreenUtil().setSp(15),
                           color: Colors.black,
                         ),
                       ),
                       Tab(
                         child: CustomText(
                           text: 'Photos',
                           fontSize: ScreenUtil().setSp(15),
                           color: Colors.black,
                         ),
                       ),
                     ],
                   ),
                   SizedBox(
                     height: 600,
                     child: TabBarView(
                       children: [
                         _posts(),
                         _about(),
                         _photos(),
                       ],
                     ),
                   ),
                 ],
               ),
             ),
           ],
         ),
       ),
     ),
   );
 }
 Widget _posts() {
   return ListView(
     padding: EdgeInsets.zero,
     children: const [
       PostCard(
         userName: 'Mark Justin Elizarde',
         postContent: 'Paldo!',
         date: 'Today at 10:30 AM',
         numOfLikes: 3,
         avatarPath: 'assets/images/mark_avatar_final.jpg',
       ),
       PostCard(
         userName: 'Mark Justin Elizarde',
         postContent: 'Back to december~',
         date: 'Yesterday at 3:45 PM',
         numOfLikes: 10,
         avatarPath: 'assets/images/mark_avatar_final.jpg',
       ),
       PostCard(
         userName: 'Mark Justin Elizarde',
         postContent: 'ang lamig sa room gagi',
         date: '2 days ago at 1:15 PM',
         numOfLikes: 5,
         avatarPath: 'assets/images/mark_avatar_final.jpg',
       ),
     ],
   );
 }
 Widget _about() {
 return Column(
   children: const [
     CustomInfo(
       name: 'Works',
       detail: 'For myself',
       description: 'Personal development',
       avatarPath: 'assets/images/mark_avatar_final.jpg',
     ),
     CustomInfo(
       name: 'Education',
       detail: 'BS Information Technology',
       description: 'Studies at National University',
       avatarPath: 'assets/images/mark_avatar_final.jpg',
     ),
     CustomInfo(
       name: 'Hobbies',
       detail: 'Watching',
       description: 'Watching while lying down',
       avatarPath: 'assets/images/mark_avatar_final.jpg',
     ),
   ],
 );
}
 Widget _photos() {
   return GridView.count(
     primary: false,
     padding: const EdgeInsets.all(20),
     crossAxisCount: 2,
     crossAxisSpacing: 10,
     mainAxisSpacing: 10,
     children: [
       Image.asset(
         'assets/images/mark_photos_one.jpg',
         fit: BoxFit.cover,
       ),
       Image.asset(
         'assets/images/mark_photos_two.jpg',
         fit: BoxFit.cover,
       ),
       Image.asset(
         'assets/images/mark_photos_three.jpg',
         fit: BoxFit.cover,
       ),
       Image.asset(
         'assets/images/mark_photos_four.jpg',
         fit: BoxFit.cover,
       ),
     ],
   );
 }
}