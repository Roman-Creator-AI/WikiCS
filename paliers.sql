-- Paliers fixes pour les quêtes « posséder N cartes de la rareté » (déjà installé sur la base de production).
-- Communes 200, Peu communes 55, Rares 60, Épiques 10, Légendaires 2 ; Secrètes : tout le catalogue.
-- Le palier ne dépasse jamais le nombre de cartes existantes. Pour le modifier plus tard : update public.quests set target = N where id = 'full_<rareté>';
update public.quests q set target = v.t, title = v.ti, description = v.d from (values
  ('full_commune', 200, '200 Communes', 'Posséder 200 cartes Communes différentes'),
  ('full_peu_commune', 55, '55 Peu communes', 'Posséder 55 cartes Peu communes différentes'),
  ('full_rare', 60, '60 Rares', 'Posséder 60 cartes Rares différentes'),
  ('full_epique', 10, '10 Épiques', 'Posséder 10 cartes Épiques différentes'),
  ('full_legendaire', 2, '2 Légendaires', 'Posséder 2 cartes Légendaires différentes')) v(id, t, ti, d) where q.id = v.id;
-- puis la fonction quest_progress(p_user) : voir la migration « paliers_fixes_par_rarete » (blocs « full_ » de la requête finale).
