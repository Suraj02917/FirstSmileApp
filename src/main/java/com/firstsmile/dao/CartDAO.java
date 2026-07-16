package com.firstsmile.dao;

import java.util.List;

import com.firstsmile.dto.CartItem;

public interface CartDAO {
    void addCartItem(CartItem item);
    List<CartItem> getItemsByOrderId(Integer order_id);
}