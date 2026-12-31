import 'package:flutter/widgets.dart';

import '../../app/main_scaffold.dart';
import '../../features/auth/views/login_screen.dart';
import '../../features/auth/views/password_recovery_screen.dart';
import '../../features/auth/views/register_screen.dart';
import '../../features/exam/views/exam_result_screen.dart';
import '../../features/exam/views/exam_review_screen.dart';
import '../../features/exam/views/exam_screens.dart';
import '../../features/forum/views/forum_screen.dart';
import '../../features/home/views/home_screen.dart';
import '../../features/profile/views/profile_screen.dart';
import '../../features/project/views/project_screen.dart';
import '../../features/roadmap/views/explore_screen.dart';
import '../../features/roadmap/views/roadmap_overview_screen.dart';
import '../../features/roadmap/views/roadmap_completion_screen.dart';
import '../../features/roadmap/views/roadmap_screen.dart';
import '../../features/roadmap/views/node_detail_screen.dart';
import '../../features/learning/views/competency_completion_screen.dart';
import '../../features/learning/views/learning_material_screen.dart';
import '../../features/quiz/views/quiz_introduction_screen.dart';
import '../../features/quiz/views/quiz_question_screen.dart';
import '../../features/quiz/views/quiz_explanation_screen.dart';
import '../../features/quiz/views/quiz_result_screen.dart';
import '../../features/quiz/views/quiz_review_screen.dart';
import '../../features/understanding/views/understanding_answer_screen.dart';
import '../../features/understanding/views/submitted_answer_screen.dart';
import '../../features/understanding/views/understanding_discussion_screen.dart';
import '../../features/understanding/views/reflection_revision_screen.dart';
import 'theme_sample.dart';

typedef PreviewEntry = ({String id, String name, WidgetBuilder builder});

class PreviewCategory {
  PreviewCategory({
    required this.id,
    required this.name,
    required List<PreviewEntry> entries,
  }) : entries = List.unmodifiable(entries);

  final String id;
  final String name;
  final List<PreviewEntry> entries;
}

class PreviewRegistry {
  PreviewRegistry(List<PreviewCategory> categories)
    : categories = List.unmodifiable(categories) {
    final ids = <String>{};
    for (final category in categories) {
      for (final id in [
        category.id,
        for (final entry in category.entries) entry.id,
      ]) {
        if (id.trim().isEmpty || !ids.add(id)) {
          throw ArgumentError.value(
            id,
            'id',
            'Expected a non-empty, unique preview ID',
          );
        }
      }
    }
  }

  final List<PreviewCategory> categories;
}

