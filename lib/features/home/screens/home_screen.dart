import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:propadya_app/common/widgets/custom_drop_down_button.dart';
import 'package:propadya_app/common/widgets/custom_image.dart';
import 'package:propadya_app/common/widgets/custom_text_field.dart';
import 'package:propadya_app/features/home/controller/home_controller.dart';
import 'package:propadya_app/features/home/screens/news_details_screen.dart';
import 'package:propadya_app/utils/app_color.dart';
import 'package:propadya_app/utils/dimensions.dart';
import 'package:propadya_app/utils/styles.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:timeago/timeago.dart' as rimonna;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    Get.find<HomeController>();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        Get.find<HomeController>().incrementNewsData();
        Get.find<HomeController>().getAllNewsData();
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: InkWell(
            onTap: () {},
            child: Icon(
              Icons.menu,
              size: 33,
            )),
        title: Text(
          "NeWs App",
          style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraLarge),
        ),
        actions: [
          GetBuilder<HomeController>(builder: (homeController) {
            return InkWell(
              child: Icon(
                Icons.search,
                size: 33,
              ),
              onTap: () {
                homeController.activeSearchButton();
              },
            );
          }),
          SizedBox(
            width: 16,
          )
        ],
      ),
      body: GetBuilder<HomeController>(builder: (homeController) {
        return SmartRefresher(
          enablePullDown: true,
          enablePullUp: false,
          header: WaterDropHeader(),
          controller: homeController.refreshController,
          onRefresh: homeController.onRefresh,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(Dimensions.paddingSizeDefault),
            child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    homeController.isSearch
                        ? Column(
                            children: [
                              CustomTextField(
                                hintText: "Search here",
                                controller: homeController.searchController,
                                prefixIcon: Icons.search,
                                onComplete: () {
                                  homeController.allNews.clear();
                                  homeController.getAllNewsData();
                                },
                              ),
                              SizedBox(
                                height: 12,
                              ),
                              CustomDropdownButton(
                                items: [
                                  "relevancy",
                                  "popularity",
                                  "publishedAt"
                                ],
                                hintText: "Filter",
                                onChanged: (value) {
                                  homeController.selectedFilterValue =
                                      value.toString();
                                  homeController.getFilterData();
                                },
                              ),
                            ],
                          )
                        : SizedBox(
                            height: 0,
                          ),
                    Container(
                      height: 200,
                    ),
                    Container(
                        child: Column(
                      children: [
                        ListView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: homeController.allNews.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            var data = homeController.allNews[index];
                            return InkWell(
                              onTap: () {
                                Get.to(NewsDetailsScreen(newsModel: data));
                              },
                              child: Card(
                                elevation: 2,
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Row(
                                    children: [
                                      CustomNetworkImage(
                                        image: "${data.urlToImage}",
                                        height: 100,
                                        width: 100,
                                      ),
                                      SizedBox(
                                        width: 12,
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "${data.title}",
                                              style: robotoBold,
                                            ),
                                            Text(
                                              "${data.content}",
                                              style: robotoMedium,
                                              maxLines: 2,
                                            ),
                                            Align(
                                              alignment: Alignment.centerRight,
                                              child: Text(
                                                "${rimonna.format(data.publishedAt!)}",
                                                style: robotoMedium.copyWith(
                                                    color: AppColors.primary),
                                              ),
                                            )
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        homeController.isLoading
                            ? Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 20),
                                child: CircularProgressIndicator(),
                              )
                            : SizedBox()
                      ],
                    ))
                  ],
                )),
          ),
        );
      }),
    );
  }
}
