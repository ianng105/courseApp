<html>
<head>
    <title>lecture materials</title>
    <script>
        function addLecture(){
            window.location.href="admin/course/${coursecode}/new";
        }
        function addCourseMaterials(L_id){
            window.location.href= L_id+"/attachment";
        }
    </script>
</head>
<body>

<div class="container">
    <h1>lecture materials</h1>
    <security:authorize access="hasRole('TEACHER')">
        <button onclick="addLecture()">+</button>
    </security:authorize>
    <div class="controls">
        <a href="<c:url value='/'/>" class="nav-btn">🏠 Back to Home</a>
        <a href="<c:url value='/addLecture'/>" class="nav-btn add-btn">＋ Add Lecture</a>
    </div>
    <div class="lecture-grid">
        <c:forEach items="${lectures}" var="lecture">
            <div>
                <h2><c:out value="${lecture.title}"/></h2>
                <security:authorize access="hasRole('TEACHER')">
                    <p>add materials</p>
                    <button onclick="addCourseMaterials('${lecture.l_id}')">+</button>
                </security:authorize>
                <p><c:out value="${lecture.summary}"/></p>
                <c:if test="empty lecture.attachments">
                    <c:out value="No materials"/>
                </c:if>
                <c:forEach items="${lecture.attachments}" var="attachment" >
                    <a href="<c:url value='/lecture/${lecture.l_id}/attachment/${attachment.a_id}'/>"></a>
                </c:forEach>
            </div>
        </c:forEach>
    </div>
</div>
</body>
</html>
