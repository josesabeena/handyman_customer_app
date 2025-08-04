import 'package:flutter/material.dart';
import 'package:handyman_technician_app/theme/colors.dart';

import '../theme/sizeConfig.dart';
import 'rating_stars.dart';
import 'title_widget.dart';

class TestimonialsSection extends StatefulWidget {
  const TestimonialsSection({Key? key}) : super(key: key);

  @override
  State<TestimonialsSection> createState() => _TestimonialsSectionState();
}

class _TestimonialsSectionState extends State<TestimonialsSection> {
  int _currentPage = 0;
  final PageController _pageController = PageController(viewportFraction: 0.88);

  final List<Map<String, dynamic>> testimonials = [
    {
      'text':
          'It was easy to book a photographer from the mobile app and the photographer was so professional and our day special.',
      'name': 'John Peter',
      'since': 'user since 2022',
      'image': 'https://randomuser.me/api/portraits/men/32.jpg',
      'stars': 5,
    },
    {
      'text':
          'Amazing experience! The photographer captured every moment perfectly. Highly recommended.',
      'name': 'Sarah Lee',
      'since': 'user since 2021',
      'image': 'https://randomuser.me/api/portraits/women/44.jpg',
      'stars': 5,
    },
    {
      'text':
          'Professional and friendly service. Booking was seamless and the results were fantastic.',
      'name': 'Michael Chen',
      'since': 'user since 2023',
      'image': 'https://randomuser.me/api/portraits/men/65.jpg',
      'stars': 4,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: (24)),

          /// Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TitleWidget(
              val: 'User Stories',
              color: AppColor.maincolor,
              fontSize: 14,
              fontFamily: 'PoppinsSemiBold',
              letterSpacing: 0,
            ),
          ),
          SizedBox(height: (24)),

          /// Subtitle
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: TitleWidget(
              val: 'What they have to\nsaid about us',
              fontSize: 20,
              fontFamily: 'PoppinsSemiBold',
              color: Colors.black,
              letterSpacing: 0,
            ),
          ),
          SizedBox(height: (20)),

          /// Testimonials PageView
          Center(
            child: SizedBox(
              height: (250),
              child: PageView.builder(
                controller: _pageController,
                itemCount: testimonials.length,
                onPageChanged: (index) {
                  if (_currentPage != index) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) {
                        setState(() {
                          _currentPage = index;
                        });
                      }
                    });
                  }
                },
                itemBuilder: (context, index) {
                  final t = testimonials[index];
                  final isCurrent = index == _currentPage;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(
                      horizontal: isCurrent ? 0 : 8,
                      vertical: isCurrent ? 0 : 12,
                    ),
                    child: Transform.scale(
                      scale: isCurrent ? 1.0 : 0.95,
                      child: Material(
                        elevation: isCurrent ? 8 : 2,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          width: 330,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.format_quote,
                                  color: AppColor.maincolor,
                                  size: 28,
                                ),
                                const SizedBox(height: 10),
                                TitleWidget(
                                  val: t['text'],
                                  fontSize: 15,
                                  color: Colors.black87,
                                  fontFamily: 'OpenSansRegular',
                                  letterSpacing: 0,
                                ),
                                const SizedBox(height: 18),
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 22,
                                      backgroundImage: NetworkImage(t['image']),
                                      backgroundColor: Colors.grey[200],
                                    ),

                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TitleWidget(
                                          val: t['name'],
                                          fontSize: 15,
                                          fontFamily: 'PoppinsSemiBold',
                                          color: Colors.black,
                                          letterSpacing: 0,
                                        ),
                                        TitleWidget(
                                          val: t['since'],
                                          fontSize: 12,
                                          color: Colors.grey,
                                          fontFamily: 'OpenSansRegular',
                                          letterSpacing: 0,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                RatingStars(rating: t['stars'], size: 22),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          SizedBox(height: (18)),

          /// Page Indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ...List.generate(
                testimonials.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: index == _currentPage ? 22 : 8,
                  decoration: BoxDecoration(
                    color: index == _currentPage
                        ? AppColor.maincolor
                        : Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              SizedBox(width: getProportionateScreenWidth(12)),
              Text(
                '${_currentPage + 1}/${testimonials.length}',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColor.maincolor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          SizedBox(height: (24)),
        ],
      ),
    );
  }
}
