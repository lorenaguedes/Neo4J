// ====================================================================
// SISTEMA DE ATENDIMENTO MÉDICO - NEO4J
// Consultas Solicitadas
// ====================================================================

// --------------------------------------------------------------------
// CONSULTA 1: Listar médicos de uma especialidade específica
// --------------------------------------------------------------------
// Objetivo: Encontrar todos os pediatras do sistema
MATCH (m:Medico)-[:TEM_ESPECIALIDADE]->(e:Especialidade {nome: "Pediatra"})
RETURN m.nome AS Medico, m.crm AS CRM, e.nome AS Especialidade;

// Resultado esperado: 2 pediatras (Dr. Carlos Silva e Dra. Ana Santos)


// --------------------------------------------------------------------
// CONSULTA 2: Encontrar médicos que aceitam um determinado plano de saúde
// --------------------------------------------------------------------
// Objetivo: Listar médicos que aceitam o plano Unimed
MATCH (m:Medico)-[:ACEITA_PLANO]->(p:PlanoSaude {nome: "Unimed"})
RETURN m.nome AS Medico, m.crm AS CRM, p.nome AS PlanoSaude
ORDER BY m.nome;

// Resultado esperado: 4 médicos que aceitam Unimed


// --------------------------------------------------------------------
// CONSULTA 3: Listar hospitais e os médicos que atendem neles
// --------------------------------------------------------------------
// Objetivo: Ver a distribuição de médicos por hospital
MATCH (h:Hospital)<-[:ATENDE_EM]-(m:Medico)
RETURN h.nome AS Hospital, 
       h.endereco AS Endereco, 
       collect(m.nome) AS Medicos,
       count(m) AS QuantidadeMedicos
ORDER BY h.nome;

// Resultado esperado: 5 hospitais com suas listas de médicos


// --------------------------------------------------------------------
// CONSULTA 4: Obter todas as consultas de um paciente
// --------------------------------------------------------------------
// Objetivo: Ver o histórico completo de consultas do João Pereira
MATCH (pac:Paciente {nome: "João Pereira"})-[c:FEZ_CONSULTA]->(med:Medico)
RETURN pac.nome AS Paciente, 
       med.nome AS Medico, 
       c.data AS Data, 
       c.motivo AS Motivo
ORDER BY c.data;

// Resultado esperado: 2 consultas do João Pereira


// --------------------------------------------------------------------
// CONSULTA 5: Listar especialidades disponíveis em determinado hospital
// --------------------------------------------------------------------
// Objetivo: Quais especialidades estão disponíveis no Hospital São Lucas
MATCH (h:Hospital {nome: "Hospital São Lucas"})<-[:ATENDE_EM]-(m:Medico)-[:TEM_ESPECIALIDADE]->(e:Especialidade)
RETURN h.nome AS Hospital, 
       collect(DISTINCT e.nome) AS Especialidades,
       count(DISTINCT e) AS QuantidadeEspecialidades;

// Resultado esperado: 3 especialidades no Hospital São Lucas


// --------------------------------------------------------------------
// CONSULTA 6: Listar todos os médicos que podem atender ao plano de saúde de um paciente
// --------------------------------------------------------------------
// Objetivo: Encontrar médicos compatíveis com o plano do João Pereira
MATCH (pac:Paciente {nome: "João Pereira"})-[:POSSUI_PLANO]->(pl:PlanoSaude)
MATCH (m:Medico)-[:ACEITA_PLANO]->(pl)
MATCH (m)-[:TEM_ESPECIALIDADE]->(e:Especialidade)
RETURN pac.nome AS Paciente, 
       pl.nome AS PlanoSaude, 
       m.nome AS Medico, 
       e.nome AS Especialidade
ORDER BY e.nome, m.nome;

// Resultado esperado: Médicos que aceitam Amil


// --------------------------------------------------------------------
// CONSULTA 7: Exibir o total de consultas realizadas por médico
// --------------------------------------------------------------------
// Objetivo: Ranking de médicos por número de consultas
MATCH (m:Medico)<-[c:FEZ_CONSULTA]-()
RETURN m.nome AS Medico, 
       m.crm AS CRM, 
       count(c) AS TotalConsultas
ORDER BY TotalConsultas DESC, m.nome;

// Resultado esperado: 6 médicos com suas quantidades de consultas


// ====================================================================
// CONSULTAS EXTRAS (BÔNUS)
// ====================================================================

// Ver estatísticas gerais do sistema
MATCH (n)
RETURN labels(n)[0] AS TipoNo, count(n) AS Quantidade
ORDER BY Quantidade DESC;

// Ver distribuição de consultas por especialidade
MATCH (pac:Paciente)-[:FEZ_CONSULTA]->(med:Medico)-[:TEM_ESPECIALIDADE]->(esp:Especialidade)
RETURN esp.nome AS Especialidade, count(*) AS TotalConsultas
ORDER BY TotalConsultas DESC;

// Pacientes sem consultas
MATCH (p:Paciente)
WHERE NOT (p)-[:FEZ_CONSULTA]->()
RETURN p.nome AS Paciente, p.cpf AS CPF;