package scoremanager.main;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import bean.School;
import bean.Student;
import dao.ClassNumDao;
import dao.StudentDao;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tool.Action;

public class StudentAddAction extends Action {

    @Override
    public void execute(HttpServletRequest req, HttpServletResponse res) throws Exception {

        req.setCharacterEncoding("UTF-8");

        School school = (School) req.getSession().getAttribute("school");

        List<Integer> entYearList = new ArrayList<>();
        int year = LocalDate.now().getYear();
        for (int i = year - 10; i <= year + 10; i++) {
            entYearList.add(i);
        }
        req.setAttribute("entYearList", entYearList);

        ClassNumDao cDao = new ClassNumDao();
        List<String> classList = cDao.filter(school);
        req.setAttribute("classList", classList);

        if ("POST".equals(req.getMethod())) {

            String entYear = req.getParameter("ent_year");
            String no = req.getParameter("no");
            String name = req.getParameter("name");
            String classNum = req.getParameter("class_num");

            req.setAttribute("ent_year", entYear);
            req.setAttribute("no", no);
            req.setAttribute("name", name);
            req.setAttribute("class_num", classNum);

            Student s = new Student();
            s.setEntYear(Integer.parseInt(entYear));
            s.setStudentNo(no);
            s.setStudentName(name);
            s.setClassNum(classNum);
            s.setAttend(true);
            s.setSchool(school);

            StudentDao dao = new StudentDao();
            dao.insert(s);

            req.setAttribute("page", "student/student_add_result.jsp");
            return;
        }

        req.setAttribute("page", "student/student_add.jsp");
    }
}