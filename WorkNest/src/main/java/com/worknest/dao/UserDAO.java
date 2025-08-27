package com.worknest.dao;

import java.util.List;

import com.worknest.entities.User;

public interface UserDAO {
    Integer save(User user);
    void update(User user);
    void delete(Integer id);
    User findById(Integer id);
    User findByEmail(String email);
    User findByName(String name); 
    List<User> findAll();
}