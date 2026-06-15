<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign-up</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/design.css'/>">
</head>
<body>

<div class="form-container elevated-form">
    <h2>Sign-up</h2>

    <form:form method="POST" modelAttribute="Users">
        <div class="form-group-grid">
            <div class="form-group">
                <form:label path="username">Username</form:label>
                <form:errors path="username" cssClass="error" />
                <form:input type="text" path="username" cssClass="form-control" placeholder="Choose a username" />
            </div>

            <div class="form-group">
                <form:label path="fullname">Full Name</form:label>
                <form:errors path="fullname" cssClass="error" />
                <form:input type="text" path="fullname" cssClass="form-control" placeholder="Your real name" />
            </div>
        </div>

        <div class="form-group-grid">
            <div class="form-group">
                <form:label path="email">Email Address</form:label>
                <form:errors path="email" cssClass="error" />
                <form:input type="text" path="email" cssClass="form-control" placeholder="username@hkmu.edu.hk" />
            </div>

            <div class="form-group">
                <form:label path="phonenum">Phone Number</form:label>
                <form:errors path="phonenum" cssClass="error" />
                <form:input type="text" path="phonenum" cssClass="form-control" placeholder="e.g., 91234567" />
            </div>
        </div>

        <div class="form-group-grid">
            <div class="form-group">
                <form:label path="password">Password</form:label>
                <form:errors path="password" cssClass="error" />
                <form:input type="password" path="password" cssClass="form-control" placeholder="••••••••" />
            </div>

            <div class="form-group">
                <form:label path="confirm_password">Confirm Password</form:label>
                <form:errors path="confirm_password" cssClass="error" />
                <form:input type="password" path="confirm_password" cssClass="form-control" placeholder="••••••••" />
            </div>
        </div>

        <div class="form-group">
            <label class="section-label-inline">Account Role Identity</label>
            <form:errors path="identity" cssClass="error" />

            <div class="identity-radio-group">
                <label class="radio-pill-item">
                    <form:radiobutton path="identity" value="student" cssClass="poll-radio" />
                    <span class="pill-title-label">🎓 Student Account</span>
                </label>
                <label class="radio-pill-item">
                    <form:radiobutton path="identity" value="teacher" cssClass="poll-radio" />
                    <span class="pill-title-label">👨‍🏫 Teacher Account</span>
                </label>
            </div>
        </div>

        <div class="form-actions space-top">
            <input type="submit" value="Add User" class="btn" />
        </div>
    </form:form>
</div>

</body>
</html>