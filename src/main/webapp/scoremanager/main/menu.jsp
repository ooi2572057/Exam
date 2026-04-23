<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="../../common/base.jsp" %>

<h2>メニュー</h2>

<div class="menu-container">

    <div class="menu-item">
        <a href="../student/StudentList.action">学生管理</a>
    </div>

    <div class="menu-item">
        <a href="../score/ScoreList.action">成績管理</a>
    </div>

    <div class="menu-item">
        <a href="../score/ScoreAdd.action">成績登録</a>
    </div>

    <div class="menu-item">
        <a href="../score/ScoreReference.action">成績参照</a>
    </div>

    <div class="menu-item">
        <a href="../subject/SubjectList.action">科目管理</a>
    </div>

</div>

<%@ include file="../../common/footer.jsp" %>