
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Material</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/design.css'/>">
</head>
<body>

<div class="form-container">
    <h2>Add Lecture Materials</h2>
    <div class="controls">
                <a href="<c:url value='/'/>" class="nav-btn">Home</a>
    </div>
    <form:form method="POST" enctype="multipart/form-data" modelAttribute="Attachment">
        <div class="form-group">
            <form:label path="L_id">Lecture ID</form:label>
            <form:errors path="L_id" cssClass="error" />
            <form:input type="text" path="L_id" cssClass="form-control" placeholder="e.g., L101" />
        </div>

        <div class="form-group">
            <label for="file-upload">Attachment Files</label>
            <input type="file" id="file-upload" name="attachments" multiple="multiple" class="form-control file-input" />
        </div>

        <div class="form-actions">
            <input type="submit" value="Add Material" />
        </div>
    </form:form>
</div>

</body>
</html>