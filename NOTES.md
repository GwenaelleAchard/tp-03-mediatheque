# Écarts MED-302

- `POST /api/reservations` retournait `200` lorsqu'une réservation était refusée. Le contrat exige `409 Conflict` pour une demande valide mais refusée par une règle métier. Correction dans `ServeurApi.reserver()` : retour de `409` avec un corps `{"erreur":"..."}`.

# MED-305

- OWASP ZAP est intégré dans le workflow CI avec un job `securite-api` dépendant de `tests-api`. L'API est démarrée sur Ubuntu 24.04, contrôlée sur `/health`, puis scannée en mode baseline. Toute nouvelle alerte rend désormais le job en échec.
- J'ai restreint CORS à `https://portail.ville-les-tilleuls.example`, seul navigateur autorisé par le contrat, et ajouté les réponses `OPTIONS` nécessaires au préflight. Cette correction remplace l'ancien `Access-Control-Allow-Origin: *`.
- J'ai retiré les informations serveur exposées via `Server` et `X-Powered-By`, et ajouté `X-Content-Type-Options`, `X-Frame-Options`, `Content-Security-Policy`, `Referrer-Policy` et `Cache-Control: no-store`.
- La règle 10035 est ignorée dans `.zap/rules.tsv` : le HSTS ne peut pas être garanti par l'application locale HTTP utilisée en CI, mais doit être imposé à la terminaison HTTPS publique en production. Après exécution du vrai rapport ZAP, cette justification sera conservée uniquement si l'alerte correspond effectivement à HSTS.
