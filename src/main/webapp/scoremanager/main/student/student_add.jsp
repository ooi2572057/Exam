<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../../../common/base.jsp" %>

<h2>学生情報登録</h2>

<form action="StudentAdd.action" method="post">

    <label>入学年度：</label>
    <select name="ent_year">
        <c:forEach var="y" items="${entYearList}">
            <option value="${y}" ${y == ent_year ? "selected" : ""}>${y}</option>
        </c:forEach>
    </select>
    <br><br>

    <label>学生番号：</label>
    <input type="text" name="no" value="${no}" placeholder="学生番号を入力してください">
    <br><br>

    <label>氏名：</label>
    <input type="text" name="name" value="${name}" placeholder="氏名を入力してください">
    <br><br>

    <label>クラス：</label>
    <select name="class_num">
        <c:forEach var="c" items="${classList}">
            <option value="${c.classNum}" ${c.classNum == class_num ? "selected" : ""}>
                ${c.className}
            </option>
        </c:forEach>
    </select>
    <br><br>

    <button type="submit" name="end" value="15">登録して終了</button>

    <a href="StudentList.action" value="10">戻る</a>

</form>

<%@ include file="../../../common/footer.jsp" %>