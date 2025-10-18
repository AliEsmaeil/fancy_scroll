import 'package:flutter/material.dart';
import 'package:scroll/category_list.dart';

class MealsScreen extends StatefulWidget {
  /// the above tabs like : توابع . خضروات . صوصات
  final List<String> tabs;

  /// the corresponding list to every tab such as خضروات : [tomato,potatoes, cucumber] each is a widget
  final List<List<Widget>> correspondingLists;

  /// how many pixels does a choice widget like tomato allocate on screen (100px, 120.h px) got it!
  /// (all elements must be of the same widget to have the same height)
  final int itemExtent;

  const MealsScreen({
    super.key,
    required this.tabs,
    required this.correspondingLists,
    required this.itemExtent,
  });

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  int selectedIndex = 0;
  ScrollController tabController = ScrollController();
  ScrollController mealsController = ScrollController();

  bool isProgrammaticScroll = false;

  late List<double> categoryOffsets;
  @override
  void initState() {
    super.initState();

    mealsController.addListener(_onCategoriesScroll);
  }
  @override
  void didChangeDependencies(){
    super.didChangeDependencies();
    _calculateOffsets();
  }

  void _calculateOffsets() {
    categoryOffsets = [];

    // total height of all slivers above the list
    final double sliversHeight =
        200 + // expanded hero area
            60 +  // shop info
            35;   // tab bar visible area (10 actual + inner padding)

    double offset = sliversHeight;
    for (var list in widget.correspondingLists) {
      categoryOffsets.add(offset);
      offset += list.length * widget.itemExtent + 68;
    }
  }


  void _onCategoriesScroll() {

    if(isProgrammaticScroll) return;

    final offset = mealsController.offset;

    for (int i = 0; i < categoryOffsets.length; i++) {
      final start = categoryOffsets[i];
      final end = i == categoryOffsets.length - 1
          ? double.infinity
          : categoryOffsets[i + 1];
      if (offset >= start && offset < end && selectedIndex != i) {
        setState(() => selectedIndex = i);
        scrollTabToCenter(i);
        break;
      }
    }
  }

  void onTapSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
    scrollTabToCenter(index);
    scrollMealsToSelectedTab(index);
  }

  void scrollTabToCenter(int index) {
    double offset =
        (index * 110.0) - (MediaQuery.of(context).size.width / 2) + 50;
    tabController.animateTo(
      offset.clamp(0, tabController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void scrollMealsToSelectedTab(int index) async{
    isProgrammaticScroll = true;
    // collapsed height total (first pinned + tab bar)
    final double collapsedSliversHeight = kToolbarHeight + 10;

    double offset = collapsedSliversHeight;
    for (int i = 0; i < index; i++) {
      offset += widget.correspondingLists[i].length * widget.itemExtent + 68;
    }

    await mealsController.animateTo(
      offset.clamp(0, mealsController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
    isProgrammaticScroll = false;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: CustomScrollView(
          controller: mealsController,
          slivers: [

            SliverAppBar(
              pinned: true,
              backgroundColor: Colors.white,
              scrolledUnderElevation: 0,
              stretch: true,

              expandedHeight: 200,
              //collapsedHeight: kToolbarHeight,
              leading: Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: (){},
                  icon:Icon(Icons.arrow_back),
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.grey.shade100),
                  ),
                ),
              ),
              flexibleSpace: LayoutBuilder(
                builder:(context,constraints){

                  final double collapseRatio = (constraints.maxHeight - kToolbarHeight) / (200 - kToolbarHeight);
                  // 200 = expandedHeight
                  final double opacity = 1 - collapseRatio.clamp(0, 1);
                  final double expandOpacity = collapseRatio.clamp(0.0, 1.0);
                  final double collapseOpacity = 1 - expandOpacity;

                  return FlexibleSpaceBar(
                      background: AnimatedOpacity(
                        opacity: expandOpacity,
                        duration: Duration(milliseconds: 400),
                        child: Stack(
                          fit: StackFit.expand,
                          alignment: Alignment.bottomRight,
                          children: [
                            Image.network('https://picsum.photos/800/400?grayscale', fit: BoxFit.cover,),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              left: 0,
                              height: 75,
                              child: Container(

                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(20))
                                ),
                              ),
                            ),
                            Positioned(
                              right: 25,
                              bottom: 37,
                              width: 75,
                              height: 75,
                              child: Container(
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.black26,
                                          spreadRadius: 1,
                                          offset: Offset(0,1),
                                          blurRadius: 20
                                      )
                                    ]
                                ),
                                child: Image.network('https://picsum.photos/800/400?grayscale', fit: BoxFit.cover,),
                              ),
                            ),
                            Align(
                                alignment: Alignment.bottomCenter,
                                child: AnimatedOpacity(
                                  duration: const Duration(milliseconds: 200),
                                  opacity: opacity,
                                  child: const Text(
                                    'نكهة زمان',
                                  ),
                                )),
                          ],
                        ),
                      ),
                    centerTitle: true,
                    titlePadding: const EdgeInsets.only(bottom: 8),
                    title: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: collapseOpacity, // 👈 title appears only when collapsed
                      child: const Text(
                        'نكهة زمان',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  );
                } ,
              ),
            ),

            SliverAppBar(
              pinned: false,
              expandedHeight: 60,
              flexibleSpace: FlexibleSpaceBar(
                background: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     // SizedBox(height: 15,),
                      Text('نكهة زمان'),
                      Row(
                        spacing: 10,
                        children: [
                          Icon(Icons.location_on),
                          Text('5 km'),
                          Icon(Icons.timer),
                          Text('الحد الادنى ....')
                        ],
                      )
                    ],
                  ),
                ),
              ),
                backgroundColor: Colors.white,
              //title: ,
            ),

            SliverAppBar(
              pinned: true,
              toolbarHeight: 10,
              collapsedHeight: 10,
              expandedHeight: 10,
              flexibleSpace: FlexibleSpaceBar(
                background: SizedBox(
                  height: 35,
                  child: ListView.separated(
                    controller: tabController,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical:  5),
                    itemBuilder: (context,index)=>SizedBox(
                      // all tabs must be of the same width
                      width: 100,
                      child: FilledButton(
                        onPressed: (){
                          onTapSelected(index);
                        },
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(selectedIndex == index ? Colors.blue: Colors.grey.shade100),
                          foregroundColor: WidgetStatePropertyAll(selectedIndex == index ? Colors.white: Colors.grey),
                          shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))),
                        ),
                        child: Text(widget.tabs[index],),
                      ),
                    ),
                    separatorBuilder:(context,index)=> SizedBox(width: 5,),
                    itemCount: widget.tabs.length,
                  ),
                ),
              ),
              backgroundColor: Colors.white,
              scrolledUnderElevation: 0,
            ),

            SliverToBoxAdapter(
              child: Column(
                children: [
                  for(int i = 0 ; i < widget.tabs.length ; i++)
                    CategoryList(title: widget.tabs[i], meals: widget.correspondingLists[i]),

                  SizedBox(height: 50,),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
