<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="../../../common/base.jsp" %>

<h2>学生情報変更</h2>

<form action="StudentEdit.action" method="post">

    <p>入学年度</p>
    <input type="text" name="ent_year" value="${ent_year}" readonly>

    <p>学生番号</p>
    <input type="text" name="no" value="${no}" readonly>

    <p>氏名</p>
    <input type="text" name="name" value="${name}" maxlength="30" required>

    <p>クラス</p>
    <select name="class_num">
        <c:forEach var="c" items="${classList}">
            <option value="${c}" ${c == class_num ? "selected" : ""}>${c}</option>
        </c:forEach>
    </select>

    <p>在学中</p>
    <input type="checkbox" name="is_attend" ${is_attend ? "checked" : ""}>

    <br><br>

    <input type="submit" value="変更">

</form>

<p><a href="StudentList.action">戻る</a></p>

<%@ include file="../../../common/footer.jsp" %>