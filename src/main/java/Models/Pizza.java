package Models;

import java.util.List;

public class Pizza {
//    public static final List<String> pizzaTypeList = List.of("d","s");

    private PizzaType pt;
    private List<String> pizzaToppings;

    public Pizza() {
    }


    public Pizza(PizzaType pt, List<String> pizzaToppings) {
        this.setPt(pt);
        this.setPizzaToppings(pizzaToppings);
    }

    public PizzaType getPt() {
        return pt;
    }

    public void setPt(PizzaType pt) {
        this.pt = pt;
    }

    public List<String> getPizzaToppings() {
        return pizzaToppings;
    }

    public void setPizzaToppings(List<String> pizzaToppings) {
        this.pizzaToppings = pizzaToppings;
    }
}
