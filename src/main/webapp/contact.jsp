<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/home.jsp">
            <span class="brand-mark"><i class="fa-solid fa-headset"></i></span>
            Smart<span>Tutor</span>
        </a>
        <button class="menu-toggle" type="button"><i class="fa-solid fa-bars"></i></button>
        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/home.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/course.jsp">Courses</a>
            <a href="${pageContext.request.contextPath}/viewTutors">Tutors</a>
            <a class="is-active" href="${pageContext.request.contextPath}/contact.jsp">Contact</a>
            <a href="${pageContext.request.contextPath}/student/student-details.jsp">Dashboard</a>
        </nav>
        <div class="header-actions">
            <a class="btn-secondary" href="${pageContext.request.contextPath}/viewTutors"><i class="fa-solid fa-user-group"></i> Tutor Directory</a>
        </div>
    </header>

    <main class="content">
        <section class="hero">
            <div class="hero-card">
                <span class="section-kicker"><i class="fa-solid fa-comments"></i> Let’s talk</span>
                <h1 class="section-title">Need help with bookings, tutors, or account access?</h1>
                <p class="hero-copy">
                    Reach out to the SmartTutor support team for subject guidance, booking help, parent inquiries, or admin assistance.
                </p>
                <div class="grid-3" style="margin-top: 26px;">
                    <div class="card">
                        <h3><i class="fa-solid fa-phone"></i> Phone</h3>
                        <p>+94 41 223 7788</p>
                    </div>
                    <div class="card">
                        <h3><i class="fa-solid fa-envelope"></i> Email</h3>
                        <p>support@smarttutor.lk</p>
                    </div>
                    <div class="card">
                        <h3><i class="fa-solid fa-location-dot"></i> Office</h3>
                        <p>48 Beach Road, Matara</p>
                    </div>
                </div>
            </div>

            <div class="hero-card hero-visual">
                <div class="cover-art" style="background-image:url('${pageContext.request.contextPath}/images/contact.png');">
                    <div>
                        <h3>Support Hours</h3>
                        <p>Monday to Saturday, 8.00 AM to 7.00 PM</p>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-block">
            <div class="split">
                <div class="form-card">
                    <div class="section-head">
                        <div>
                            <h2>Send a Message</h2>
                            <p>This demo form confirms locally so the page feels complete.</p>
                        </div>
                    </div>
                    <div id="contactSuccess" class="notice success hidden">Thanks for reaching out. Our team will contact you soon.</div>
                    <form class="form-grid" onsubmit="document.getElementById('contactSuccess').classList.remove('hidden'); this.reset(); return false;">
                        <div class="field">
                            <label for="contactName">Name</label>
                            <input id="contactName" type="text" placeholder="Your full name" required>
                        </div>
                        <div class="field">
                            <label for="contactEmail">Email</label>
                            <input id="contactEmail" type="email" placeholder="you@example.com" required>
                        </div>
                        <div class="field field--full">
                            <label for="contactType">Need Help With</label>
                            <select id="contactType" required>
                                <option value="">Choose a topic</option>
                                <option>Finding a tutor</option>
                                <option>Booking a lesson</option>
                                <option>Account issue</option>
                                <option>Parent inquiry</option>
                            </select>
                        </div>
                        <div class="field field--full">
                            <label for="contactMessage">Message</label>
                            <textarea id="contactMessage" placeholder="Tell us what you need help with..." required></textarea>
                        </div>
                        <div class="field field--full">
                            <button class="btn full-width" type="submit"><i class="fa-solid fa-paper-plane"></i> Send Message</button>
                        </div>
                    </form>
                </div>

                <div class="panel">
                    <div class="section-head">
                        <div>
                            <h2>Popular Support Topics</h2>
                            <p>Here are the most common questions we help with.</p>
                        </div>
                    </div>
                    <div class="grid-2">
                        <div class="card">
                            <h3>Booking guidance</h3>
                            <p>Need help choosing a lesson or rescheduling? Student dashboards now support edits and cancellations cleanly.</p>
                        </div>
                        <div class="card">
                            <h3>Tutor matching</h3>
                            <p>We can help students find Mathematics, Science, English, or Commerce tutors based on grade level.</p>
                        </div>
                        <div class="card">
                            <h3>Account recovery</h3>
                            <p>Forgot your password? Use the recovery flow and choose the correct student, tutor, or admin role.</p>
                        </div>
                        <div class="card">
                            <h3>Parent updates</h3>
                            <p>Parents can contact support for progress questions, session planning, and subject recommendations.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>
</div>
<script src="${pageContext.request.contextPath}/script.js"></script>
</body>
</html>
