package com.nit.service;

import java.util.List;
import com.nit.vo.ActorVo;

public interface IActorMgmtService {

    List<ActorVo> showAllActors();

    String registerActor(ActorVo vo);

    ActorVo showActorById(int id);

    String updateActor(ActorVo vo);

    String deleteActor(int id);
}
