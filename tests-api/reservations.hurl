# Réserver un document emprunté
POST {{base}}/api/reservations
Content-Type: application/json
{ "adherent": "A-0002", "document": "L-00001" }
HTTP 201
[Asserts]
header "Content-Type" contains "application/json"
jsonpath "$.adherent" == "A-0002"
jsonpath "$.document" == "L-00001"
jsonpath "$.statut" == "EN_ATTENTE"
jsonpath "$.dateReservation" exists
jsonpath "$.dateLimiteRetrait" == null

# Adhérent inconnu
POST {{base}}/api/reservations
Content-Type: application/json
{ "adherent": "X-99999", "document": "L-00001" }
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

# Document inconnu
POST {{base}}/api/reservations
Content-Type: application/json
{ "adherent": "A-0002", "document": "X-99999" }
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

# Réserver un document disponible : refus métier
POST {{base}}/api/reservations
Content-Type: application/json
{ "adherent": "A-0002", "document": "L-00002" }
HTTP 409
[Asserts]
jsonpath "$.erreur" exists

# Réservations d'un adhérent connu
GET {{base}}/api/adherents/A-0002/reservations
HTTP 200
[Asserts]
header "Content-Type" contains "application/json"
jsonpath "$" isCollection

# Réservations d'un adhérent inconnu
GET {{base}}/api/adherents/X-99999/reservations
HTTP 404
[Asserts]
jsonpath "$.erreur" exists
