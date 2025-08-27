package com.worknest.dao;

import java.util.List;

import com.worknest.entities.Task;

public interface TaskDAO {
    Integer save(Task task);
    void update(Task task);
    void delete(Integer id);
    Task findById(Integer id);
    List<Task> findAll();
    List<Task> findByUser(Integer userId);
    List<Task> findByStatus(String status); 
    List<Task> findByAssignedBy(Integer adminId); 
}