PreviewRegistry createPreviewRegistry() => PreviewRegistry([
  PreviewCategory(
    id: 'design',
    name: 'Sistem desain',
    entries: [
      (id: 'theme', name: 'Contoh tema', builder: (_) => const ThemeSample()),
    ],
  ),
  PreviewCategory(
    id: 'auth',
    name: 'Autentikasi',
    entries: [
      (id: '7916', name: 'Login', builder: (_) => const LoginScreen()),
      (id: '7945', name: 'Register', builder: (_) => const RegisterScreen()),
      (
        id: '8442',
        name: 'Pemulihan: Minta tautan',
        builder: (_) => const PasswordRecoveryScreen(
          variant: PasswordRecoveryVariant.requestLink,
        ),
      ),
      (
        id: '8450',
        name: 'Pemulihan: Periksa email',
        builder: (_) => const PasswordRecoveryScreen(
          variant: PasswordRecoveryVariant.checkEmail,
        ),
      ),
    ],
  ),
  PreviewCategory(
    id: 'main',
    name: 'Layar utama',
    entries: [
      (
        id: '7974',
        name: 'Beranda',
        builder: (_) => const MainScaffold(
          destination: MainDestination.home,
          header: HomeHeader(),
          content: HomeScreen(),
        ),
      ),
      (
        id: '3849',
        name: 'Jelajahi bidang',
        builder: (_) => const MainScaffold(
          destination: MainDestination.roadmap,
          header: ExploreHeader(),
          content: ExploreScreen(),
        ),
      ),
      (
        id: '8473',
        name: 'Forum',
        builder: (_) => const MainScaffold(
          destination: MainDestination.forum,
          header: ForumHeader(),
          content: ForumScreen(),
          floatingActionButton: ForumAddButton(),
        ),
      ),
      (
        id: '8522',
        name: 'Proyek terkunci',
        builder: (_) => const MainScaffold(
          destination: MainDestination.project,
          header: ProjectHeader(),
          content: ProjectScreen(),
        ),
      ),
      (
        id: '8568',
        name: 'Profil',
        builder: (_) => const MainScaffold(
          destination: MainDestination.profile,
          header: ProfileHeader(),
          content: ProfileScreen(),
        ),
      ),
    ],
  ),
  PreviewCategory(
    id: 'roadmap',
    name: 'Roadmap',
    entries: [
      (
        id: '3852',
        name: 'Ikhtisar jalur',
        builder: (_) => const RoadmapOverviewScreen(),
      ),
      (
        id: '3855',
        name: 'Peta kompetensi',
        builder: (_) => const RoadmapScreen(),
      ),
      (
        id: '3858',
        name: 'Detail kompetensi',
        builder: (_) => const NodeDetailScreen(),
      ),
      (
        id: '7560',
        name: 'Roadmap selesai',
        builder: (_) => const RoadmapCompletionScreen(),
      ),
    ],
  ),
  PreviewCategory(
    id: 'project',
    name: 'Proyek',
    entries: [
      (
        id: '8814',
        name: 'Proyek tersedia',
        builder: (_) => const MainScaffold(
          destination: MainDestination.project,
          header: ProjectHeader(),
          content: ProjectScreen(variant: ProjectVariant.available),
        ),
      ),
    ],
  ),
  PreviewCategory(
    id: 'learning',
    name: 'Pembelajaran',
    entries: [
      (
        id: '3861',
        name: 'Materi 60%',
        builder: (_) => const LearningMaterialScreen(
          variant: LearningMaterialVariant.readingIpv4,
        ),
      ),
      (
        id: '3864',
        name: 'Materi 80%',
        builder: (_) => const LearningMaterialScreen(
          variant: LearningMaterialVariant.privatePublicIp,
        ),
      ),
      (
        id: '6553',
        name: 'Kompetensi selesai',
        builder: (_) => const CompetencyCompletionScreen(),
      ),
    ],
  ),
  PreviewCategory(
    id: 'understanding',
    name: 'Uji Pemahaman',
    entries: [
      (
        id: '6289',
        name: 'Jawab pertanyaan',
        builder: (_) => const UnderstandingAnswerScreen(),
      ),
      (
        id: '6430',
        name: 'Jawaban terkirim',
        builder: (_) => const SubmittedAnswerScreen(),
      ),
      (
        id: '6471',
        name: 'Diskusi jawaban',
        builder: (_) => const UnderstandingDiscussionScreen(),
      ),
      (
        id: '6512',
        name: 'Revisi pemahaman',
        builder: (_) => const ReflectionRevisionScreen(),
      ),
    ],
  ),
  PreviewCategory(
    id: 'quiz',
    name: 'Kuis',
    entries: [
      (
        id: '5878',
        name: 'Persiapan kuis',
        builder: (_) => const QuizIntroductionScreen(),
      ),
      (
        id: '3867',
        name: 'Soal kuis',
        builder: (_) => const QuizQuestionScreen(),
      ),
      (
        id: '6072',
        name: 'Kuis lulus',
        builder: (_) =>
            const QuizResultScreen(variant: QuizResultVariant.passed),
      ),
      (
        id: '6118',
        name: 'Kuis belum lulus',
        builder: (_) =>
            const QuizResultScreen(variant: QuizResultVariant.failed),
      ),
      (
        id: '5950',
        name: 'Periksa kuis',
        builder: (_) => const QuizReviewScreen(),
      ),
      (
        id: '6174',
        name: 'Pembahasan kuis',
        builder: (_) => const QuizExplanationScreen(),
      ),
    ],
  ),
  PreviewCategory(
    id: 'exam',
    name: 'Ujian akhir',
    entries: [
      (
        id: '6607',
        name: 'Persiapan ujian',
        builder: (_) => const ExamIntroductionScreen(),
      ),
      (
        id: '6677',
        name: 'Soal ujian',
        builder: (_) => const ExamQuestionScreen(),
      ),
      (
        id: '6730',
        name: 'Periksa ujian',
        builder: (_) => const ExamReviewScreen(),
      ),
      (
        id: '6936',
        name: 'Ujian lulus',
        builder: (_) =>
            const ExamResultScreen(variant: ExamResultVariant.passed),
      ),
      (
        id: '6997',
        name: 'Ujian belum lulus',
        builder: (_) =>
            const ExamResultScreen(variant: ExamResultVariant.failed),
      ),
    ],
  ),
]);
