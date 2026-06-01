package ru.kchgu.app.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ru.kchgu.app.entities.User;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
}
