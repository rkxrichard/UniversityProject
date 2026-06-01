package ru.kchgu.app.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ru.kchgu.app.entities.RatingHistory;

@Repository
public interface RatingHistoryRepository extends JpaRepository<RatingHistory, Long> {
}
