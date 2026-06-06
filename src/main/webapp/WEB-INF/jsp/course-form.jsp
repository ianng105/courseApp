<!DOCTYPE html>
<html>
<head>
    <title>Sign-up</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/design.css'/>">
</head>
<body>
<div class="form-container">
    <h2>Course Registration</h2>

    <form:form method="POST" modelAttribute="Course">
        <div class="form-group">
            <form:label path="title">Course Title</form:label>
            <form:errors path="title" cssClass="error" />
            <form:input type="text" path="title"/>
        </div>

        <div class="code-row">
            <div class="form-group">
                <form:label path="coursecode1">Course Subject</form:label>
                <form:errors path="coursecode1" cssClass="error" />
                <form:input type="text" path="coursecode1"/>
            </div>

            <div class="form-group">
                <form:label path="coursecode2">Code Number</form:label>
                <form:errors path="coursecode2" cssClass="error" />
                <form:input type="text" path="coursecode2"/>
            </div>

            <div class="form-group">
                <form:label path="coursecode3">F or SEF</form:label>
                <form:errors path="coursecode3" cssClass="error" />
                <form:input type="text" path="coursecode3"/>
            </div>
        </div>

        <div class="form-group">
            <form:label path="description">Description</form:label>
            <form:errors path="description" cssClass="error" />
            <form:textarea path="description"/>
        </div>

        <input type="submit" value="Add Course"/>
    </form:form>
</div>

</body>
</html>