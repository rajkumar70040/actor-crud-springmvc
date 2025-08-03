package com.nit.exception;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ResponseStatus;

@ResponseStatus(value=HttpStatus.BAD_GATEWAY)
public class ActorNotFoundException extends RuntimeException {
    
    private static final long serialVersionUID = 1L;

    public ActorNotFoundException() {
        super();
    }

    public ActorNotFoundException(String msg) {
        super(msg);
    }
}
