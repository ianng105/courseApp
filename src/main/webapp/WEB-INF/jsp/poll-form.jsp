<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Poll</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/design.css'/>">
</head>
<body>

<div class="form-container elevated-form">
    <h2>Create New Poll</h2>
    <div class="controls">
        <a href="<c:url value='/'/>" class="nav-btn">Home</a>
    </div>
    <form:form method="POST" modelAttribute="Poll">
        <div class="form-group">
            <form:label path="question">Poll Question</form:label>
            <form:errors path="question" cssClass="error" />
            <form:textarea path="question" cssClass="form-control" placeholder="What would you like to ask the class?" />
        </div>

        <div class="form-group tight-gap">
            <form:label path="coursecode">Course Code</form:label>
            <form:errors path="coursecode" cssClass="error" />
            <form:input type="text" path="coursecode" cssClass="form-control" placeholder="e.g., COMP S311F" />
        </div>

        <hr class="form-divider" />
        <span class="section-tag-muted">Answer Options Configuration</span>

        <div class="form-group option-input-stack">
            <div class="indexed-input-row">
                <form:label path="choiceTexts[0]">Choice 1</form:label>
                <form:errors path="choiceTexts[0]" cssClass="error" />
                <form:input type="text" path="choiceTexts[0]" cssClass="form-control" placeholder="Option 1" />
            </div>

            <div class="indexed-input-row">
                <form:label path="choiceTexts[1]">Choice 2</form:label>
                <form:errors path="choiceTexts[1]" cssClass="error" />
                <form:input type="text" path="choiceTexts[1]" cssClass="form-control" placeholder="Option 2" />
            </div>

            <div class="indexed-input-row">
                <form:label path="choiceTexts[2]">Choice 3</form:label>
                <form:errors path="choiceTexts[2]" cssClass="error" />
                <form:input type="text" path="choiceTexts[2]" cssClass="form-control" placeholder="Option 3" />
            </div>

            <div class="indexed-input-row">
                <form:label path="choiceTexts[3]">Choice 4</form:label>
                <form:errors path="choiceTexts[3]" cssClass="error" />
                <form:input type="text" path="choiceTexts[3]" cssClass="form-control" placeholder="Option 4" />
            </div>

            <div class="indexed-input-row">
                <form:label path="choiceTexts[4]">Choice 5</form:label>
                <form:errors path="choiceTexts[4]" cssClass="error" />
                <form:input type="text" path="choiceTexts[4]" cssClass="form-control" placeholder="Option 5" />
            </div>
        </div>

        <div class="form-actions">
            <input type="submit" value="Add Poll" class="btn" />
        </div>
    </form:form>
</div>

</body>
</html>