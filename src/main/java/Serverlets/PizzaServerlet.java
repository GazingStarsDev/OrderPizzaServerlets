package Serverlets;

import Models.PizzaType;
import Models.Topping;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.lang.reflect.Array;
import java.util.Arrays;
import java.util.List;

@WebServlet(urlPatterns = {"/pizzaChoose"})
public class PizzaServerlet extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/HTML; charset=UTF-8");

        req.setAttribute("listPizzaMenu", Arrays.asList(PizzaType.values()));
        req.setAttribute("toppingsList", Topping.values());

        req.getRequestDispatcher("formPizzaChoose.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String selectedName = req.getParameter("pizza");
        PizzaType chosenPizza = PizzaType.valueOf(selectedName);

        String pizzaName = req.getParameter("pizza");
        PizzaType pizza = PizzaType.valueOf(pizzaName);

        String[] toppingNames = req.getParameterValues("toppings");
        Topping[] toppings = toppingNames == null ? new Topping[0]
                : Arrays.stream(toppingNames).map(Topping::valueOf).toArray(Topping[]::new);

        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");
        String address = req.getParameter("address");

        req.setAttribute("chosenPizza", chosenPizza);
        req.getRequestDispatcher("pizzaResult.jsp").forward(req, resp);
    }

}
