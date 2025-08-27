package com.worknest.services;

import java.util.List;

import com.worknest.entities.User;

public interface UserService {
    Integer register(User user);
    void update(User user);
    void delete(Integer id);
    User get(Integer id);
    User getByEmail(String email);
    User getByName(String name);
    List<User> listAll();
}