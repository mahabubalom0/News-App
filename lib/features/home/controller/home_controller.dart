import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:propadya_app/common/widgets/custom_snackbar.dart';
import 'package:propadya_app/features/home/model/news_model.dart';

import 'package:propadya_app/features/home/repository/home_repository.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart' show RefreshController;

class HomeController extends GetxController implements GetxService {
  final HomeRepository homeRepository;

  HomeController({required this.homeRepository});



  TextEditingController _searchController=TextEditingController();
  TextEditingController get searchController=>_searchController;


  bool _isSearch=false;
  bool get isSearch=> _isSearch;

  activeSearchButton(){
    _isSearch=!_isSearch;
    update();
    print("$_isSearch");
  }



  bool _isLoading=false;
  bool get isLoading=> _isLoading;





  int _pageSize=10;
  int _page=1;


  List<NewsModel> _allNews=[];
  List<NewsModel> get allNews=>_allNews;

  //NewsModel _newsModel;
  //NewsModel get newsModel=>_newsModel;




  Future<void> getAllNewsData()async {
    _isLoading = true;
    update();
    Response response = await homeRepository.getAllNewsData(
      page: _page,
      pageSize: _pageSize,
      search: _searchController.text.isEmpty?"Sports":_searchController.text.toString(),
      sortBy: selectedFilterValue


    );
    if (response.statusCode == 200) {



      _allNews.addAll(response.body["articles"].map<NewsModel>((data) => NewsModel.fromJson(data)).toList());
    /*  for (var data in response.body["articles"]) {
        _allNews.add(NewsModel.fromJson(data));
      }*/
    }else{
      showCustomSnackBar("Something is Wring, pls Try again");
    }
    _isLoading=false;
    update();

  }

  incrementNewsData(){
    _page++;
    update();
  }

  String selectedFilterValue="publishedAt";


  getFilterData(){
    _page=1;
    _allNews=[];

    getAllNewsData();
  }

  void onRefresh() async{


    _searchController.clear();
    selectedFilterValue="publishedAt";
    getFilterData();
    refreshController.refreshCompleted();

  }
  RefreshController refreshController = RefreshController(initialRefresh: false);

  @override
  void onInit() {
    // TODO: implement onInit
    getAllNewsData();
    super.onInit();
  }

}