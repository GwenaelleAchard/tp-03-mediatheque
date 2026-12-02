# Récupérer un document qui existe
GET {{base}}/api/documents/L-00001
HTTP 200
[Asserts]
header "Content-Type" contains "application/json"
jsonpath "$.code" == "L-00001"
jsonpath "$.titre" == "Les Misérables"
jsonpath "$.disponible" == false

# Capturer un code puis réutiliser sa valeur
GET {{base}}/api/documents/V-00001
HTTP 200
[Captures]
code_document: jsonpath "$.code"

GET {{base}}/api/documents/{{code_document}}
HTTP 200
[Asserts]
jsonpath "$.code" == "V-00001"

# Un document qui n'existe pas
GET {{base}}/api/documents/X-99999
HTTP 404
[Asserts]
header "Content-Type" contains "application/json"
jsonpath "$.erreur" exists

# Recherche par titre existant
GET {{base}}/api/documents
[QueryStringParams]
titre: Le jardin des étoiles, tome 1
HTTP 200
[Asserts]
header "Content-Type" contains "application/json"
jsonpath "$" count <= 20
jsonpath "$[0].code" exists

# Recherche sans correspondance : succès avec une liste vide
GET {{base}}/api/documents
[QueryStringParams]
titre: titre introuvable xyz
HTTP 200
[Asserts]
jsonpath "$" isEmpty

# Recherche avec un titre trop court
GET {{base}}/api/documents
[QueryStringParams]
titre: le
HTTP 400
[Asserts]
header "Content-Type" contains "application/json"
jsonpath "$.erreur" exists

# Recherche de Germinal, absent de la médiathèque
GET {{base}}/api/documents
[QueryStringParams]
titre: germinal
HTTP 200
[Asserts]
jsonpath "$" isEmpty
duration < 300


