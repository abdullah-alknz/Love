import 'package:flutter/material.dart';
import 'package:love/heart.dart';

class Home extends StatefulWidget {
  const new({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          HeartRainBackground(child: Container()),
          Scaffold(
            backgroundColor:  const Color.fromARGB(54, 180, 6, 73),

            body: SafeArea(child: Center(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("🫰🏻" ,style: TextStyle(fontSize: 100),),
                  ),
                 Container(
                      width: MediaQuery.of(context).size.width*0.9,
                      padding: EdgeInsets.symmetric(vertical: 20 ,horizontal: 10),
                      decoration: BoxDecoration(
                     //   color: Colors.amber,
                        border: Border.all(color: Colors.black , width: 3),
                        borderRadius: BorderRadius.circular(50)
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("مش عارف أوصفلك قد إيه وجودك في حياتي بقى مهم بالنسبالي، بس كل اللي أعرفه إنك بقيتي أجمل جزء في يومي، والشخص اللي مجرد كلامه بيقدر يغيّر مزاجي ويخليني مبسوط. ❤️ بحب كل حاجة فيكي، بحب ضحكتك اللي بتنسيني أي حاجة مضايقاني، وبحب كلامك واهتمامك وتفاصيلك الصغيرة اللي يمكن إنتِ مش واخدة بالك منها، لكنها بالنسبالي بالدنيا كلها. بحب إحساسي وأنا معاكي، وبحب إنك مختلفة عن أي حد، وإن ليكي مكانة جوايا مش شبه مكانة أي شخص تاني. 🥹 نفسي أفضل دايمًا قريب منك، أشاركك كل لحظة حلوة، وأكون أول شخص تلجأي له لما تكوني محتاجة حد يسمعك، وأكون سبب في ابتسامتك حتى لو يومك كان صعب. مش عايز الأيام تعدّي من غير ما تعرفي إنك غالية عندي قد إيه، وإن وجودك مش حاجة عادية بالنسبالي. ولو سألتيني إيه أكتر حاجة بتمناها، هقولك إني أشوفك مبسوطة، وأفضل أشوف الضحكة اللي بحبها، ونفضل نخلق ذكريات حلوة مع بعض. يمكن الكلام مهما طال مش هيقدر يوصف اللي جوايا، لكن الحقيقة الوحيدة اللي متأكد منها إن قلبي اختارك، وإن كل يوم بيعدّي بيخليني أحبك أكتر. \n ❤️🫂", textAlign: TextAlign.center,style: TextStyle(fontSize: 17),)
                        ],
                      ),
                    ),
                  
                ],
              )),
            )),
          ),
        ],
      ),
    );
  }
}

