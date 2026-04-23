<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>


<h2>学生管理</h2>

<form action="StudentList.action" method="get">

    <div class="search-area">

        <label for="f1">入学年度：</label>
        <select name="f1" id="f1">
            <option value="">--</option>
            <c:forEach var="y" begin="2021" end="2025">
                <option value="${y}" ${param.f1 == y ? "selected" : ""}>${y}</option>
            </c:forEach>
        </select>

        <label for="f2">クラス：</label>
        <select name="f2" id="f2">
            <option value="">--</option>
            <c:forEach var="c" items="${classList}">
                <option value="${c.classNum}" ${param.f2 == c.classNum ? "selected" : ""}>
                    ${c.className}
                </option>
            </c:forEach>
        </select>

        <label for="f3">
            <input type="checkbox" name="f3" id="f3" value="t"
                ${param.f3 == "t" ? "checked" : ""}>
            在学中
        </label>

        <button type="submit" value="11">絞り込み</button>

        <a href="StudentAdd.action" value="12">新規登録</a>

    </div>

</form>


<div class="result-count">
    <c:if test="${not empty studentList}">
        件数：${fn:length(studentList)}件
    </c:if>
</div>

<c:choose>


    <c:when test="${empty studentList}">
        <div class="no-result">学生情報が存在しませんでした</div>
    </c:when>

 
    <c:otherwise>
        <table class="list-table">
            <tr>
                <th>入学年度</th>
                <th>学生番号</th>
                <th>氏名</th>
                <th>クラス</th>
                <th>在学中</th>
                <th>変更</th>
            </tr>

            <c:forEach var="s" items="${studentList}">
                <tr>
                    <td>${s.entYear}</td>
                    <td>${s.studentNo}</td>
                    <td>${s.studentName}</td>
                    <td>${s.classNum}</td>
                    <td><c:if test="${s.isAttend}">○</c:if></td>
                    <td><a href="StudentEdit.action?student_no=${s.studentNo}" value="13">変更</a></td>
                </tr>
            </c:forEach>

        </table>
    </c:otherwise>

</c:choose>

