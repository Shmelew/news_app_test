import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/di/app_di.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../gen/assets.gen.dart';
import '../../../favorite_news/domain/entity/favorite_news_entity.dart';
import '../../data/models/news_model.dart';

class NewsDetailScreen extends StatefulWidget {
  NewsDetailScreen({super.key, required this.item});

  final NewsModel item;

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  bool isFavorite = false;

  @override
  void initState() {
    isFavorite = widget.item.isFavorite;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final item = widget.item;
    return Scaffold(
      backgroundColor: context.color.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Assets.icons.arrowBack.svg(),
                    ),
                    InkWell(
                      onTap: () {
                        AppDi.get<FavoriteNewsEntity>().add(
                          ToggleButton(item: item),
                        );
                        setState(() {
                          isFavorite = !isFavorite;
                        });
                      },
                      child:
                          isFavorite
                              ? Assets.icons.filledStar.svg()
                              : Assets.icons.star.svg(),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(item.title ?? '--', style: context.text.s33w700),
                Text(item.description ?? '--', style: context.text.s27w400),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.source?.name ?? '--',
                      style: context.text.s19w400,
                    ),
                    Text(
                      item.publishedAt != null
                          ? DateFormat('MM.dd.yyyy').format(item.publishedAt!)
                          : '--',
                      style: context.text.s19w400,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(27),
                  child: CachedNetworkImage(
                    fit: BoxFit.cover,
                    imageUrl: item.urlToImage ?? '',
                    width: width * 328 / 360,
                    height: height * 265 / 800,
                  ),
                ),
                const SizedBox(height: 18),
                Text(item.content ?? '--', style: context.text.s26w400),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
