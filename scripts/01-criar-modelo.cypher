// ====================================================================
// SISTEMA DE ATENDIMENTO MÉDICO - NEO4J
// Script de Criação do Modelo
// ====================================================================
// --------------------------------------------------------------------
// 1. LIMPEZA DO BANCO DE DADOS
// --------------------------------------------------------------------
MATCH (n) DETACH DELETE n;

// --------------------------------------------------------------------
// 2. CRIAÇÃO DAS ESPECIALIDADES
// --------------------------------------------------------------------
CREATE (:Especialidade {nome: "Pediatra"});
CREATE (:Especialidade {nome: "Oftalmologista"});
CREATE (:Especialidade {nome: "Cardiologista"});

// --------------------------------------------------------------------
// 3. CRIAÇÃO DOS MÉDICOS (6 médicos)
// --------------------------------------------------------------------
CREATE (:Medico {nome: "Dr. Carlos Silva", crm: "12345-SP"});
CREATE (:Medico {nome: "Dra. Ana Santos", crm: "23456-SP"});
CREATE (:Medico {nome: "Dr. Roberto Lima", crm: "34567-RJ"});
CREATE (:Medico {nome: "Dra. Mariana Costa", crm: "45678-RJ"});
CREATE (:Medico {nome: "Dr. Pedro Oliveira", crm: "56789-MG"});
CREATE (:Medico {nome: "Dra. Julia Ferreira", crm: "67890-MG"});

// --------------------------------------------------------------------
// 4. CRIAÇÃO DOS HOSPITAIS (5 hospitais)
// --------------------------------------------------------------------
CREATE (:Hospital {nome: "Hospital São Lucas", endereco: "Av. Paulista, 1000"});
CREATE (:Hospital {nome: "Hospital Santa Cruz", endereco: "Rua das Flores, 200"});
CREATE (:Hospital {nome: "Hospital Vida Nova", endereco: "Av. Brasil, 500"});
CREATE (:Hospital {nome: "Hospital Esperança", endereco: "Rua do Saúde, 350"});
CREATE (:Hospital {nome: "Hospital Bom Jesus", endereco: "Av. Central, 800"});

// --------------------------------------------------------------------
// 5. CRIAÇÃO DOS PLANOS DE SAÚDE (3 planos)
// --------------------------------------------------------------------
CREATE (:PlanoSaude {nome: "Amil", cobertura: "Nacional"});
CREATE (:PlanoSaude {nome: "Unimed", cobertura: "Regional"});
CREATE (:PlanoSaude {nome: "SulAmérica", cobertura: "Nacional"});

// --------------------------------------------------------------------
// 6. CRIAÇÃO DOS PACIENTES (5 pacientes)
// --------------------------------------------------------------------
CREATE (:Paciente {nome: "João Pereira", cpf: "111.222.333-44", telefone: "(11) 98765-4321"});
CREATE (:Paciente {nome: "Maria Souza", cpf: "222.333.444-55", telefone: "(11) 97654-3210"});
CREATE (:Paciente {nome: "Paulo Alves", cpf: "333.444.555-66", telefone: "(21) 96543-2109"});
CREATE (:Paciente {nome: "Lucia Martins", cpf: "444.555.666-77", telefone: "(21) 95432-1098"});
CREATE (:Paciente {nome: "Fernando Rocha", cpf: "555.666.777-88", telefone: "(31) 94321-0987"});

