import 'package:flutter/material.dart';
import 'package:safety_app/presentation/home/widgets/alert_card.dart';
import 'package:safety_app/presentation/home/widgets/filter_buttons.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> _filters = ['All', 'Recent', "Active", "Resolved"];

  String _selectedFilter = 'All';

  void _onSelectedFilter(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
    // context.read<MessageProvider>().filterConversations(
    //   filter,
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Padding(
            //   padding: const EdgeInsets.only(
            //     top: 24,
            //     left: 24,
            //     right: 24,
            //     bottom: 12,
            //   ),
            //   child: ProfileHeader(),
            // ),
            SizedBox(height: 48),
            FilterButtons(
              filters: _filters,
              onSelected: _onSelectedFilter,
              selectedFilter: _selectedFilter,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),

                itemBuilder: (context, index) =>
                    Column(children: [AlertCard(), SizedBox(height: 24)]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
