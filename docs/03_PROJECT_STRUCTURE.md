# Recommended Project Structure — Local Database

lib/
  app/
    app.dart
    router/
    theme/
    config/

  core/
    constants/
    errors/
    network/
    storage/
    permissions/
    logging/
    utils/
    widgets/

  database/
    app_database.dart
    database_config.dart
    tables/
    daos/
    converters/
    migrations/
    seed/

  shared/
    models/
    enums/
    widgets/
    components/

  features/
    auth/
    patient/
    doctor/
    delivery/
    appointments/
    prescriptions/
    medical_records/
    chat/
    video/
    maps/
    notifications/
    pharmacy/
    laboratory/
    ambulance/
    subscription/
    payments/

Each feature:

feature/
  data/
    local/
    models/
    repositories/
  domain/
    entities/
    repositories/
    usecases/
  presentation/
    pages/
    widgets/
    state/

## Database placement

The database module is shared because Patient, Doctor and Delivery features use related data.

## Tests

test/
  database/
  core/
  features/

integration_test/
  local_database/
  auth/
  patient/
  doctor/
  delivery/
  subscription/

## Important

Do not create:
- patient database
- doctor database
- delivery database

Use one local database with role-scoped data and authorization.
