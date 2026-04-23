package scoremanager.main;

import java.util.List;

import bean.School;
import bean.Student;
import dao.ClassNumDao;
import dao.StudentDao;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tool.Action;

public class StudentEditAction extends Action {

    @Override
    public void execute(HttpServletRequest req, HttpServletResponse res) throws Exception {

        req.setCharacterEncoding("UTF-8");

        School school = (School) req.getSession().getAttribute("school");

        ClassNumDao cDao = new ClassNumDao();
        List<String> classList = cDao.filter(school);
        req.setAttribute("classList", classList);

        if (!"POST".equals(req.getMethod())) {

            String studentNo = req.getParameter("no");

            StudentDao dao = new StudentDao();
            Student s = dao.get(studentNo);

            req.setAttribute("ent_year", s.getEntYear());
            req.setAttribute("no", s.getStudentNo());
            req.setAttribute("name", s.getStudentName());
            req.setAttribute("class_num", s.getClassNum());
            req.setAttribute("is_attend", s.isAttend());

            req.setAttribute("page", "student/student_update.jsp");
            return;
        }

        String entYear = req.getParameter("ent_year");
        String no = req.getParameter("no");
        String name = req.getParameter("name");
        String classNum = req.getParameter("class_num");
        boolean isAttend = req.getParameter("is_attend") != null;

        Student s = new Student();
        s.setEntYear(Integer.parseInt(entYear));
        s.setStudentNo(no);
        s.setStudentName(name);
        s.setClassNum(classNum);
        s.setAttend(isAttend);
        s.setSchool(school);

        StudentDao dao = new StudentDao();
        dao.update(s);

        req.setAttribute("page", "student/student_update_result.jsp");
    }
}