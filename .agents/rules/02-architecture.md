# Architecture Rules
Required direction:
Presentation -> State -> Use Case -> Repository Interface -> Repository Implementation -> Data Source.

Domain must not depend on Drift, Flutter UI or infrastructure.

Use feature-first organization.

Do not create separate Patient/Doctor/Delivery applications.

### Cubit Two-File Convention
Every Cubit must be split into two separate files:
-  for the Cubit class logic
-  for the State class definitions
