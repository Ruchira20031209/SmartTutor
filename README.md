# SmartTutor

SmartTutor is a Java JSP/Servlet tutoring platform for managing tutoring subjects, tutors, student bookings, and payment records.

This repaired version includes:

- A cleaned project structure
- Consistent UI styling across all pages
- Fixed file-based data handling without hardcoded Windows paths
- Working student, tutor, and admin flows
- Ready-to-use demo data for subjects, teachers, bookings, and payments

## Features

- Student registration and login
- Role-based login for students, tutors, and admins
- Subject browsing with lesson details
- Tutor listing and tutor dashboard
- Lesson booking and booking management
- Payment history for students
- Payment management for admins
- Password reset flow

## Tech Stack

- Java
- JSP / Servlets
- JSTL
- Maven (WAR project)
- File-based data storage in `WEB-INF`

## Demo Logins

- Student: `kavindu.s` / `Student@12345!`
- Tutor: `amara.silva` / `Teach@12345!`
- Admin: `admin` / `Admin@12345!`

## Main Routes

- Public landing: `index.jsp`
- Student home: `home.jsp`
- Courses: `course.jsp`
- Tutors: `/viewTutors`
- Student dashboard: `student/student-details.jsp`
- Tutor dashboard: `/tutor-dashboard`
- Admin dashboard: `/admin/userlist`

## Project Structure

```text
src/main/java/com/Smarttutor/
  listener/
  model/
  service/
  servlet/
  util/

src/main/webapp/
  assets/
  images/
  student/
  WEB-INF/
```

## Demo Data Files

The project uses simple text files inside `src/main/webapp/WEB-INF/`:

- `users.txt`
- `tutors.txt`
- `admins.txt`
- `subjects.txt`
- `bookings.txt`
- `payments.txt`

## What Was Fixed

- Removed broken IDE and Tomcat runtime files from the deliverable
- Fixed missing pages and broken links
- Rebuilt the page styling into one shared theme
- Replaced hardcoded absolute file paths with relative storage handling
- Cleaned and standardized the data used by the project
- Added realistic demo users, tutors, subjects, bookings, and payments

## Run

1. Open the project in IntelliJ IDEA or another Java IDE.
2. Configure Apache Tomcat 9 or another Servlet 4 compatible container.
3. Deploy the project as a WAR or exploded web application.
4. Open the app in the browser and use one of the demo accounts above.

## Notes

- The application currently uses file-based storage, so it is best suited for learning projects and demos.
- Maven was not available in this environment during repair, so verification was done by compiling the Java sources directly with `javac`.
