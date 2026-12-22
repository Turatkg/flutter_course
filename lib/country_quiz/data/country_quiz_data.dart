import '../models/continent_model.dart';
import '../models/quiz_question_model.dart';

/// Континенттер жана алардын борбор шаарларынын маалымат базасы.
/// Азырынча Europe (10 өлкө) жана Africa (10 өлкө) кошулду;
/// калган континенттердин сүрөттөрү assets'ке кошулганда ушул тизмеге улантылат.
class CountryQuizData {
  static const List<QuizQuestionModel> europeQuestions = [
    QuizQuestionModel(
      capital: 'London',
      correctCountry: 'United Kingdom',
      imagePath: 'assets/country_quiz/coutries/europe/UK_London.jpg',
    ),
    QuizQuestionModel(
      capital: 'Paris',
      correctCountry: 'France',
      imagePath: 'assets/country_quiz/coutries/europe/France_Paris.jpg',
    ),
    QuizQuestionModel(
      capital: 'Berlin',
      correctCountry: 'Germany',
      imagePath: 'assets/country_quiz/coutries/europe/Germay_Berlin.jpg',
    ),
    QuizQuestionModel(
      capital: 'Rome',
      correctCountry: 'Italy',
      imagePath: 'assets/country_quiz/coutries/europe/Italy_Rome.jpg',
    ),
    QuizQuestionModel(
      capital: 'Madrid',
      correctCountry: 'Spain',
      imagePath: 'assets/country_quiz/coutries/europe/Madrid_Spain.jpg',
    ),
    QuizQuestionModel(
      capital: 'Lisbon',
      correctCountry: 'Portugal',
      imagePath: 'assets/country_quiz/coutries/europe/Lisbon_Portugal.jpg',
    ),
    QuizQuestionModel(
      capital: 'Vienna',
      correctCountry: 'Austria',
      imagePath: 'assets/country_quiz/coutries/europe/Austria_Vienna.jpg',
    ),
    QuizQuestionModel(
      capital: 'Athens',
      correctCountry: 'Greece',
      imagePath: 'assets/country_quiz/coutries/europe/Greece_Athens.jpg',
    ),
    QuizQuestionModel(
      capital: 'Amsterdam',
      correctCountry: 'Netherlands',
      imagePath: 'assets/country_quiz/coutries/europe/Nederlands_Amsterdam.jpg',
    ),
    QuizQuestionModel(
      capital: 'Prague',
      correctCountry: 'Czech Republic',
      imagePath: 'assets/country_quiz/coutries/europe/CzechRepublic_Praga.jpg',
    ),
  ];

  static const List<QuizQuestionModel> africaQuestions = [
    QuizQuestionModel(
      capital: 'Cairo',
      correctCountry: 'Egypt',
      imagePath: 'assets/country_quiz/coutries/africa/egypt_cairo.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Nairobi',
      correctCountry: 'Kenya',
      imagePath: 'assets/country_quiz/coutries/africa/kenya_nairobi.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Abuja',
      correctCountry: 'Nigeria',
      imagePath: 'assets/country_quiz/coutries/africa/nigeria_abuja.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Rabat',
      correctCountry: 'Morocco',
      imagePath: 'assets/country_quiz/coutries/africa/morocco_rabat.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Algiers',
      correctCountry: 'Algeria',
      imagePath: 'assets/country_quiz/coutries/africa/algeria_algir.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Addis Ababa',
      correctCountry: 'Ethiopia',
      imagePath: 'assets/country_quiz/coutries/africa/ethiopia_ababa.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Dodoma',
      correctCountry: 'Tanzania',
      imagePath: 'assets/country_quiz/coutries/africa/tanzania_dodoma.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Dakar',
      correctCountry: 'Senegal',
      imagePath: 'assets/country_quiz/coutries/africa/senegal_dakar.jpg',
    ),
    QuizQuestionModel(
      capital: 'Lusaka',
      correctCountry: 'Zambia',
      imagePath: 'assets/country_quiz/coutries/africa/zambia_Lusaka.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Antananarivo',
      correctCountry: 'Madagascar',
      imagePath:
          'assets/country_quiz/coutries/africa/madagascar_antananrivo.jpeg',
    ),
  ];

  static const List<QuizQuestionModel> asiaQuestions = [
    QuizQuestionModel(
      capital: 'Bishkek',
      correctCountry: 'Kyrgyzstan',
      imagePath: 'assets/country_quiz/coutries/asia/Kyrgyzstan_Bishkek.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Astana',
      correctCountry: 'Kazakhstan',
      imagePath: 'assets/country_quiz/coutries/asia/Kazakstan_Astana.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Tashkent',
      correctCountry: 'Uzbekistan',
      imagePath: 'assets/country_quiz/coutries/asia/Ozbekistan_Tashkent.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Beijing',
      correctCountry: 'China',
      imagePath: 'assets/country_quiz/coutries/asia/China_Pekin.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Tokyo',
      correctCountry: 'Japan',
      imagePath: 'assets/country_quiz/coutries/asia/Japan_Tokio.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Seoul',
      correctCountry: 'South Korea',
      imagePath: 'assets/country_quiz/coutries/asia/Korea_Seul.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Ankara',
      correctCountry: 'Turkey',
      imagePath: 'assets/country_quiz/coutries/asia/Turkie_Ankara.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Bangkok',
      correctCountry: 'Thailand',
      imagePath: 'assets/country_quiz/coutries/asia/Tailand_Bangkok.jpeg',
    ),
    QuizQuestionModel(
      capital: 'Riyadh',
      correctCountry: 'Saudi Arabia',
      imagePath: 'assets/country_quiz/coutries/asia/Saudia_Ar_riyad.jpeg',
    ),
  ];

  static const List<ContinentModel> continents = [
    ContinentModel(
      id: 'europe',
      name: 'Europe',
      imagePath: 'assets/country_quiz/continents/europe.jpeg',
      questions: europeQuestions,
    ),
    ContinentModel(
      id: 'asia',
      name: 'Asia',
      imagePath: 'assets/country_quiz/continents/asia.jpeg',
      questions: asiaQuestions,
    ),
    ContinentModel(
      id: 'n_america',
      name: 'North America',
      imagePath: 'assets/country_quiz/continents/n_america.jpeg',
      questions: [],
    ),
    ContinentModel(
      id: 's_america',
      name: 'South America',
      imagePath: 'assets/country_quiz/continents/s_america.jpeg',
      questions: [],
    ),
    ContinentModel(
      id: 'africa',
      name: 'Africa',
      imagePath: 'assets/country_quiz/continents/africa.jpeg',
      questions: africaQuestions,
    ),
    ContinentModel(
      id: 'australia',
      name: 'Australia',
      imagePath: 'assets/country_quiz/continents/australia.jpeg',
      questions: [],
    ),
  ];
}
