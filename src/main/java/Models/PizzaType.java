package Models;

public enum PizzaType {
    MARGARITA("Маргарита", "Margarita"),
    FOUR_CHEESES("Четыре сыра", "FourCheeses"),
    CAPRICCIOSA("Капричоза", "Capricciosa"),
    HAWAIIAN("Гавайская", "Hawaiian");

    private final String description;
    private final String descriptionEngl;

    PizzaType(String description, String descriptionEngl) {
        this.description = description;
        this.descriptionEngl = descriptionEngl;
    }

    public String getDescription() {
        return description;
    }

    public String getDescriptionEngl() {
        return descriptionEngl;
    }
}
