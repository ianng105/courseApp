<html>
<head>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/design.css'/>">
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

<div class="dashboard-container">
    <div class="nav-header">
        <div class="header-title-group">
            <h1>Lecture Materials</h1>
            <security:authorize access="hasRole('TEACHER')">
                <span class="action-label">Add Lecture</span>
                <button onclick="addLecture()" class="btn-add" title="Add New Lecture">+</button>
            </security:authorize>
        </div>
        <div class="controls">
            <a href="<c:url value='/'/>" class="nav-btn">home</a>
        </div>
    </div>

    <div class="card-grid">
        <c:forEach items="${lectures}" var="lecture">
            <div class="clickable-card structural-card">
                <div class="card-header-flex">
                    <h2 class="card-title"><c:out value="${lecture.title}"/></h2>

                    <security:authorize access="hasRole('TEACHER')">
                        <div class="teacher-action-inline">
                            <span class="action-label">Add Materials</span>
                            <button onclick="addCourseMaterials('${lecture.l_id}')" class="btn-add miniature">+</button>
                        </div>
                    </security:authorize>
                </div>

                <p class="card-desc"><c:out value="${lecture.summary}"/></p>

                <div class="attachment-section">
                    <span class="section-tag">Resources</span>
                    <c:if test="${empty lecture.attachments}">
                        <p class="no-materials-text">No uploaded materials are linked to this lecture slot yet.</p>
                    </c:if>

                    <div class="attachment-vault">
                        <c:forEach items="${lecture.attachments}" var="attachment">
                            <a href="<c:url value='/lecture/${lecture.l_id}/attachment/${attachment.a_id}'/>" class="attachment-pill">
                                <span class="pill-icon">📄</span>
                                <span class="pill-text">Material Ref #${attachment.a_id}</span>
                            </a>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

</body>
</html>
