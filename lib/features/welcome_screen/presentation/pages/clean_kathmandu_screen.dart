import 'package:flutter/material.dart';
import 'package:mero_din_app/features/welcome_screen/data/models/slider_model.dart';
import 'package:mero_din_app/features/welcome_screen/data/repositories/slider_repo.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/widgets/kmc_notice_section.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/widgets/slider_widget.dart';

class CleanKathmanduScreen extends StatefulWidget {
  const CleanKathmanduScreen({super.key});

  @override
  State<CleanKathmanduScreen> createState() => _CleanKathmanduScreenState();
}

class _CleanKathmanduScreenState extends State<CleanKathmanduScreen> {
  late Future<List<SliderModel>> sliderFuture;

  @override
  void initState() {
    super.initState();
    sliderFuture = fetchSliders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(
                  // color: AppColor.primaryDarkColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      height: 140,
                      width: 110,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Image.asset(
                          "images/kmcLogo.png",
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        "काठमाडौँ महानगरपालिका फोहोर व्यवस्थापन प्रणाली",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "दिगो र आधुनिक प्रणाली विभाग",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              /// Slider Section
              FutureBuilder<List<SliderModel>>(
                future: sliderFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return const SizedBox();
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const SizedBox();
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        // child: SliderWidget(
                        //   sliders: snapshot.data!,
                        // ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),

              ///  Notice Section
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "सूचनाहरू",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "काठमाडौं महानगरपालिकाद्वारा प्रकाशित नवीनतम सूचनाहरू यहाँ उपलब्ध छन्।",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ),

              const NoticeSection(),

              const SizedBox(height: 40),

              ///  Feature Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  children: const [
                    FeatureCard(
                      icon: Icons.recycling,
                      title: "Recycle Simplified",
                    ),
                    FeatureCard(
                      icon: Icons.local_shipping,
                      title: "Sustainable",
                    ),
                    FeatureCard(
                      icon: Icons.favorite,
                      title: "Community Investment",
                    ),
                    FeatureCard(
                      icon: Icons.newspaper,
                      title: "News Release",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// Timeline Section
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Timeline",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: const [
                    TimeLine(
                      year: "1819",
                      title: "सफाई अड्डा",
                      description:
                          "सुरुमा सारसफाइ अड्डा (काठमाडौँ महानगरपालिका) को रूपमा स्थापना गरिएको। ",
                      isLeft: true,
                    ),
                    TimeLine(
                      year: "1981",
                      title: "स्रोत परिचालन केन्द्र",
                      description:
                          "काठमाडौँ उपत्यकाको जिम्मेवारी ठोस फोहर व्यवस्थापन तथा स्रोत परिचालन केन्द्रलाई हस्तान्तरण।",
                      isLeft: false,
                    ),
                    TimeLine(
                      year: "1986",
                      title: "गोकरण ल्याण्डफिल साइट",
                      description:
                          "गोकर्णा ल्यान्डफिल साइट सन् २००० सम्म सञ्चालनमा रह्यो।",
                      isLeft: true,
                    ),
                    TimeLine(
                      year: "1993",
                      title: "आर्थिक सहयोग",
                      description: "GT2 मार्फत आर्थिक सहयोग प्राप्त भयो",
                      isLeft: false,
                    ),
                    TimeLine(
                      year: "1994",
                      title: "बिष्णुमती शोभाभाग घाट",
                      description:
                          "बिष्णुमती नदी किनारको शोभाभाग घाटमा ल्यान्डफिल साइट विकास गरिएको।",
                      isLeft: true,
                    ),
                    TimeLine(
                      year: "2003",
                      title: "बागमती नदी किनार",
                      description:
                          "ठोस फोहरको अन्तिम व्यवस्थापनका लागि बागमती नदी किनार प्रयोग गरिएको।",
                      isLeft: false,
                    ),
                    TimeLine(
                      year: "2005",
                      title: "भ्याली–१",
                      description:
                          "२००५ जुन ५ मा सिसडोल छोटो–अवधि ल्यान्डफिल साइट सञ्चालनमा आएको।",
                      isLeft: true,
                    ),
                    TimeLine(
                      year: "2011",
                      title: "ठोस फोहर व्यवस्थापन ऐन",
                      description: "ठोस फोहर व्यवस्थापन ऐन लागू गरिएको।",
                      isLeft: false,
                    ),
                    TimeLine(
                      year: "2021",
                      title: "संरक्षण ऐन २०७७",
                      description:
                          "पर्यावरण तथा प्राकृतिक स्रोत संरक्षण ऐन कार्यान्वयनमा आएको।",
                      isLeft: true,
                    ),
                    TimeLine(
                      year: "2022",
                      title: "भ्याली–२",
                      description:
                          "२०२२ मे २४ मा सिसडोल बन्द भई बन्चरे डाँडा ल्यान्डफिल साइट सञ्चालनमा आएको।",
                      isLeft: false,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.green, Colors.teal],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.white),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class TimelineTile extends StatelessWidget {
  final String year;
  final String description;

  const TimelineTile({
    super.key,
    required this.year,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.green,
        child: Text(
          year,
          style: const TextStyle(fontSize: 10, color: Colors.white),
        ),
      ),
      title: Text(description),
    );
  }
}

class TimeLine extends StatelessWidget {
  final String year;
  final String title;
  final String description;
  final bool isLeft;

  const TimeLine({
    super.key,
    required this.year,
    required this.title,
    required this.description,
    required this.isLeft,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isLeft)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: _buildCard(),
                ),
              )
            else
              const Expanded(child: SizedBox()),

            // Center Line + Dot
            Column(
              children: [
                Expanded(
                  child: Container(width: 2, color: Colors.grey.shade400),
                ),
                Container(
                  width: 14,
                  height: 14,
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(
                  child: Container(width: 2, color: Colors.grey.shade400),
                ),
              ],
            ),

            if (!isLeft)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: _buildCard(),
                ),
              )
            else
              const Expanded(child: SizedBox()),
          ],
        ),
      ),
    );
  }

  Widget _buildCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            year,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
            softWrap: true,
          ),
        ],
      ),
    );
  }
}
