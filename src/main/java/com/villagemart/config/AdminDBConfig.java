package com.villagemart.config;

import java.util.Map;

import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.boot.autoconfigure.jdbc.DataSourceProperties;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.orm.jpa.JpaTransactionManager;
import org.springframework.orm.jpa.LocalContainerEntityManagerFactoryBean;
import org.springframework.orm.jpa.vendor.HibernateJpaVendorAdapter;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.annotation.EnableTransactionManagement;

import jakarta.persistence.EntityManagerFactory;

@Configuration
@EnableTransactionManagement
@EnableJpaRepositories(
        basePackages = "com.villagemart.repository.admin",
        entityManagerFactoryRef = "adminEntityManagerFactory",
        transactionManagerRef = "adminTransactionManager"
)
public class AdminDBConfig {

    // ✅ ADMIN DATASOURCE PROPERTIES (THIS FIXES jdbcUrl ERROR)
    @Bean
    @Qualifier("adminDataSourceProperties")
    public DataSourceProperties adminDataSourceProperties() {
        DataSourceProperties props = new DataSourceProperties();
        props.setUrl("jdbc:mysql://localhost:3306/villagemart_admin");
        props.setUsername("root");
        props.setPassword("admin");
        props.setDriverClassName("com.mysql.cj.jdbc.Driver");
        return props;
    }

    // ✅ REAL ADMIN DATASOURCE
    @Bean(name = "adminDataSource")
    public DataSource adminDataSource(
            @Qualifier("adminDataSourceProperties") DataSourceProperties props) {
        return props.initializeDataSourceBuilder().build();
    }

    // ✅ ADMIN ENTITY MANAGER
    @Bean(name = "adminEntityManagerFactory")
    public LocalContainerEntityManagerFactoryBean adminEntityManagerFactory(
            @Qualifier("adminDataSource") DataSource dataSource) {

        LocalContainerEntityManagerFactoryBean emf = new LocalContainerEntityManagerFactoryBean();
        emf.setDataSource(dataSource);
        emf.setPackagesToScan("com.villagemart.model.admin");
        emf.setJpaVendorAdapter(new HibernateJpaVendorAdapter());

        emf.setJpaPropertyMap(Map.of(
                "hibernate.hbm2ddl.auto", "update",
                "hibernate.dialect", "org.hibernate.dialect.MySQLDialect",
                "hibernate.show_sql", "true"
        ));

        return emf;
    }

    // ✅ ADMIN TRANSACTION MANAGER
    @Bean(name = "adminTransactionManager")
    public PlatformTransactionManager adminTransactionManager(
            @Qualifier("adminEntityManagerFactory") EntityManagerFactory emf) {
        return new JpaTransactionManager(emf);
    }
}
