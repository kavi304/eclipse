package model;

public class Movie {
    private int id;
    private String name;
    private int price;

    public Movie(int id, String name, int price) {
        this.id = id;
        this.name = name;
        this.price = price;
    }

    // getters
    public int getId() { return id; }
    public String getName() { return name; }
    public int getPrice() { return price; }
}