// --------------------------------------------------------------------
// 7. RELACIONAMENTOS: MÉDICOS COM ESPECIALIDADES
// --------------------------------------------------------------------
MATCH (m:Medico {nome: "Dr. Carlos Silva"}), (e:Especialidade {nome: "Pediatra"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

MATCH (m:Medico {nome: "Dra. Ana Santos"}), (e:Especialidade {nome: "Pediatra"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

MATCH (m:Medico {nome: "Dr. Roberto Lima"}), (e:Especialidade {nome: "Oftalmologista"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

MATCH (m:Medico {nome: "Dra. Mariana Costa"}), (e:Especialidade {nome: "Oftalmologista"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

MATCH (m:Medico {nome: "Dr. Pedro Oliveira"}), (e:Especialidade {nome: "Cardiologista"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

MATCH (m:Medico {nome: "Dra. Julia Ferreira"}), (e:Especialidade {nome: "Cardiologista"})
CREATE (m)-[:TEM_ESPECIALIDADE]->(e);

// --------------------------------------------------------------------
// 8. RELACIONAMENTOS: MÉDICOS COM HOSPITAIS
// --------------------------------------------------------------------
MATCH (m:Medico {nome: "Dr. Carlos Silva"}), (h:Hospital {nome: "Hospital São Lucas"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome: "Dr. Carlos Silva"}), (h:Hospital {nome: "Hospital Santa Cruz"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome: "Dra. Ana Santos"}), (h:Hospital {nome: "Hospital Vida Nova"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome: "Dr. Roberto Lima"}), (h:Hospital {nome: "Hospital São Lucas"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome: "Dr. Roberto Lima"}), (h:Hospital {nome: "Hospital Esperança"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome: "Dra. Mariana Costa"}), (h:Hospital {nome: "Hospital Bom Jesus"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome: "Dr. Pedro Oliveira"}), (h:Hospital {nome: "Hospital Santa Cruz"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome: "Dr. Pedro Oliveira"}), (h:Hospital {nome: "Hospital Esperança"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome: "Dra. Julia Ferreira"}), (h:Hospital {nome: "Hospital São Lucas"})
CREATE (m)-[:ATENDE_EM]->(h);

MATCH (m:Medico {nome: "Dra. Julia Ferreira"}), (h:Hospital {nome: "Hospital Vida Nova"})
CREATE (m)-[:ATENDE_EM]->(h);

// --------------------------------------------------------------------
// 9. RELACIONAMENTOS: MÉDICOS COM PLANOS DE SAÚDE
// --------------------------------------------------------------------
MATCH (m:Medico {nome: "Dr. Carlos Silva"}), (p:PlanoSaude {nome: "Amil"})
CREATE (m)-[:ACEITA_PLANO]->(p);

MATCH (m:Medico {nome: "Dr. Carlos Silva"}), (p:PlanoSaude {nome: "Unimed"})
CREATE (m)-[:ACEITA_PLANO]->(p);

MATCH (m:Medico {nome: "Dra. Ana Santos"}), (p:PlanoSaude {nome: "Unimed"})
CREATE (m)-[:ACEITA_PLANO]->(p);

MATCH (m:Medico {nome: "Dra. Ana Santos"}), (p:PlanoSaude {nome: "SulAmérica"})
CREATE (m)-[:ACEITA_PLANO]->(p);

MATCH (m:Medico {nome: "Dr. Roberto Lima"}), (p:PlanoSaude {nome: "Amil"})
CREATE (m)-[:ACEITA_PLANO]->(p);

MATCH (m:Medico {nome: "Dra. Mariana Costa"}), (p:PlanoSaude {nome: "SulAmérica"})
CREATE (m)-[:ACEITA_PLANO]->(p);

MATCH (m:Medico {nome: "Dr. Pedro Oliveira"}), (p:PlanoSaude {nome: "Amil"})
CREATE (m)-[:ACEITA_PLANO]->(p);

MATCH (m:Medico {nome: "Dr. Pedro Oliveira"}), (p:PlanoSaude {nome: "Unimed"})
CREATE (m)-[:ACEITA_PLANO]->(p);

MATCH (m:Medico {nome: "Dra. Julia Ferreira"}), (p:PlanoSaude {nome: "Unimed"})
CREATE (m)-[:ACEITA_PLANO]->(p);

MATCH (m:Medico {nome: "Dra. Julia Ferreira"}), (p:PlanoSaude {nome: "SulAmérica"})
CREATE (m)-[:ACEITA_PLANO]->(p);

// --------------------------------------------------------------------
// 10. RELACIONAMENTOS: PACIENTES COM PLANOS DE SAÚDE
// --------------------------------------------------------------------
MATCH (pac:Paciente {nome: "João Pereira"}), (pl:PlanoSaude {nome: "Amil"})
CREATE (pac)-[:POSSUI_PLANO]->(pl);

MATCH (pac:Paciente {nome: "Maria Souza"}), (pl:PlanoSaude {nome: "Unimed"})
CREATE (pac)-[:POSSUI_PLANO]->(pl);

MATCH (pac:Paciente {nome: "Paulo Alves"}), (pl:PlanoSaude {nome: "SulAmérica"})
CREATE (pac)-[:POSSUI_PLANO]->(pl);

MATCH (pac:Paciente {nome: "Lucia Martins"}), (pl:PlanoSaude {nome: "Unimed"})
CREATE (pac)-[:POSSUI_PLANO]->(pl);

MATCH (pac:Paciente {nome: "Fernando Rocha"}), (pl:PlanoSaude {nome: "Amil"})
CREATE (pac)-[:POSSUI_PLANO]->(pl);

// --------------------------------------------------------------------
// 11. CRIAÇÃO DAS CONSULTAS (10 consultas com histórico)
// --------------------------------------------------------------------
MATCH (pac:Paciente {nome: "João Pereira"}), (med:Medico {nome: "Dr. Carlos Silva"})
CREATE (pac)-[:FEZ_CONSULTA {data: "2024-01-15", motivo: "Check-up infantil"}]->(med);

MATCH (pac:Paciente {nome: "João Pereira"}), (med:Medico {nome: "Dr. Pedro Oliveira"})
CREATE (pac)-[:FEZ_CONSULTA {data: "2024-03-20", motivo: "Dor no peito"}]->(med);

MATCH (pac:Paciente {nome: "Maria Souza"}), (med:Medico {nome: "Dra. Ana Santos"})
CREATE (pac)-[:FEZ_CONSULTA {data: "2024-02-10", motivo: "Vacinação"}]->(med);

MATCH (pac:Paciente {nome: "Maria Souza"}), (med:Medico {nome: "Dr. Roberto Lima"})
CREATE (pac)-[:FEZ_CONSULTA {data: "2024-04-05", motivo: "Exame de vista"}]->(med);

MATCH (pac:Paciente {nome: "Paulo Alves"}), (med:Medico {nome: "Dra. Mariana Costa"})
CREATE (pac)-[:FEZ_CONSULTA {data: "2024-01-25", motivo: "Problema de visão"}]->(med);

MATCH (pac:Paciente {nome: "Paulo Alves"}), (med:Medico {nome: "Dra. Julia Ferreira"})
CREATE (pac)-[:FEZ_CONSULTA {data: "2024-05-12", motivo: "Hipertensão"}]->(med);

MATCH (pac:Paciente {nome: "Lucia Martins"}), (med:Medico {nome: "Dr. Pedro Oliveira"})
CREATE (pac)-[:FEZ_CONSULTA {data: "2024-02-28", motivo: "Arritmia cardíaca"}]->(med);

MATCH (pac:Paciente {nome: "Lucia Martins"}), (med:Medico {nome: "Dra. Ana Santos"})
CREATE (pac)-[:FEZ_CONSULTA {data: "2024-06-18", motivo: "Consulta preventiva"}]->(med);

MATCH (pac:Paciente {nome: "Fernando Rocha"}), (med:Medico {nome: "Dr. Carlos Silva"})
CREATE (pac)-[:FEZ_CONSULTA {data: "2024-03-08", motivo: "Febre alta"}]->(med);

MATCH (pac:Paciente {nome: "Fernando Rocha"}), (med:Medico {nome: "Dr. Roberto Lima"})
CREATE (pac)-[:FEZ_CONSULTA {data: "2024-07-22", motivo: "Miopia"}]->(med);

// --------------------------------------------------------------------
// 12. VISUALIZAR O GRAFO COMPLETO
// --------------------------------------------------------------------
MATCH (n)-[r]->(m) 
RETURN n, r, m;