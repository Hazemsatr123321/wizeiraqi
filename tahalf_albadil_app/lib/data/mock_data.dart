import 'package:tahalf_albadil_app/models/candidate_model.dart';
import 'package:tahalf_albadil_app/models/video_model.dart';
import 'package:tahalf_albadil_app/models/news_model.dart';

final List<Candidate> mockCandidates = [
  Candidate(
    name: 'أحمد العبادي',
    biography: 'سياسي عراقي مخضرم، شغل عدة مناصب وزارية. معروف بنزاهته وحرصه على مصالح الشعب.',
    photoUrl: 'https://picsum.photos/seed/ahmed/200/300',
  ),
  Candidate(
    name: 'فاطمة الجنابي',
    biography: 'ناشطة مدنية وحقوقية، لها إسهامات كبيرة في مجال تمكين المرأة والدفاع عن حقوق الإنسان.',
    photoUrl: 'https://picsum.photos/seed/fatima/200/300',
  ),
  Candidate(
    name: 'علي التميمي',
    biography: 'أستاذ جامعي وخبير اقتصادي، له رؤية واضحة لإصلاح الاقتصاد العراقي وتحقيق التنمية المستدامة.',
    photoUrl: 'https://picsum.photos/seed/ali/200/300',
  ),
  Candidate(
    name: 'زينب الشمري',
    biography: 'طبيبة وقيادية مجتمعية، أسست العديد من المبادرات الصحية لخدمة المناطق المحرومة.',
    photoUrl: 'https://picsum.photos/seed/zainab/200/300',
  ),
];

final List<Video> mockVideos = [
  Video(
    title: 'كلمة مرشحنا أحمد العبادي',
    videoUrl: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ', // Placeholder
    thumbnailUrl: 'https://picsum.photos/seed/video1/400/200',
  ),
  Video(
    title: 'مقابلة مع مرشحتنا فاطمة الجنابي',
    videoUrl: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ', // Placeholder
    thumbnailUrl: 'https://picsum.photos/seed/video2/400/200',
  ),
  Video(
    title: 'علي التميمي يتحدث عن رؤيته الاقتصادية',
    videoUrl: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ', // Placeholder
    thumbnailUrl: 'https://picsum.photos/seed/video3/400/200',
  ),
  Video(
    title: 'زينب الشمري في حوار عن مستقبل الصحة في العراق',
    videoUrl: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ', // Placeholder
    thumbnailUrl: 'https://picsum.photos/seed/video4/400/200',
  ),
];

final List<NewsArticle> mockNews = [
  NewsArticle(
    title: 'تحالف البديل يعقد مؤتمره الصحفي الأول',
    content: 'عقد تحالف البديل مؤتمره الصحفي الأول يوم أمس، بحضور عدد كبير من وسائل الإعلام. وتحدث قادة التحالف عن رؤيتهم لمستقبل العراق، مؤكدين على ضرورة التغيير والإصلاح.',
    date: '2025-09-14',
    imageUrl: 'https://picsum.photos/seed/news1/400/200',
  ),
  NewsArticle(
    title: 'جولة ميدانية لمرشحي التحالف في بغداد',
    content: 'قام عدد من مرشحي تحالف البديل بجولة ميدانية في أسواق وشوارع بغداد، للاستماع إلى هموم المواطنين والتعرف على مشاكلهم عن قرب.',
    date: '2025-09-13',
    imageUrl: 'https://picsum.photos/seed/news2/400/200',
  ),
  NewsArticle(
    title: 'التحالف يطلق حملته الانتخابية رسمياً',
    content: 'أطلق تحالف البديل حملته الانتخابية رسمياً من ساحة التحرير في بغداد، وسط حشد جماهيري كبير. وتعهد التحالف بالعمل من أجل عراق حر ومستقل.',
    date: '2025-09-12',
    imageUrl: 'https://picsum.photos/seed/news3/400/200',
  ),
];
