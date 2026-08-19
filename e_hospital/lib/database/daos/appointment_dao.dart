import 'package:drift/drift.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/database/tables/tables.dart';

part 'appointment_dao.g.dart';

@DriftAccessor(tables: [Appointments, DoctorSchedules, DoctorBlockedDates])
class AppointmentDao extends DatabaseAccessor<AppDatabase> {
  AppointmentDao(super.db);

  Future<List<Appointment>> getAppointmentsForPatient(String patientId) =>
      (select(db.appointments)..where((a) => a.patientId.equals(patientId)))
          .get();

  Future<List<Appointment>> getAppointmentsForDoctor(String doctorId) =>
      (select(db.appointments)..where((a) => a.doctorId.equals(doctorId)))
          .get();

  Future<int> insertAppointment(AppointmentsCompanion appointment) =>
      into(db.appointments).insert(appointment);

  Future<bool> updateAppointmentStatus(String id, String status) =>
      (update(db.appointments)..where((a) => a.id.equals(id)))
          .write(AppointmentsCompanion(status: Value(status)))
          .then((rows) => rows > 0);

  Future<List<DoctorSchedule>> getDoctorSchedules(String doctorId) =>
      (select(db.doctorSchedules)..where((s) => s.doctorId.equals(doctorId)))
          .get();

  Future<List<DoctorBlockedDate>> getDoctorBlockedDates(String doctorId) =>
      (select(db.doctorBlockedDates)..where((b) => b.doctorId.equals(doctorId)))
          .get();
}
