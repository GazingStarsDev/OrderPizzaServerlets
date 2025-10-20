package Models;

public enum Topping {
    OLIVES("Оливки"),
    MUSHROOMS("Грибы"),
    BACON("Бекон"),
    ONION("Лук"),
    EXTRA_CHEESE("Доп. сыр");

    private final String description;

    Topping(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }
}
