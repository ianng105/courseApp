<html>
<head>
    <title>Add Lecture</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/design.css'/>">
</head>
<body>
<div class="container">



    <div class="comment-section">
        <h2>Modify Lecture Details</h2>
        <div class="controls">
            <a href="<c:url value='/'/>" class="nav-btn">Home</a>
        </div>
        <form:form method="POST" modelAttribute="Lecture">
            <div class="form-group">
                <form:label path="title">Lecture Title</form:label>
                <form:errors path="title" cssClass="error" />
                <form:input type="text" path="title" cssClass="form-control" placeholder="Update lecture headline..."/>
            </div>

            <div class="form-group">
                <form:label path="summary">Lecture Summary</form:label>
                <form:errors path="summary" cssClass="error"/>
                <form:textarea path="summary" cssClass="form-control" rows="5" placeholder="Enter updated comprehensive notes..."/>
            </div>

            <input type="submit" value="Add lecture" />
        </form:form>
    </div>
</div>

</body>
</html>