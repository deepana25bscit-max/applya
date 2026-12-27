import 'package:applya/models/application_record.dart';
import 'package:applya/services/storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('saves and loads user profile details locally', () async {
    expect(await StorageService.loadUserProfile(), isNull);

    await StorageService.saveUserProfile(
      const LocalUserProfile(
        fullName: 'Ananya Sharma',
        email: 'ananya@example.com',
        mobile: '+91 98765 43210',
      ),
    );

    final loaded = await StorageService.loadUserProfile();
    expect(loaded, isNotNull);
    expect(loaded!.fullName, 'Ananya Sharma');
    expect(loaded.email, 'ananya@example.com');
    expect(loaded.mobile, '+91 98765 43210');
  });

  test('saves and loads document checklist progress locally', () async {
    expect(await StorageService.loadCompletedDocuments('passport'), isEmpty);

    await StorageService.saveCompletedDocuments(
      'passport',
      {'Proof of Identity', 'Proof of Address'},
    );

    final loaded = await StorageService.loadCompletedDocuments('passport');
    expect(loaded, {'Proof of Identity', 'Proof of Address'});
  });

  test('saves and loads application details locally', () async {
    expect(await StorageService.loadApplications(), isNull);

    const sampleRecords = [
      ApplicationRecord(
        serviceName: 'Passport Renewal',
        applicationNumber: 'APP-2026-0418',
        submissionDate: '12 Dec 2026',
        department: 'Passport Seva',
        status: ApplicationStatusType.pending,
        remarks: 'Under verification',
        submittedDocuments: ['Proof of Identity', 'Proof of Address'],
        timeline: [
          ApplicationTimelineRecord(
            title: 'Application Submitted',
            description: 'Submitted online.',
            dateLabel: '12 Dec 2026',
            isCompleted: true,
          ),
        ],
      ),
    ];

    await StorageService.saveApplications(sampleRecords);

    final loaded = await StorageService.loadApplications();
    expect(loaded, isNotNull);
    expect(loaded!.length, 1);
    expect(loaded.first.serviceName, 'Passport Renewal');
    expect(loaded.first.applicationNumber, 'APP-2026-0418');
    expect(loaded.first.status, ApplicationStatusType.pending);
    expect(loaded.first.submittedDocuments, [
      'Proof of Identity',
      'Proof of Address',
    ]);
    expect(loaded.first.timeline.first.title, 'Application Submitted');
  });

  test('saves and loads notification read status locally', () async {
    expect(await StorageService.loadReadNotificationIds(), isNull);

    await StorageService.saveReadNotificationIds({'notif-1', 'notif-3'});

    final loaded = await StorageService.loadReadNotificationIds();
    expect(loaded, {'notif-1', 'notif-3'});
  });
}
