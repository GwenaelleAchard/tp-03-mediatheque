# Emprunter un document disponible
POST {{base}}/api/emprunts
Content-Type: application/json
{ "adherent": "A-0002", "document": "L-00002" }
HTTP 201
[Asserts]
header "Content-Type" contains "application/json"
jsonpath "$.adherent" == "A-0002"
jsonpath "$.document" == "L-00002"
jsonpath "$.dateEmprunt" exists
jsonpath "$.dateRetourPrevue" exists

# Corps JSON invalide
POST {{base}}/api/emprunts
Content-Type: application/json
`{ "adherent":`
HTTP 400
[Asserts]
jsonpath "$.erreur" exists

# Champs obligatoires absents
POST {{base}}/api/emprunts
Content-Type: application/json
{ "adherent": "A-0002" }
HTTP 400
[Asserts]
jsonpath "$.erreur" exists

# Adhérent inconnu
POST {{base}}/api/emprunts
Content-Type: application/json
{ "adherent": "X-99999", "document": "V-00001" }
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

# Document inconnu
POST {{base}}/api/emprunts
Content-Type: application/json
{ "adherent": "A-0002", "document": "X-99999" }
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

# Document déjà emprunté
POST {{base}}/api/emprunts
Content-Type: application/json
{ "adherent": "A-0002", "document": "L-00001" }
HTTP 409
[Asserts]
jsonpath "$.erreur" exists
