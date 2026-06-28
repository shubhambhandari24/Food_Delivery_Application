package com.tap.comparator;

import java.util.Comparator;
import com.tap.model.Restaurant;

public class SortByNameAZ implements Comparator<Restaurant> {
    public int compare(Restaurant r1, Restaurant r2) {
        return r1.getName().compareToIgnoreCase(r2.getName());
    }
}