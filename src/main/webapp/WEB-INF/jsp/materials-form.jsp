
<!DOCTYPE html>
<html>
<head>
    <title>Add Material</title>
</head>
<body>
<h2>Sign-up</h2>

<form:form method="POST" enctype="multipart/form-data" modelAttribute="Attachment">
    <form:label path="L_id">Lecture ID</form:label><br/>
    <form:errors path="L_id" cssClass="error" />
    <form:textarea path="L_id" rows="5" cols="30"/><br/><br/>

    <input type="file" name="attachments" multiple="multiple"/><br/><br/>
    <input type="submit" value="Add"/>

</form:form>
</body>
</html>