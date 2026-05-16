#Guide de création de la base Neo4j AuraDB – Champions League

1. Réinitialiser la base (optionnel)

Supprimer tous les nœuds et relations existants :

MATCH (n) DETACH DELETE n

2. Importer le fichier CSV dans AuraDB : champions_league_matches.csv

3.  Modèle du graphe
nœuds: (:Team) (:Match) (:Referee) (:Stadium)
Relations :
(Team)-[:PLAYED_HOME]->(Match)

(Team)-[:PLAYED_AWAY]->(Match)

(Match)-[:OFFICIATED_BY]->(Referee)

(Match)-[:PLAYED_IN]->(Stadium)

4. Créer les équipes
Créer les équipes à domicile et à l’extérieur :

LOAD CSV WITH HEADERS FROM ‘file:///champions_league_matches.csv’ AS row

MERGE (:Team {name: row.home_team})

MERGE (:Team {name: row.away_team})

Vérification :

MATCH (t:Team) RETURN t LIMIT 20

5. Créer les arbitres

LOAD CSV WITH HEADERS FROM ‘file:///champions_league_matches.csv’ AS row

MERGE (:Referee {name: row.referee})

Vérification :

MATCH (r:Referee) RETURN r LIMIT 20

6. Créer les stades

LOAD CSV WITH HEADERS FROM ‘file:///champions_league_matches.csv’ AS row

MERGE (:Stadium {name: row.venue})

Vérification :

MATCH (s:Stadium) RETURN s LIMIT 20

7. Créer les matchs

Chaque ligne du CSV correspond à un match :

LOAD CSV WITH HEADERS FROM ‘file:///champions_league_matches.csv’ AS row

CREATE (m:Match { date: row.date, home_goals: toInteger(row.home_goals),
away_goals: toInteger(row.away_goals) })

Vérification :

MATCH (m:Match) RETURN m LIMIT 20

8. Créer les relations équipes → match

Relier les équipes aux matchs :

LOAD CSV WITH HEADERS FROM ‘file:///champions_league_matches.csv’ AS row

MATCH (home:Team {name: row.home_team}) MATCH (away:Team {name:
row.away_team})

CREATE (m:Match { date: row.date })

MERGE (home)-[:PLAYED_HOME]->(m) MERGE (away)-[:PLAYED_AWAY]->(m)

9. Créer les relations arbitre → match

LOAD CSV WITH HEADERS FROM ‘file:///champions_league_matches.csv’ AS row

MATCH (r:Referee {name: row.referee})

CREATE (m:Match { date: row.date })

MERGE (m)-[:OFFICIATED_BY]->(r)

10. Créer les relations stade → match

LOAD CSV WITH HEADERS FROM ‘file:///champions_league_matches.csv’ AS row

MATCH (s:Stadium {name: row.venue})

CREATE (m:Match { date: row.date })

MERGE (m)-[:PLAYED_IN]->(s)

11. Vérification globale du graphe

Afficher le graphe :

MATCH (n) RETURN n LIMIT 100

Voir les équipes liées aux matchs :

MATCH (t:Team)-[:PLAYED_HOME]->(m:Match) RETURN t,m LIMIT 20

Voir les arbitres :

MATCH (m:Match)-[:OFFICIATED_BY]->(r:Referee) RETURN m,r LIMIT 20
