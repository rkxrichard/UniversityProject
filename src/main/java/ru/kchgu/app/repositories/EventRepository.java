package ru.kchgu.app.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ru.kchgu.app.entities.Event;

@Repository
public interface EventRepository extends JpaRepository<Event, Long> {
}
