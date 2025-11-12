package com.proyecto.demo.repository;

import com.proyecto.demo.entity.Turno;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TurnoRepository extends JpaRepository<Turno, Long> {
    List<Turno> findByPacienteId(Long pacienteId);
    List<Turno> findByDoctorId(Long doctorId);
    List<Turno> findByServicioId(Long servicioId);
}