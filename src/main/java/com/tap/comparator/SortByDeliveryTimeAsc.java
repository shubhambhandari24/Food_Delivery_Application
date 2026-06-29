package com.tap.comparator;

import java.util.Comparator;
import com.tap.model.Restaurant;

public class SortByDeliveryTimeAsc implements Comparator<Restaurant> {
    public int compare(Restaurant r1, Restaurant r2) {
        return Integer.compare(r1.getDeliveryTime(), r2.getDeliveryTime());   
    }
}

