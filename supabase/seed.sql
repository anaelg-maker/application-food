-- Fichier généré par scripts/generer-seed.mjs : ne pas modifier à la main.
-- Recettes d'exemple, en attendant les vraies recettes.

insert into public.ingredients (nom, rayon) values
  ('Spaghetti', 'epicerie'),
  ('Ail', 'fruits_legumes'),
  ('Huile d''olive', 'epicerie'),
  ('Piment séché', 'epicerie'),
  ('Persil', 'fruits_legumes'),
  ('Pommes de terre', 'fruits_legumes'),
  ('Œufs', 'frais'),
  ('Oignon', 'fruits_legumes'),
  ('Lentilles corail', 'epicerie'),
  ('Lait de coco', 'epicerie'),
  ('Tomates concassées', 'epicerie'),
  ('Curry en poudre', 'epicerie'),
  ('Riz basmati', 'epicerie'),
  ('Riz cuit', 'epicerie'),
  ('Petits pois surgelés', 'surgeles'),
  ('Oignon nouveau', 'fruits_legumes'),
  ('Sauce soja', 'epicerie'),
  ('Aubergines', 'fruits_legumes'),
  ('Yaourt nature', 'frais'),
  ('Menthe séchée', 'epicerie'),
  ('Curcuma', 'epicerie'),
  ('Cuisses de poulet désossées', 'boucherie'),
  ('Sucre', 'epicerie'),
  ('Riz rond', 'epicerie'),
  ('Poivron rouge', 'fruits_legumes'),
  ('Cumin', 'epicerie'),
  ('Blancs de poulet', 'boucherie'),
  ('Pâte de curry rouge', 'epicerie'),
  ('Courgette', 'fruits_legumes'),
  ('Carottes', 'fruits_legumes'),
  ('Poireau', 'fruits_legumes'),
  ('Bouillon de légumes', 'epicerie'),
  ('Haricots rouges en conserve', 'epicerie'),
  ('Maïs en conserve', 'epicerie'),
  ('Paprika fumé', 'epicerie')
