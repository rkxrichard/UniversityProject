package ru.kchgu.app.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ru.kchgu.app.entities.Participation;

@Repository
public interface ParticipationRepository extends JpaRepository<Participation, Long> {
}
