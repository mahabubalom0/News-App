import 'package:flutter/material.dart';
import 'package:propadya_app/common/widgets/custom_app_bar.dart';
import 'package:propadya_app/common/widgets/custom_image.dart';
import 'package:propadya_app/features/home/model/news_model.dart' show NewsModel;
import 'package:propadya_app/utils/app_color.dart' show AppColors;
import 'package:propadya_app/utils/dimensions.dart';
import 'package:propadya_app/utils/styles.dart';
import 'package:timeago/timeago.dart' as rimonna;
 
import 'package:url_launcher/url_launcher.dart';


class NewsDetailsScreen extends StatelessWidget {
    NewsDetailsScreen({super.key,required this.newsModel});
   final NewsModel newsModel;

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      appBar: AppBar(
        title: Text("${newsModel.title}"),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(Dimensions.paddingSizeDefault),
          child: Column(
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CustomNetworkImage(image: newsModel.urlToImage.toString())),
              SizedBox(height: 12,),
              Text("${newsModel.title}",style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),),
              SizedBox(height: 12,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("${newsModel.source!.name}"),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text("${rimonna.format(newsModel.publishedAt!)}",style: robotoMedium.copyWith(color: AppColors.primary),),
                  )
                ],
              ),
              InkWell(
                  onTap: (){
                    _launchInWebView(Uri.parse(newsModel.url!));
                  },
                  child: Text("${newsModel.url}")),
              SizedBox(height: 20,),
              InkWell(
                  onTap: (){
                    _makePhoneCall("423423423");
                  },
                  child: Text("${newsModel.description}"))
            ],
          ),
        ),
      ),
    );
  }

    Future<void> _launchInWebView(Uri url) async {
      if (!await launchUrl(url, mode: LaunchMode.inAppWebView)) {
        throw Exception('Could not launch $url');
      }
    }
    Future<void> _makePhoneCall(String phoneNumber) async {
      final Uri launchUri = Uri(
        scheme: 'tel',
        path: phoneNumber,
      );
      await launchUrl(launchUri);
    }

}