on conflict (nom) do update set rayon = excluded.rayon;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url)
values ('pates-ail-huile-piment', 'Pâtes ail, huile et piment', 'Le classique italien des fins de mois : quatre ingrédients, quinze minutes, et beaucoup de goût.', 'italienne', 'facile', 5, 10, 2, 0.6, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_lactose']::text[], array['Fais cuire les pâtes dans une grande casserole d''eau salée.', 'Pendant ce temps, coupe l''ail en fines lamelles.', 'Fais chauffer l''huile à feu doux avec l''ail et le piment, sans laisser l''ail brunir.', 'Égoutte les pâtes en gardant un petit verre d''eau de cuisson.', 'Mélange les pâtes avec l''huile parfumée et un peu d''eau de cuisson, ajoute le persil et sers.']::text[], null, null, null, null, null)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'pates-ail-huile-piment');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'pates-ail-huile-piment' and i.nom = 'Spaghetti'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'gousse', null, 1
from public.recettes r, public.ingredients i where r.slug = 'pates-ail-huile-piment' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'pates-ail-huile-piment' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pincée', null, 3
from public.recettes r, public.ingredients i where r.slug = 'pates-ail-huile-piment' and i.nom = 'Piment séché'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'poignée', 'facultatif', 4
from public.recettes r, public.ingredients i where r.slug = 'pates-ail-huile-piment' and i.nom = 'Persil'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url)
values ('tortilla-de-patatas', 'Tortilla de patatas', 'L''omelette espagnole épaisse aux pommes de terre, à manger chaude ou froide le lendemain.', 'espagnole', 'moyen', 10, 25, 4, 0.9, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'sans_lactose']::text[], array['Épluche et coupe les pommes de terre en fines tranches, émince l''oignon.', 'Fais-les cuire doucement 15 minutes dans l''huile, à couvert, jusqu''à ce qu''elles soient tendres.', 'Bats les œufs avec du sel, ajoute les pommes de terre égouttées et mélange.', 'Verse dans la poêle chaude et laisse cuire 5 minutes à feu moyen.', 'Retourne la tortilla à l''aide d''une assiette et cuis encore 3 minutes.']::text[], null, null, null, null, null)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'tortilla-de-patatas');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'tortilla-de-patatas' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'tortilla-de-patatas' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'tortilla-de-patatas' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 6, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'tortilla-de-patatas' and i.nom = 'Huile d''olive'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url)
values ('dal-lentilles-corail', 'Dal de lentilles corail', 'Un plat indien réconfortant, crémeux sans crème, qui coûte presque rien.', 'indienne', 'facile', 10, 20, 4, 0.7, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose', 'leger']::text[], array['Fais revenir l''oignon émincé avec le curry dans un filet d''huile.', 'Ajoute les lentilles rincées, les tomates et 500 ml d''eau.', 'Laisse mijoter 20 minutes en remuant de temps en temps.', 'Verse le lait de coco, sale et sers avec du riz.']::text[], null, null, null, null, null)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'dal-lentilles-corail');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'dal-lentilles-corail' and i.nom = 'Lentilles corail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'ml', null, 1
from public.recettes r, public.ingredients i where r.slug = 'dal-lentilles-corail' and i.nom = 'Lait de coco'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'dal-lentilles-corail' and i.nom = 'Tomates concassées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'dal-lentilles-corail' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'dal-lentilles-corail' and i.nom = 'Curry en poudre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'pour servir', 5
from public.recettes r, public.ingredients i where r.slug = 'dal-lentilles-corail' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url)
values ('riz-saute-aux-oeufs', 'Riz sauté aux œufs', 'La meilleure façon d''utiliser le riz de la veille, à la façon chinoise.', 'chinoise', 'facile', 5, 10, 2, 0.8, array['vegetarien', 'halal', 'casher', 'sans_lactose']::text[], array['Fais chauffer une grande poêle avec un peu d''huile à feu vif.', 'Brouille les œufs rapidement, puis mets-les de côté.', 'Fais sauter le riz et les petits pois 5 minutes.', 'Remets les œufs, ajoute la sauce soja et l''oignon nouveau émincé, mélange et sers.']::text[], null, null, null, null, null)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'riz-saute-aux-oeufs');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', 'de la veille', 0
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-aux-oeufs' and i.nom = 'Riz cuit'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-aux-oeufs' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 100, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-aux-oeufs' and i.nom = 'Petits pois surgelés'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-aux-oeufs' and i.nom = 'Oignon nouveau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'riz-saute-aux-oeufs' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url)
values ('borani-banjan', 'Borani banjan', 'Aubergines fondantes à la tomate et sauce yaourt à l''ail, un grand classique afghan.', 'afghane', 'moyen', 15, 30, 3, 1.3, array['vegetarien', 'halal', 'sans_gluten']::text[], array['Coupe les aubergines en rondelles et fais-les dorer des deux côtés à la poêle avec de l''huile.', 'Ajoute les tomates et le curcuma, couvre et laisse mijoter 20 minutes.', 'Mélange le yaourt avec l''ail écrasé, la menthe et une pincée de sel.', 'Étale la sauce yaourt dans le plat, dépose les aubergines par-dessus et sers avec du pain.']::text[], null, null, null, null, null)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'borani-banjan');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'borani-banjan' and i.nom = 'Aubergines'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'borani-banjan' and i.nom = 'Tomates concassées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'borani-banjan' and i.nom = 'Yaourt nature'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'gousse', null, 3
from public.recettes r, public.ingredients i where r.slug = 'borani-banjan' and i.nom = 'Ail'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'borani-banjan' and i.nom = 'Menthe séchée'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'borani-banjan' and i.nom = 'Curcuma'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url)
values ('oyakodon', 'Oyakodon', 'Bol de riz japonais au poulet et à l''œuf mollet, prêt en moins d''une demi-heure.', 'japonaise', 'facile', 10, 15, 2, 1.9, array['sans_lactose', 'prise_de_masse']::text[], array['Lance la cuisson du riz.', 'Dans une poêle, mélange 150 ml d''eau, la sauce soja et le sucre, puis ajoute l''oignon émincé.', 'Ajoute le poulet coupé en morceaux et laisse cuire 8 minutes à feu moyen.', 'Verse les œufs légèrement battus, couvre 2 minutes : ils doivent rester coulants.', 'Fais glisser le tout sur le riz chaud.']::text[], null, null, null, null, null)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'oyakodon');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Cuisses de poulet désossées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'c. à soupe', null, 3
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Sauce soja'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à soupe', null, 4
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Sucre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 200, 'g', null, 5
from public.recettes r, public.ingredients i where r.slug = 'oyakodon' and i.nom = 'Riz rond'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url)
values ('shakshuka', 'Shakshuka', 'Œufs pochés dans une sauce tomate aux poivrons et au cumin, à saucer avec du pain.', 'maghrebine', 'facile', 10, 20, 2, 1.1, array['vegetarien', 'halal', 'casher', 'sans_gluten', 'sans_lactose', 'leger']::text[], array['Fais revenir l''oignon et le poivron coupés en lanières 5 minutes.', 'Ajoute les tomates, le cumin, du sel et laisse réduire 10 minutes.', 'Creuse 4 petits puits et casse un œuf dans chacun.', 'Couvre et laisse cuire 5 minutes, jusqu''à ce que le blanc soit pris.']::text[], null, null, null, null, null)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'shakshuka');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 4, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'shakshuka' and i.nom = 'Œufs'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'shakshuka' and i.nom = 'Tomates concassées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'shakshuka' and i.nom = 'Poivron rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'shakshuka' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'shakshuka' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url)
values ('poulet-coco-curry-express', 'Poulet coco curry express', 'Un curry doux façon thaï, riche en protéines, parfait pour préparer plusieurs repas d''avance.', 'thailandaise', 'facile', 10, 20, 4, 2.1, array['sans_gluten', 'sans_lactose', 'prise_de_masse']::text[], array['Lance la cuisson du riz.', 'Fais dorer le poulet coupé en dés avec la pâte de curry 5 minutes.', 'Ajoute la courgette en dés et le lait de coco.', 'Laisse mijoter 12 minutes et sers avec le riz.']::text[], null, null, null, null, null)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'poulet-coco-curry-express');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'poulet-coco-curry-express' and i.nom = 'Blancs de poulet'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'ml', null, 1
from public.recettes r, public.ingredients i where r.slug = 'poulet-coco-curry-express' and i.nom = 'Lait de coco'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'c. à soupe', null, 2
from public.recettes r, public.ingredients i where r.slug = 'poulet-coco-curry-express' and i.nom = 'Pâte de curry rouge'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'poulet-coco-curry-express' and i.nom = 'Courgette'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 300, 'g', null, 4
from public.recettes r, public.ingredients i where r.slug = 'poulet-coco-curry-express' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url)
values ('soupe-de-legumes-maison', 'Soupe de légumes maison', 'La soupe qui vide le bac à légumes, légère et à congeler en portions.', 'francaise', 'facile', 15, 25, 4, 0.8, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose', 'leger']::text[], array['Épluche et coupe tous les légumes en morceaux.', 'Mets-les dans une grande casserole avec le cube de bouillon et 1,2 litre d''eau.', 'Laisse cuire 25 minutes à frémissement.', 'Mixe, goûte et ajuste le sel et le poivre.']::text[], null, null, null, null, null)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'soupe-de-legumes-maison');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 3, 'pièce', null, 0
from public.recettes r, public.ingredients i where r.slug = 'soupe-de-legumes-maison' and i.nom = 'Carottes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 2, 'pièce', null, 1
from public.recettes r, public.ingredients i where r.slug = 'soupe-de-legumes-maison' and i.nom = 'Pommes de terre'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 2
from public.recettes r, public.ingredients i where r.slug = 'soupe-de-legumes-maison' and i.nom = 'Poireau'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'soupe-de-legumes-maison' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'cube', null, 4
from public.recettes r, public.ingredients i where r.slug = 'soupe-de-legumes-maison' and i.nom = 'Bouillon de légumes'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;

insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url)
values ('chili-sin-carne', 'Chili sin carne', 'Un chili mexicain aux haricots rouges, rassasiant et plein de protéines végétales.', 'mexicaine', 'facile', 10, 25, 4, 1.1, array['vegetarien', 'vegan', 'halal', 'casher', 'sans_gluten', 'sans_lactose', 'prise_de_masse']::text[], array['Fais revenir l''oignon émincé avec le cumin et le paprika.', 'Ajoute les tomates, les haricots et le maïs égouttés.', 'Laisse mijoter 20 minutes à feu doux.', 'Sers avec du riz, et un peu de coriandre si tu en as.']::text[], null, null, null, null, null)
on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url;

delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = 'chili-sin-carne');
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 500, 'g', null, 0
from public.recettes r, public.ingredients i where r.slug = 'chili-sin-carne' and i.nom = 'Haricots rouges en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 150, 'g', null, 1
from public.recettes r, public.ingredients i where r.slug = 'chili-sin-carne' and i.nom = 'Maïs en conserve'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 400, 'g', null, 2
from public.recettes r, public.ingredients i where r.slug = 'chili-sin-carne' and i.nom = 'Tomates concassées'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'pièce', null, 3
from public.recettes r, public.ingredients i where r.slug = 'chili-sin-carne' and i.nom = 'Oignon'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 4
from public.recettes r, public.ingredients i where r.slug = 'chili-sin-carne' and i.nom = 'Cumin'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 1, 'c. à café', null, 5
from public.recettes r, public.ingredients i where r.slug = 'chili-sin-carne' and i.nom = 'Paprika fumé'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)
select r.id, i.id, 250, 'g', 'pour servir', 6
from public.recettes r, public.ingredients i where r.slug = 'chili-sin-carne' and i.nom = 'Riz basmati'
on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;
