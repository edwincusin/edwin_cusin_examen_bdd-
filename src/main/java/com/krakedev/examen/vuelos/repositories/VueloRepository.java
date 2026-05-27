package com.krakedev.examen.vuelos.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.krakedev.examen.vuelos.entities.Vuelo;

@Repository
public interface VueloRepository extends JpaRepository<Vuelo, Long>{

	@Query ("SELECT v FROM Vuelo v WHERE v.precioBoleto >:valor")
	List<Vuelo> findByPrecioBoletoMayorA(@Param("valor") double valor);
	
}
