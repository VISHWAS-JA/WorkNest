package com.worknest.services;

import java.util.List;

import com.worknest.entities.Task;

public interface TaskService {
    Integer add(Task task);
    void update(Task task);
    void delete(Integer id);
    Task get(Integer id);
    List<Task> listAll();
    List<Task> listByUser(Integer userId);
    List<Task> listByStatus(String status); 
    List<Task> listByAssignedBy(Integer adminId); 
}