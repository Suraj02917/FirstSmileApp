package com.firstsmile.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.firstsmile.connection.Connector;
import com.firstsmile.dao.CartDAO;
import com.firstsmile.dto.CartItem;

public class CartDAOImpl implements CartDAO {

    private Connection con;
    public CartDAOImpl() {
        this.con = Connector.requestConnection();
    }

    @Override
    public void addCartItem(CartItem item) {
      
        String query = "insert into cart values (?,?,?)";
        try {
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, item.getQuantity());
            ps.setInt(2, item.getOrder_id());
            ps.setInt(3, item.getProduct_id());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<CartItem> getItemsByOrderId(Integer order_id) {
        List<CartItem> items = new ArrayList<CartItem>();
        String query = "select * from cart where order_id = ?";
        try {
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, order_id);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                CartItem item = new CartItem();
                item.setQuantity(rs.getInt("quantity"));
                item.setOrder_id(rs.getInt("order_id"));
                item.setProduct_id(rs.getInt("product_id"));
                items.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }
}