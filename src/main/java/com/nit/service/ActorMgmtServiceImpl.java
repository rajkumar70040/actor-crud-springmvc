package com.nit.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nit.entity.ActorEntity;
import com.nit.exception.ActorNotFoundException;
import com.nit.repository.IActorRepository;
import com.nit.vo.ActorVo;

@Service
public class ActorMgmtServiceImpl implements IActorMgmtService {

    @Autowired
    private IActorRepository actorrepo;

    @Override
    public List<ActorVo> showAllActors() {
        // Use repo to fetch all entities
        List<ActorEntity> listEntities = actorrepo.findAll();

        // Convert List<Entity> to List<Vo>
        List<ActorVo> listVo = new ArrayList<>();
        listEntities.forEach(entity -> {
            ActorVo vo = new ActorVo();
            BeanUtils.copyProperties(entity, vo);
            listVo.add(vo);
        });

        return listVo;
    }

    @Override
    public String registerActor(ActorVo vo) {
        // Convert Vo class object to entity class object
        ActorEntity entity = new ActorEntity();
        BeanUtils.copyProperties(vo, entity);
        entity.setCreatedBy(System.getProperty("os.name"));

        // Use repo
        int idVal = actorrepo.save(entity).getAid();
        return "Actor Obj is saved with the id value:: " + idVal;
    }

    @Override
    public ActorVo showActorById(int id) {
        // Load the object
        ActorEntity entity = actorrepo.findById(id)
                .orElseThrow(() -> new ActorNotFoundException("Invalid Actor Id"));
        // Convert Entity to VO
        ActorVo vo = new ActorVo();
        BeanUtils.copyProperties(entity, vo);
        return vo;
    }

    @Override
    public String updateActor(ActorVo vo) {
        // Load actor object
        ActorEntity entity = actorrepo.findById(vo.getAid())
                .orElseThrow(() -> new ActorNotFoundException("Invalid Id"));

        // Copy updated data
        BeanUtils.copyProperties(vo, entity);

        // Save (update) object
        actorrepo.save(entity);
        return "Actor with Id " + vo.getAid() + " has been updated successfully.";
    }

    @Override
    public String deleteActor(int id) {
        ActorEntity entity = actorrepo.findById(id)
                .orElseThrow(() -> new ActorNotFoundException("Invalid Id"));

        actorrepo.delete(entity);
        return id + " Actor is deleted";
    }
}
