import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/models/user_data.dart';
import 'package:shopping_cart/services/app_provider.dart';
import 'package:shopping_cart/widgets/profile/profile_info_row.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    UserData? currentUserProfile = Provider.of<AppProvider>(
      context,
    ).currentUserData;
    return Container(
      decoration: BoxDecoration(color: const Color(0xFFF5A623)),
      child: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: Column(
                children: [
                  const Text(
                    'Your Profile',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Avatar
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.white,
                    child: const Icon(
                      Icons.person,
                      size: 54,
                      color: Color(0xFFAAAAAA),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    currentUserProfile?.email.split("@")[0] ?? 'Guest',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 28,
                ),
                child: Column(
                  children: [
                
                    ProfileInfoRow(
                      icon: Icons.person_outline,
                      label: 'Full Name',
                      value: currentUserProfile?.email.split("@")[0] ?? "NA",
                    ),
                    const Divider(height: 1, color: Color(0xFFEEEEEE)),
                    ProfileInfoRow(
                      icon: Icons.mail_outline,
                      label: 'Email Address',
                      value: currentUserProfile?.email ?? "NA",
                    ),
                    const Divider(height: 1, color: Color(0xFFEEEEEE)),
                    ProfileInfoRow(
                      icon: Icons.calendar_today_outlined,
                      label: 'Account Created',
                      value: currentUserProfile?.createdAt != null
                          ? DateFormat(
                              'dd-MM-yyyy',
                            ).format(currentUserProfile!.createdAt!)
                          : "N/A",
                    ),
                    const Divider(height: 1, color: Color(0xFFEEEEEE)),
                    ProfileInfoRow(
                      icon: Icons.access_time_outlined,
                      label: 'Last Update',
                      value: currentUserProfile?.updatedAt != null
                          ? DateFormat(
                              'dd-MM-yyyy  hh:mm a',
                            ).format(currentUserProfile!.updatedAt!)
                          : "N/A",
                    ),

                    const SizedBox(height: 32),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          249,
                          177,
                          63,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 14,
                        ),
                      ),
                      onPressed: () async {
                        final appProvider = Provider.of<AppProvider>(
                          context,
                          listen: false,
                        );
                        Navigator.pushReplacementNamed(context, "/login");
                        await appProvider.logout();
                      },
                      child: Text(
                        'Log Out',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
