// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trivia_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CategoryDto _$CategoryDtoFromJson(Map<String, dynamic> json) => _CategoryDto(
  id: json['id'] as String,
  name: json['name'] as String,
  questionCount: (json['questionCount'] as num).toInt(),
  imageUrl: json['imageUrl'] as String,
);

Map<String, dynamic> _$CategoryDtoToJson(_CategoryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'questionCount': instance.questionCount,
      'imageUrl': instance.imageUrl,
    };

_CategoriesDto _$CategoriesDtoFromJson(Map<String, dynamic> json) =>
    _CategoriesDto(
      categories: (json['categories'] as List<dynamic>)
          .map((e) => CategoryDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoriesDtoToJson(_CategoriesDto instance) =>
    <String, dynamic>{
      'categories': instance.categories.map((e) => e.toJson()).toList(),
    };

_ChoiceDto _$ChoiceDtoFromJson(Map<String, dynamic> json) =>
    _ChoiceDto(id: json['id'] as String, text: json['text'] as String);

Map<String, dynamic> _$ChoiceDtoToJson(_ChoiceDto instance) =>
    <String, dynamic>{'id': instance.id, 'text': instance.text};

_QuestionDto _$QuestionDtoFromJson(Map<String, dynamic> json) => _QuestionDto(
  id: json['id'] as String,
  category: json['category'] as String,
  difficulty: json['difficulty'] as String,
  prompt: json['prompt'] as String,
  choices: (json['choices'] as List<dynamic>)
      .map((e) => ChoiceDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  correctChoiceId: json['correctChoiceId'] as String,
  timeLimitSeconds: (json['timeLimitSeconds'] as num).toInt(),
  imageUrl: json['imageUrl'] as String?,
  comicId: (json['comicId'] as num?)?.toInt(),
);

Map<String, dynamic> _$QuestionDtoToJson(_QuestionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'difficulty': instance.difficulty,
      'prompt': instance.prompt,
      'choices': instance.choices.map((e) => e.toJson()).toList(),
      'correctChoiceId': instance.correctChoiceId,
      'timeLimitSeconds': instance.timeLimitSeconds,
      'imageUrl': ?instance.imageUrl,
      'comicId': ?instance.comicId,
    };

_RoundDto _$RoundDtoFromJson(Map<String, dynamic> json) => _RoundDto(
  roundId: json['roundId'] as String,
  category: json['category'] as String,
  difficulty: json['difficulty'] as String,
  seed: (json['seed'] as num).toInt(),
  questions: (json['questions'] as List<dynamic>)
      .map((e) => QuestionDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RoundDtoToJson(_RoundDto instance) => <String, dynamic>{
  'roundId': instance.roundId,
  'category': instance.category,
  'difficulty': instance.difficulty,
  'seed': instance.seed,
  'questions': instance.questions.map((e) => e.toJson()).toList(),
};

_AnswerDto _$AnswerDtoFromJson(Map<String, dynamic> json) => _AnswerDto(
  questionId: json['questionId'] as String,
  choiceId: json['choiceId'] as String?,
  elapsedMs: (json['elapsedMs'] as num).toInt(),
  hint: json['hint'] as bool?,
);

Map<String, dynamic> _$AnswerDtoToJson(_AnswerDto instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'choiceId': instance.choiceId,
      'elapsedMs': instance.elapsedMs,
      'hint': ?instance.hint,
    };

_ResultRequestDto _$ResultRequestDtoFromJson(Map<String, dynamic> json) =>
    _ResultRequestDto(
      roundId: json['roundId'] as String,
      answers: (json['answers'] as List<dynamic>)
          .map((e) => AnswerDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResultRequestDtoToJson(_ResultRequestDto instance) =>
    <String, dynamic>{
      'roundId': instance.roundId,
      'answers': instance.answers.map((e) => e.toJson()).toList(),
    };

_BreakdownDto _$BreakdownDtoFromJson(Map<String, dynamic> json) =>
    _BreakdownDto(
      questionId: json['questionId'] as String,
      outcome: json['outcome'] as String,
      points: (json['points'] as num).toInt(),
      hint: json['hint'] as bool?,
    );

Map<String, dynamic> _$BreakdownDtoToJson(_BreakdownDto instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'outcome': instance.outcome,
      'points': instance.points,
      'hint': ?instance.hint,
    };

_ResultDto _$ResultDtoFromJson(Map<String, dynamic> json) => _ResultDto(
  roundId: json['roundId'] as String,
  category: json['category'] as String,
  score: (json['score'] as num).toInt(),
  correct: (json['correct'] as num).toInt(),
  bestScore: (json['bestScore'] as num).toInt(),
  isNewBest: json['isNewBest'] as bool,
  breakdown: (json['breakdown'] as List<dynamic>)
      .map((e) => BreakdownDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ResultDtoToJson(_ResultDto instance) =>
    <String, dynamic>{
      'roundId': instance.roundId,
      'category': instance.category,
      'score': instance.score,
      'correct': instance.correct,
      'bestScore': instance.bestScore,
      'isNewBest': instance.isNewBest,
      'breakdown': instance.breakdown.map((e) => e.toJson()).toList(),
    };

_BestDto _$BestDtoFromJson(Map<String, dynamic> json) => _BestDto(
  category: json['category'] as String,
  bestScore: (json['bestScore'] as num).toInt(),
);

Map<String, dynamic> _$BestDtoToJson(_BestDto instance) => <String, dynamic>{
  'category': instance.category,
  'bestScore': instance.bestScore,
};

_BestListDto _$BestListDtoFromJson(Map<String, dynamic> json) => _BestListDto(
  best: (json['best'] as List<dynamic>)
      .map((e) => BestDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BestListDtoToJson(_BestListDto instance) =>
    <String, dynamic>{'best': instance.best.map((e) => e.toJson()).toList()};
