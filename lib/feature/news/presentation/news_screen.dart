import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/app_di.dart';
import '../../../core/theme/theme_extensions.dart';
import '../../../gen/assets.gen.dart';
import '../../widgets/text_fields/app_text_field.dart';
import '../domain/entity/news_entity.dart';
import 'widgets/news_builder.dart';
import 'widgets/news_card.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  List<String> categories = [
    'all',
    'business',
    'entertainment',
    'general',
    'health',
    'science',
    'sports',
    'technology',
  ];

  String chosenCategory = 'all';
  TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 19),
              child: AppTextField(
                hintText: 'enter',
                suffixIconPath: Assets.icons.search.path,
                borderRadius: 20,
                controller: controller,
                onChanged: (value) {
                  AppDi.get<NewsEntity>().add(
                    FetchData(keywords: value, category: chosenCategory),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.only(left: 12, right: 19),
                child: Row(
                  children: [
                    ...categories.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(left: 7),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              chosenCategory = e;
                            });
                            AppDi.get<NewsEntity>().add(
                              FetchData(
                                keywords: controller.text,
                                category:
                                    chosenCategory == 'all'
                                        ? null
                                        : chosenCategory,
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 24,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              color:
                                  chosenCategory == e
                                      ? context.color.primary
                                      : context.color.background2,
                            ),
                            child: Text(
                              e,
                              style: context.text.s17w400.copyWith(
                                color: context.color.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Expanded(
              child: NewsBuilder(
                onError:
                    () => AppDi.get<NewsEntity>().add(
                      FetchData(category: chosenCategory),
                    ),
                builder:
                    (state) => ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 19),
                      itemCount: state.data?.news?.length ?? 0,
                      separatorBuilder:
                          (context, index) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final item = state.data?.news?[index];
                        return InkWell(
                          onTap:
                              () => context.pushNamed('/detail', extra: item),
                          child: NewsCard(item: item!),
                        );
                      },
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
