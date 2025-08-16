# Intercollege Event Management (ASP.NET WebForms + SQL Server 2008)

This is a **minimal, working baseline** for the project you described, targeting **Visual Studio 2010**, **.NET Framework 4.0**, and **SQL Server 2008**.
It uses **ASP.NET WebForms** with **ADO.NET (System.Data.SqlClient)** for maximum compatibility (no Entity Framework required).

> You can expand each module by following the patterns in the included pages.

## Features implemented (baseline)
- Authentication: Admin / Teacher / Student (Forms Authentication, simple role-based authorization).
- Admin:
  - Register College
  - Create Event (Indoor/Outdoor)
  - Add Teacher / Event Head
  - View Events
  - View Student Registrations
  - View Results
- Teacher:
  - Take Attendance for an event
  - View registered students & mark winners
  - Generate Results
  - View Standings
- Student:
  - Register (account creation)
  - Log in
  - View Events
  - Register for an Event
  - View Registered Events
  - (Payment placeholder: writes a simple record; integrate payment gateway if needed.)

## How to run
1. Create a new **ASP.NET Web Application (.NET Framework 4.0)** in VS2010 (Empty Web Application or WebForms).
2. Copy the contents of this folder into the project root, **overwriting** Web.config etc.
3. Run the SQL script at `db/schema.sql` on your SQL Server 2008 instance (create a database first, e.g. `IntercollegeEM`).
4. Update the connection string in `Web.config` if needed.
5. Press **F5** to run. Default login pages:
   - Admin: username `admin@demo.com` / password `Admin@123`
   - Teacher: username `teacher@demo.com` / password `Teacher@123`
   - Student: you can create via `Student/Register.aspx`

> The seed users are inserted by the SQL script.

## Notes
- This is intentionally simple and uses **parameterized SQL** via a small helper in `App_Code/Db.cs`.
- Replace the payment placeholder with a real gateway if required.
- Add validation and logging as needed.
- Expand the UI using the MasterPage (`Site.Master`) for consistent navigation.
