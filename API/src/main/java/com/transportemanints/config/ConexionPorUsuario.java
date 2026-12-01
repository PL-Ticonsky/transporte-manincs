package com.transportemanints.config;

import org.springframework.context.annotation.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.jdbc.datasource.AbstractDataSource;
import org.springframework.jdbc.datasource.DataSourceTransactionManager;
import org.springframework.transaction.PlatformTransactionManager;
import javax.sql.DataSource;
import java.sql.*;

@Configuration
public class ConexionPorUsuario {
    @Bean
    DataSource dataSource(@Value("${spring.datasource.url}") String url) {
        return new AbstractDataSource() {
            @Override public Connection getConnection() throws SQLException {
                return DriverManager.getConnection(url,IdentidadConexion.usuario(),IdentidadConexion.clave());
            }
            @Override public Connection getConnection(String user,String password) throws SQLException {
                return DriverManager.getConnection(url,user,password);
            }
        };
    }
    @Bean
    PlatformTransactionManager transactionManager(DataSource source) {
        return new DataSourceTransactionManager(source);
    }
}
