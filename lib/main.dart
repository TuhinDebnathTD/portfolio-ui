import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

const Color kMainColor = Color(0xFFDF5532);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Portfolio UI',
          theme: ThemeData(
            primaryColor: kMainColor,
            colorScheme: ColorScheme.fromSeed(seedColor: kMainColor),
            scaffoldBackgroundColor: Colors.white,
            fontFamily: 'Roboto',
          ),
          home: const MainScreen(),
        );
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 1;

  // Different pages for bottom navigation bar
  final List<Widget> _pages = [
    const Center(
      child: Text(
        'Home',
        style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w400),
      ),
    ),
    const PortfolioScreen(),
    const Center(
      child: Text(
        'Input',
        style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w400),
      ),
    ),
    const Center(
      child: Text(
        'Profile (Empty)',
        style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w400),
      ),
    ),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: kMainColor,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder_outlined),
            activeIcon: Icon(Icons.folder),
            label: 'Portfolio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_outlined),
            activeIcon: Icon(Icons.edit),
            label: 'Input',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Static data for portfolio cards
  final List<String> imagePaths = [
    'assets/images/image_1.png',
    'assets/images/image_2.png',
    'assets/images/image_3.png',
    'assets/images/image_4.png',
    'assets/images/image_5.png',
  ];

  final List<String> titles = [
    'Kemampuan Merangkum Tulisan',
    'Kemampuan Merangkum Tulisan',
    'Kemampuan Merangkum Tulisan',
    'Kemampuan Merangkum Tulisan',
    'Kemampuan Merangkum Tulisan',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);

    // Listen to search input changes and filter results in real-time
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  // Filter project cards based on search query matching titles
  List<int> get filteredIndices {
    if (_searchQuery.isEmpty) {
      return List.generate(imagePaths.length, (index) => index);
    }
    return List.generate(imagePaths.length, (index) => index)
        .where((index) => titles[index].toLowerCase().contains(_searchQuery))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Portfolio',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
            fontSize: 20.sp,
            fontFamily: 'Roboto',
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: kMainColor),
        actions: [
          // Shopping bag icon button
          IconButton(
            icon: SvgPicture.asset(
              'assets/images/shopping_bag_icon.svg',
              width: 24.w,
              height: 24.h,
              colorFilter: const ColorFilter.mode(kMainColor, BlendMode.srcIn),
            ),
            onPressed: () {},
          ),

          // Notification bell icon button
          IconButton(
            icon: SvgPicture.asset(
              'assets/images/bell_icon.svg',
              width: 24.w,
              height: 24.h,
              colorFilter: const ColorFilter.mode(kMainColor, BlendMode.srcIn),
            ),
            onPressed: () {},
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: kMainColor,
          unselectedLabelColor: Colors.grey,
          indicatorColor: kMainColor,
          indicatorWeight: 2.5,
          labelStyle: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            fontFamily: 'Roboto',
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            fontFamily: 'Roboto',
          ),
          tabs: const [
            Tab(text: 'Project'),
            Tab(text: 'Saved'),
            Tab(text: 'Shared'),
            Tab(text: 'Achievement'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Project tab with search bar, scrollable list, and floating filter button
          Stack(
            children: [
              Column(
                children: [
                  // Search input field with icon on the right
                  Padding(
                    padding: EdgeInsets.all(16.w),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search a project',
                        hintStyle: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Roboto',
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.all(14.w),
                          child: SvgPicture.asset(
                            'assets/images/search_icon.svg',
                            width: 25.w,
                            height: 25.h,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding:
                        EdgeInsets.symmetric(vertical: 12.h, horizontal: 15.w),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),

                  // Scrollable list of project cards
                  Expanded(
                    child: filteredIndices.isEmpty
                        ? Center(
                      child: Text(
                        'No projects found',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.grey,
                        ),
                      ),
                    )
                        : ListView.builder(
                      padding: EdgeInsets.only(bottom: 80.h),
                      itemCount: filteredIndices.length,
                      itemBuilder: (context, index) {
                        final actualIndex = filteredIndices[index];
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 3,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                // Project thumbnail image
                                ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12.r),
                                    bottomLeft: Radius.circular(12.r),
                                  ),
                                  child: Image.asset(
                                    imagePaths[actualIndex],
                                    width: 90.w,
                                    height: 90.h,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                SizedBox(width: 12.w),

                                // Project details text
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        titles[actualIndex],
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(height: 5.h),
                                      Text(
                                        'BAHASA SUNDA',
                                        style: TextStyle(
                                          color: Colors.grey[700],
                                          fontSize: 12.sp,
                                        ),
                                      ),
                                      SizedBox(height: 3.h),
                                      Text(
                                        'Oleh Al-Baiqi Samaan',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 11.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Grade badge icon
                                Padding(
                                  padding: EdgeInsets.only(top: 35.h, right: 10.w),
                                  child: SizedBox(
                                    width: 50.w,
                                    height: 26.h,
                                    child: SvgPicture.asset(
                                      'assets/images/a_icon.svg',
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              // Floating filter button at the bottom center
              Positioned(
                bottom: 20.h,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      boxShadow: [
                        BoxShadow(
                          color: kMainColor.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.tune, color: Colors.white),
                      label: Text(
                        'Filter',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontFamily: 'Roboto',
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kMainColor,
                        padding: EdgeInsets.symmetric(
                          horizontal: 32.w,
                          vertical: 14.h,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Empty placeholder tabs
          const Center(
            child: Text(
              'Saved (Empty)',
              style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w400),
            ),
          ),
          const Center(
            child: Text(
              'Shared (Empty)',
              style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w400),
            ),
          ),
          const Center(
            child: Text(
              'Achievement (Empty)',
              style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
    );
  }
}