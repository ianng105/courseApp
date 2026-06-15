<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Support Dashboard</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/design.css'/>">

    <script>
        function goToCoursePage(cc){
            window.location.href = 'lecture/'+cc;
        }
        function goToPollPage(pollId) {
            window.location.href = "pollpage/"+pollId;
        }
        function ToAddCourse(){
            window.location.href="admin/course/new";
        }
        function ToAddPoll(){
            window.location.href="admin/poll/new";
        }
        function checkUsers(){
            window.location.href="admin/studentmanage/";
        }
        function login(){
            window.location.href="login";
        }
    </script>
</head>
<body>

<div class="dashboard-container">

    <header class="nav-header">
        <h1>Support & Learning Hub</h1>
        <button class="btn btn-primary" onclick="login()">Login</button>
    </header>

    <security:authorize access="hasRole('TEACHER')">
        <div class="section-wrapper">
            <div class="section-header">
                <h2>Users Management</h2>
                <button class="btn btn-primary" onclick="checkUsers()">Check Out Users</button>
            </div>
        </div>
    </security:authorize>

    <div class="section-wrapper">
        <div class="section-header">
            <h2>Available Courses</h2>
            <security:authorize access="hasRole('TEACHER')">
                <button class="btn btn-add" onclick="ToAddCourse()" title="Add Course">+</button>
            </security:authorize>
        </div>

        <div class="card-grid">
            <c:forEach items="${courses}" var="course">
                <div class="clickable-card" onclick="goToCoursePage('${course.coursecode}')">
                    <p class="card-title"><c:out value="${course.title}"/></p>
                    <p class="card-meta">Code: <strong><c:out value="${course.coursecode}"/></strong></p>
                    <p class="card-desc"><c:out value="${course.description}"/></p>
                </div>
            </c:forEach>
        </div>
    </div>

    <div class="section-wrapper">
        <div class="section-header">
            <h2>Active Polls</h2>
            <security:authorize access="hasRole('TEACHER')">
                <button class="btn btn-add" onclick="ToAddPoll()" title="Add Poll">+</button>
            </security:authorize>
        </div>

        <div class="card-grid">
            <c:forEach items="${polls}" var="poll">
                <div class="clickable-card" onclick="goToPollPage('${poll.poll_id}')">
                    <p class="card-title">Topic: <c:out value="${poll.question}"/></p>
                </div>
            </c:forEach>
        </div>
    </div>

</div>

</body>
</html>