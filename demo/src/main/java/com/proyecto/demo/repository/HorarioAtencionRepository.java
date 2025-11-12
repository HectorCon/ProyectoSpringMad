package com.proyecto.demo.repository;

import com.proyecto.demo.entity.HorarioAtencion;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface HorarioAtencionRepository extends JpaRepository<HorarioAtencion, Long> {
    List<HorarioAtencion> findByDoctorId(Long doctorId);
    List<HorarioAtencion> findByDoctorIdAndActivoTrue(Long doctorId);
}