import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_app/core/providers/app_providers.dart';
import 'package:school_app/core/theme/app_theme.dart';
import 'package:school_app/data/models/class_section_models.dart';
import 'package:school_app/data/models/user_model.dart';
import 'package:school_app/data/services/academic_year_service.dart';
import 'package:school_app/features/academic_years/academic_years_screen.dart';

void main() {
  final year = AcademicYearModel(
    id: 'year-2026',
    schoolId: 'school-1',
    name: '2026-2027',
    startDate: DateTime(2026, 4, 1),
    endDate: DateTime(2027, 3, 31),
    createdAt: DateTime(2026, 1, 1),
  );

  testWidgets(
    'academic year card uses on-surface contrast in light and dark themes',
    (tester) async {
      for (final theme in [AppTheme.lightTheme, AppTheme.darkTheme]) {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authProvider.overrideWith((ref) => _TestAuthNotifier()),
              academicYearServiceProvider.overrideWithValue(
                _TestAcademicYearService(),
              ),
            ],
            child: MaterialApp(theme: theme, home: const AcademicYearsScreen()),
          ),
        );
        await tester.pumpAndSettle();

        final onSurface = theme.colorScheme.onSurface;
        final date = tester.widget<Text>(find.text(year.dateRangeFormatted));
        final statusLabel = tester.widget<Text>(find.text('Deactivate'));
        final editButton = tester.widget<OutlinedButton>(
          find.ancestor(
            of: find.text('Edit'),
            matching: find.byType(OutlinedButton),
          ),
        );

        expect(date.style?.color, onSurface);
        expect(statusLabel.style?.color, onSurface);
        expect(
          editButton.style?.foregroundColor?.resolve(const <WidgetState>{}),
          onSurface,
        );
        expect(find.byIcon(Icons.toggle_on_rounded), findsOneWidget);
        expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
        expect(find.byIcon(Icons.delete_outline_rounded), findsOneWidget);
      }
    },
  );
}

class _TestAuthNotifier extends AuthNotifier {
  _TestAuthNotifier() {
    state = const UserModel(
      id: 'admin-1',
      schoolId: 'school-1',
      name: 'School Admin',
      email: 'admin@example.com',
      role: UserRole.schoolAdmin,
      avatarUrl: '',
      schoolName: 'Test School',
      designation: 'Administrator',
    );
  }
}

class _TestAcademicYearService extends AcademicYearService {
  @override
  Future<List<AcademicYearModel>> fetchAcademicYears(String schoolId) async => [
    AcademicYearModel(
      id: 'year-2026',
      schoolId: 'school-1',
      name: '2026-2027',
      startDate: DateTime(2026, 4, 1),
      endDate: DateTime(2027, 3, 31),
      createdAt: DateTime(2026, 1, 1),
    ),
  ];
}
