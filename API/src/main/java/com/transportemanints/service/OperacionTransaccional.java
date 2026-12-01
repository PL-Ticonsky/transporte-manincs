package com.transportemanints.service;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.*;
import java.util.function.Supplier;

@Service
public class OperacionTransaccional {
    @Transactional(rollbackFor=Exception.class,isolation=Isolation.SERIALIZABLE)
    public <T> T ejecutar(Supplier<T> operation) { return operation.get(); }
}
