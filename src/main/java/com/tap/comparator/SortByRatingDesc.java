package com.tap.comparator;

import java.util.Comparator;
import com.tap.model.Restaurant;

public class SortByRatingDesc implements Comparator<Restaurant> {
    public int compare(Restaurant r1, Restaurant r2) {
        return Double.compare(r2.getRating(), r1.getRating());
    }
}