<html>
<head>
    <title>lecture materials</title>
</head>
<body>
<div class="container">
    <h1>lecture materials</h1>
    <div class="controls">
        <a href="<c:url value='/'/>" class="nav-btn">🏠 Back to Home</a>
        <a href="<c:url value='/addLecture'/>" class="nav-btn add-btn">＋ Add Lecture</a>
    </div>
    <div class="lecture-grid">
        <c:forEach items="${lectures}" var="lecture">
            <div>
                <h2><c:out value="${lecture.title}"/></h2>
                <p><c:out value="${lecture.summary}"/></p>
                <c:if test="empty lecture.attachments">
                    <c:out value="No materials"/>
                </c:if>
                <c:forEach items="${lecture.attachments}" var="attachment" >
                    <a href="<c:url value='/lecture/${lecture.L_id}/attachment/${attachment.a_id}'/>"></a>
                </c:forEach>
            </div>
        </c:forEach>
    </div>
</div>
</body>
</html>
