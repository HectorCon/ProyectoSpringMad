package com.proyecto.demo.repository;

import com.proyecto.demo.entity.TipoTurno;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TipoTurnoRepository extends JpaRepository<TipoTurno, Long> {
    List<TipoTurno> findByActivoTrue();
}