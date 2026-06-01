
<html>
<head>
<html>
<head>

    <title>Customer Support</title>
    <script>
        //these path are just for testing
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
<button onclick="login()">login</button>
<security:authorize access="hasRole('TEACHER')">
    <h2>Users Information</h2>
    <button onclick="checkUsers()" value="+">check out</button>
</security:authorize>
<h2>Course</h2>
<security:authorize access="hasRole('TEACHER')">
    <button onclick="ToAddCourse()" value="+">+</button>
</security:authorize>
<c:forEach items="${courses}" var="course">
    <div onclick="goToCoursePage('${course.coursecode}')">
        <p>Title: <c:out value="${course.title}"/></p>
        <p>Course Code: <c:out value="${course.coursecode}"/></p>
        <p>Description: <c:out value="${course.description}"/></p>
        <br>
    </div>

</c:forEach>

<h2>Poll</h2>
<c:forEach items="${polls}" var="poll">
    <security:authorize access="hasRole('TEACHER')">
        <button onclick="ToAddPoll()" value="+">+</button>
    </security:authorize>
    <div onclick="goToPollPage('${poll.poll_id}')">
        <p><c:out value="${poll.question}"/></p>
        <br>
    </div>

</c:forEach>

</body>

</html>