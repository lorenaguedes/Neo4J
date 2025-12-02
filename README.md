# Sistema de Atendimento Médico - Neo4j

## 👥 Aluno
- **Nome:** Lorena Guedes
- **RA:** 227468
- **Disciplina:** Banco de Dados NoSQL
- **Data:** Dezembro/2025

## 📋 Descrição do Projeto

Sistema de gerenciamento de atendimento médico utilizando banco de dados orientado a grafos Neo4j.

### Entidades Modeladas:
- **Médico**: Profissionais de saúde com CRM
- **Especialidade**: Pediatra, Oftalmologista, Cardiologista
- **Paciente**: Pessoas atendidas no sistema
- **Plano de Saúde**: Convênios médicos
- **Hospital**: Estabelecimentos de saúde
- **Consulta**: Histórico de atendimentos

### Relacionamentos:
- Médico **TEM_ESPECIALIDADE** → Especialidade
- Médico **ATENDE_EM** → Hospital
- Médico **ACEITA_PLANO** → Plano de Saúde
- Paciente **POSSUI_PLANO** → Plano de Saúde
- Paciente **FEZ_CONSULTA** → Médico (com atributos: data, motivo)

## 📊 Estatísticas do Modelo

- **Nós criados:** 22
  - 3 Especialidades
  - 6 Médicos
  - 5 Hospitais
  - 3 Planos de Saúde
  - 5 Pacientes

- **Relacionamentos criados:** 41
  - 6 TEM_ESPECIALIDADE
  - 10 ATENDE_EM
  - 10 ACEITA_PLANO
  - 5 POSSUI_PLANO
  - 10 FEZ_CONSULTA

## 🚀 Como Executar

### Usando Neo4j AuraDB (Nuvem):
1. Acesse: https://console.neo4j.io/
2. Crie uma instância gratuita
3. Execute o script `scripts/01-criar-modelo.cypher`
4. Execute as consultas em `scripts/02-consultas.cypher`

### Usando Docker (Local):
```bash
docker run -d \
  --name neo4j \
  -p 7474:7474 -p 7687:7687 \
  -e NEO4J_AUTH=neo4j/senha123 \
  neo4j:5
```

Acesse: http://localhost:7474

## 📸 Diagrama do Grafo

![Diagrama do Sistema Médico](imagens/diagrama-grafo.png)

## 🔍 Consultas Implementadas

1. ✅ Listar médicos de uma especialidade específica
2. ✅ Encontrar médicos que aceitam um determinado plano de saúde
3. ✅ Listar hospitais e os médicos que atendem neles
4. ✅ Obter todas as consultas de um paciente
5. ✅ Listar especialidades disponíveis em determinado hospital
6. ✅ Listar todos os médicos que podem atender ao plano de saúde de um paciente
7. ✅ Exibir o total de consultas realizadas por médico

## 📝 Tecnologias Utilizadas

- Neo4j 5.x
- Cypher Query Language
- Neo4j Browser / AuraDB



- [Neo4j Documentation](https://neo4j.com/docs/)
- [Cypher Manual](https://neo4j.com/docs/cypher-manual/current/)
- Material do Professor
