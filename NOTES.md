# Écarts MED-302

- `POST /api/reservations` retournait `200` lorsqu'une réservation était refusée. Le contrat exige `409 Conflict` pour une demande valide mais refusée par une règle métier. Correction dans `ServeurApi.reserver()` : retour de `409` avec un corps `{"erreur":"..."}`.
