package dao;

import java.sql.SQLException;

import java.util.List;
import java.util.Optional;

public interface GenericDao<T> {
    boolean create(T entity) throws SQLException, ClassNotFoundException;
    Optional<T> getById(String id) throws SQLException;
    List<T> getAll() throws SQLException;
    boolean update( T entity) throws SQLException;
    boolean delete(String id) throws SQLException;
}
