package servlets;

import entities.Student;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/registration-form")
public class RegistrationForm extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // Lấy dữ liệu từ form
        String firstName = request.getParameter("txtFirstName");
        String lastName  = request.getParameter("txtLastName");
        String email     = request.getParameter("email");
        String mobile    = request.getParameter("txtMobileNumber");
        String gender    = request.getParameter("gender");
        String address   = request.getParameter("textareaAddress");
        String city      = request.getParameter("txtCity");
        String pinCode   = request.getParameter("txtPinCode");
        String state     = request.getParameter("txtState");
        String country   = request.getParameter("country");

        String[] hobbiesArr = request.getParameterValues("hobbies");
        String hobbies = (hobbiesArr != null) ? String.join(", ", hobbiesArr) : "";

        String day   = request.getParameter("day");
        String month = request.getParameter("month");
        String year  = request.getParameter("year");
        String birthdate = day + "-" + month + "-" + year;

        // Tạo đối tượng Student
        Student sv = new Student();
        sv.setFirstName(firstName);
        sv.setLastName(lastName);
        sv.setEmail(email);
        sv.setMobileNumber(mobile);
        sv.setGender(gender);
        sv.setAddress(address);
        sv.setCity(city);
        sv.setPinCode(pinCode);
        sv.setState(state);
        sv.setCountry(country);
        sv.setHobbies(hobbies);
        sv.setBirthdate(birthdate);

        // Gửi qua JSP
        request.setAttribute("student", sv);
        RequestDispatcher rd = request.getRequestDispatcher("result-form.jsp");
        rd.forward(request, response);
    }
}