<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/design.css'/>">
</head>
<body>

<div class="dashboard-container">
    <div class="nav-header">
        <div class="header-title-group">
            <h1>Student Management</h1>
        </div>
        <div class="controls">
            <a href="<c:url value='/'/>" class="nav-btn">Home</a>
        </div>
    </div>

    <div class="search-filter-wrapper">
        <form:form method="POST" modelAttribute="Searchform" cssClass="inline-search-form">
            <div class="search-input-group">
                <form:label path="username">Student Name</form:label>
                <form:input type="text" path="username" cssClass="form-control" placeholder="Search by username..." />
                <form:errors path="username" cssClass="error" />
            </div>
            <input type="submit" value="Search" class="btn search-submit-btn" />
        </form:form>
    </div>

    <div class="section-wrapper">
        <div class="section-header">
            <h2>Registered Accounts</h2>
        </div>

        <div class="card-grid">
            <c:forEach items="${userlist}" var="u">
                <c:if test="${u.role.equals('ROLE_USER')}">
                    <div class="clickable-card structural-card user-profile-card">

                        <div class="user-card-header">
                            <h3 class="card-title"><c:out value="${u.username}"/></h3>
                            <span class="user-role-badge">Student</span>
                        </div>

                        <div class="user-card-body">
                            <p><strong>Full Name:</strong> <c:out value="${u.fullname}"/></p>
                            <p><strong>Email:</strong> <c:out value="${u.email}"/></p>
                            <p class="security-masked-field"><strong>Password:</strong> <c:out value="${u.password}"/></p>
                            <p><strong>Phone:</strong> <c:out value="${u.phonenum}"/></p>
                        </div>

                        <div class="user-card-actions">
                            <c:url var="delete" value="/admin/user/${u.username}/delete"/>
                            <form action="${delete}" method="post" class="inline-action-form">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <input type="submit" value="Delete" class="btn btn-danger btn-sm" />
                            </form>
                        </div>

                    </div>
                </c:if>
            </c:forEach>
        </div>
    </div>
</div>

</body>
</html>