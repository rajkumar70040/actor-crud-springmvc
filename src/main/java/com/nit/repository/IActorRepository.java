package com.nit.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.nit.entity.ActorEntity;

public interface IActorRepository extends JpaRepository<ActorEntity, Integer> {
}